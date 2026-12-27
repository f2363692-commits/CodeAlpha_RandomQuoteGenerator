import 'package:drift/drift.dart';
import 'package:quotely/core/database/tables.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';

part 'app_database.g.dart';

/// Joined quotation projection used across presentation and domain layers.
class QuoteWithDetails {
  const QuoteWithDetails({
    required this.quote,
    required this.author,
    required this.category,
    required this.license,
    this.source,
    this.isFavorite = false,
  });

  final Quote quote;
  final Author author;
  final Category category;
  final License license;
  final Source? source;
  final bool isFavorite;
}

/// Category with its count of eligible quotations for the active language.
class CategoryWithCount {
  const CategoryWithCount({required this.category, required this.quoteCount});

  final Category category;
  final int quoteCount;
}

/// History entry pairing a displayed timestamp with the joined quotation.
class HistoryQuoteEntry {
  const HistoryQuoteEntry({
    required this.historyId,
    required this.displayedAt,
    required this.details,
  });

  final int historyId;
  final DateTime displayedAt;
  final QuoteWithDetails details;
}

@DriftDatabase(
  tables: [
    Licenses,
    Sources,
    Categories,
    Authors,
    Quotes,
    QuoteCategories,
    Favorites,
    QuoteHistory,
    ContentFavorites,
    ContentReadingHistory,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await _createFtsInfrastructure();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.createTable(contentFavorites);
        await m.createTable(contentReadingHistory);
        await m.createIndex(idxContentFavoritesType);
        await m.createIndex(idxContentFavoritesCreatedAt);
        await m.createIndex(idxContentHistoryTypeId);
        await m.createIndex(idxContentHistoryDisplayedAt);
      }
      if (from < 3) {
        await m.addColumn(authors, authors.nameHi);
        await m.addColumn(authors, authors.nationality);
        await m.addColumn(quotes, quotes.hindiText);
        await m.addColumn(quotes, quotes.searchTextHi);
      }
      if (from < 4) {
        await m.addColumn(categories, categories.nameHi);
        await m.addColumn(categories, categories.descriptionAr);
        await m.addColumn(categories, categories.descriptionEn);
        await m.addColumn(categories, categories.descriptionHi);
        await m.addColumn(categories, categories.parentId);
        await m.addColumn(categories, categories.isActive);
        await m.createTable(quoteCategories);
        await m.createIndex(idxQuoteCategoriesQuoteId);
        await m.createIndex(idxQuoteCategoriesCategoryId);
        await customStatement('''
          INSERT OR IGNORE INTO quote_categories (quote_id, category_id, confidence, assignment_method, review_status)
          SELECT id, category_id, 1.0, 'editorial', 'approved' FROM quotes;
        ''');
      }
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await _createFtsInfrastructure();
    },
  );

  /// Creates the FTS5 virtual table and INSERT/UPDATE/DELETE synchronization
  /// triggers so every write to `quotes` (including raw SQL or direct Drift
  /// mutations) keeps `quotes_fts` synchronized without duplicate rows.
  Future<void> _createFtsInfrastructure() async {
    await customStatement('''
      CREATE VIRTUAL TABLE IF NOT EXISTS quotes_fts USING fts5(
        quote_id UNINDEXED,
        search_text_ar,
        search_text_en,
        author_search_ar,
        author_search_en,
        category_search_ar,
        category_search_en,
        tokenize = 'unicode61 remove_diacritics 0'
      );
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS trg_quotes_after_insert_fts
      AFTER INSERT ON quotes
      BEGIN
        DELETE FROM quotes_fts WHERE quote_id = NEW.id;
        INSERT INTO quotes_fts (
          quote_id,
          search_text_ar,
          search_text_en,
          author_search_ar,
          author_search_en,
          category_search_ar,
          category_search_en
        )
        SELECT
          NEW.id,
          CASE WHEN length(trim(NEW.search_text_ar)) > 0 THEN NEW.search_text_ar
               WHEN NEW.original_language = 'ar' THEN NEW.original_text
               ELSE coalesce(NEW.arabic_translation, '') END,
          CASE WHEN length(trim(NEW.search_text_en)) > 0 THEN NEW.search_text_en
               WHEN NEW.original_language = 'en' THEN lower(NEW.original_text)
               ELSE lower(coalesce(NEW.english_translation, '')) END,
          coalesce((SELECT name_ar FROM authors WHERE id = NEW.author_id), ''),
          lower(coalesce((SELECT name_en FROM authors WHERE id = NEW.author_id), '')),
          coalesce((SELECT name_ar FROM categories WHERE id = NEW.category_id), ''),
          lower(coalesce((SELECT name_en FROM categories WHERE id = NEW.category_id), ''));
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS trg_quotes_after_update_fts
      AFTER UPDATE ON quotes
      BEGIN
        DELETE FROM quotes_fts WHERE quote_id = OLD.id;
        INSERT INTO quotes_fts (
          quote_id,
          search_text_ar,
          search_text_en,
          author_search_ar,
          author_search_en,
          category_search_ar,
          category_search_en
        )
        SELECT
          NEW.id,
          CASE WHEN length(trim(NEW.search_text_ar)) > 0 THEN NEW.search_text_ar
               WHEN NEW.original_language = 'ar' THEN NEW.original_text
               ELSE coalesce(NEW.arabic_translation, '') END,
          CASE WHEN length(trim(NEW.search_text_en)) > 0 THEN NEW.search_text_en
               WHEN NEW.original_language = 'en' THEN lower(NEW.original_text)
               ELSE lower(coalesce(NEW.english_translation, '')) END,
          coalesce((SELECT name_ar FROM authors WHERE id = NEW.author_id), ''),
          lower(coalesce((SELECT name_en FROM authors WHERE id = NEW.author_id), '')),
          coalesce((SELECT name_ar FROM categories WHERE id = NEW.category_id), ''),
          lower(coalesce((SELECT name_en FROM categories WHERE id = NEW.category_id), ''));
      END;
    ''');

    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS trg_quotes_after_delete_fts
      AFTER DELETE ON quotes
      BEGIN
        DELETE FROM quotes_fts WHERE quote_id = OLD.id;
      END;
    ''');
  }

  /// Synchronizes a single quote record into the FTS5 index.
  Future<void> syncQuoteToFts(int quoteId) async {
    final details = await getQuoteDetailsById(quoteId);
    if (details == null) return;

    await customStatement('DELETE FROM quotes_fts WHERE quote_id = ?', [
      quoteId,
    ]);

    final q = details.quote;
    final arRaw = q.originalLanguage == 'ar'
        ? q.originalText
        : (q.arabicTranslation ?? '');
    final enRaw = q.originalLanguage == 'en'
        ? q.originalText
        : (q.englishTranslation ?? '');
    final hiRaw = q.originalLanguage == 'hi'
        ? q.originalText
        : (q.hindiText ?? '');

    final searchAr = q.searchTextAr.isNotEmpty
        ? q.searchTextAr
        : SearchNormalizer.normalizeArabic(arRaw);
    final searchEn = q.searchTextEn.isNotEmpty
        ? q.searchTextEn
        : SearchNormalizer.normalizeEnglish(enRaw);
    final searchHi = q.searchTextHi.isNotEmpty
        ? q.searchTextHi
        : SearchNormalizer.normalizeEnglish(hiRaw);
    final ftsEnHi = '$searchEn $searchHi'.trim();
    final authorEnHi = [
      SearchNormalizer.normalizeEnglish(details.author.nameEn),
      SearchNormalizer.normalizeEnglish(details.author.nameHi ?? ''),
    ].where((s) => s.isNotEmpty).join(' ');

    await customStatement(
      '''
      INSERT INTO quotes_fts (
        quote_id,
        search_text_ar,
        search_text_en,
        author_search_ar,
        author_search_en,
        category_search_ar,
        category_search_en
      ) VALUES (?, ?, ?, ?, ?, ?, ?)
      ''',
      [
        quoteId,
        searchAr,
        ftsEnHi,
        SearchNormalizer.normalizeArabic(details.author.nameAr),
        authorEnHi,
        SearchNormalizer.normalizeArabic(details.category.nameAr),
        SearchNormalizer.normalizeEnglish(details.category.nameEn),
      ],
    );
  }

  /// Rebuilds the entire FTS5 index from current relational tables.
  Future<void> rebuildFtsIndex() async {
    await customStatement('DELETE FROM quotes_fts');
    final allQuotes = await getAllQuoteDetails();
    for (final details in allQuotes) {
      await syncQuoteToFts(details.quote.id);
    }
  }

  /// Inserts a quote and automatically computes normalized search fields & FTS5.
  Future<int> insertQuoteWithSearch(QuotesCompanion companion) async {
    final originalLang = companion.originalLanguage.value;
    final originalText = companion.originalText.value;
    final arTranslation = companion.arabicTranslation.present
        ? companion.arabicTranslation.value
        : null;
    final enTranslation = companion.englishTranslation.present
        ? companion.englishTranslation.value
        : null;

    final hiText = companion.hindiText.present
        ? companion.hindiText.value
        : null;

    final arText = originalLang == 'ar' ? originalText : (arTranslation ?? '');
    final enText = originalLang == 'en' ? originalText : (enTranslation ?? '');
    final hiResolved = originalLang == 'hi' ? originalText : (hiText ?? '');

    final enriched = companion.copyWith(
      searchTextAr: Value(SearchNormalizer.normalizeArabic(arText)),
      searchTextEn: Value(SearchNormalizer.normalizeEnglish(enText)),
      searchTextHi: Value(SearchNormalizer.normalizeEnglish(hiResolved)),
    );

    final id = await into(quotes).insert(enriched);
    await syncQuoteToFts(id);
    return id;
  }

  /// Updates an existing quote, recomputes normalized search fields without
  /// modifying original text, and synchronizes `quotes_fts`.
  Future<bool> updateQuoteWithSearch(
    int quoteId,
    QuotesCompanion updates,
  ) async {
    final existing = await (select(
      quotes,
    )..where((t) => t.id.equals(quoteId))).getSingleOrNull();
    if (existing == null) return false;

    final originalLang = updates.originalLanguage.present
        ? updates.originalLanguage.value
        : existing.originalLanguage;
    final originalText = updates.originalText.present
        ? updates.originalText.value
        : existing.originalText;
    final arTranslation = updates.arabicTranslation.present
        ? updates.arabicTranslation.value
        : existing.arabicTranslation;
    final enTranslation = updates.englishTranslation.present
        ? updates.englishTranslation.value
        : existing.englishTranslation;

    final hiText = updates.hindiText.present
        ? updates.hindiText.value
        : existing.hindiText;

    final arText = originalLang == 'ar' ? originalText : (arTranslation ?? '');
    final enText = originalLang == 'en' ? originalText : (enTranslation ?? '');
    final hiResolved = originalLang == 'hi' ? originalText : (hiText ?? '');

    final enriched = updates.copyWith(
      searchTextAr: Value(SearchNormalizer.normalizeArabic(arText)),
      searchTextEn: Value(SearchNormalizer.normalizeEnglish(enText)),
      searchTextHi: Value(SearchNormalizer.normalizeEnglish(hiResolved)),
    );

    final affected = await (update(
      quotes,
    )..where((t) => t.id.equals(quoteId))).write(enriched);

    if (affected > 0) {
      await syncQuoteToFts(quoteId);
      return true;
    }
    return false;
  }

  /// Deletes a quote from `quotes` and removes its corresponding `quotes_fts`
  /// entry (also backed by `trg_quotes_after_delete_fts`).
  Future<int> deleteQuoteWithSearch(int quoteId) async {
    final deleted = await (delete(
      quotes,
    )..where((t) => t.id.equals(quoteId))).go();
    await customStatement('DELETE FROM quotes_fts WHERE quote_id = ?', [
      quoteId,
    ]);
    return deleted;
  }

  /// Returns the total number of indexed entries in `quotes_fts`.
  Future<int> countFtsRows() async {
    final row = await customSelect(
      'SELECT COUNT(*) AS cnt FROM quotes_fts',
    ).getSingle();
    return row.read<int>('cnt');
  }

  /// Returns a single quote with joined author, category, license, source,
  /// and favorite state.
  Future<QuoteWithDetails?> getQuoteDetailsById(int quoteId) async {
    final query = select(quotes).join([
      innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
      innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
      innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
      leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
      leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
    ])..where(quotes.id.equals(quoteId));

    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _mapRowToDetails(row);
  }

  /// Returns all quotes with joined metadata.
  Future<List<QuoteWithDetails>> getAllQuoteDetails() async {
    final query = select(quotes).join([
      innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
      innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
      innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
      leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
      leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
    ])..orderBy([OrderingTerm.asc(quotes.id)]);

    final rows = await query.get();
    return rows.map(_mapRowToDetails).toList();
  }

  /// Returns quotes eligible for display in [languageCode] (`'ar'` or `'en'`).
  ///
  /// Enforces SRS 2.5 Missing Translation Policy:
  /// A quote is eligible ONLY if valid non-empty text exists in the selected
  /// language (either as original text or as a non-empty translation).
  Future<List<QuoteWithDetails>> getEligibleQuotesForLanguage(
    String languageCode,
  ) async {
    final Expression<bool> eligibilityPredicate;
    if (languageCode == 'ar') {
      eligibilityPredicate =
          (quotes.originalLanguage.equals('ar') &
              quotes.originalText.trim().length.isBiggerThanValue(0)) |
          (quotes.arabicTranslation.isNotNull() &
              quotes.arabicTranslation.trim().length.isBiggerThanValue(0));
    } else if (languageCode == 'hi') {
      eligibilityPredicate =
          (quotes.originalLanguage.equals('hi') &
              quotes.originalText.trim().length.isBiggerThanValue(0)) |
          (quotes.hindiText.isNotNull() &
              quotes.hindiText.trim().length.isBiggerThanValue(0));
    } else {
      eligibilityPredicate =
          (quotes.originalLanguage.equals('en') &
              quotes.originalText.trim().length.isBiggerThanValue(0)) |
          (quotes.englishTranslation.isNotNull() &
              quotes.englishTranslation.trim().length.isBiggerThanValue(0));
    }

    final query =
        select(quotes).join([
            innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
            innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
            innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
            leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
            leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
          ])
          ..where(eligibilityPredicate)
          ..orderBy([OrderingTerm.asc(quotes.id)]);

    final rows = await query.get();
    return rows.map(_mapRowToDetails).toList();
  }

  /// Searches quotations using FTS5 across Arabic, English, author, and
  /// category normalized fields.
  Future<List<QuoteWithDetails>> searchQuotesFts(String rawQuery) async {
    final ftsQuery = SearchNormalizer.buildFtsQuery(rawQuery);
    if (ftsQuery.isEmpty) return const [];

    final matches = await customSelect(
      'SELECT quote_id FROM quotes_fts WHERE quotes_fts MATCH ? ORDER BY bm25(quotes_fts)',
      variables: [Variable.withString(ftsQuery)],
    ).get();

    if (matches.isEmpty) return const [];

    final matchedIds = matches.map((row) => row.read<int>('quote_id')).toList();
    final query = select(quotes).join([
      innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
      innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
      innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
      leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
      leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
    ])..where(quotes.id.isIn(matchedIds));

    final rows = await query.get();
    final mapById = {
      for (final row in rows) row.readTable(quotes).id: _mapRowToDetails(row),
    };

    return matchedIds
        .map((id) => mapById[id])
        .whereType<QuoteWithDetails>()
        .toList();
  }

  /// Adds or removes a quote from favorites and returns the new favorite state.
  Future<bool> toggleFavorite(int quoteId) async {
    final existing = await (select(
      favorites,
    )..where((t) => t.quoteId.equals(quoteId))).getSingleOrNull();

    if (existing != null) {
      await (delete(favorites)..where((t) => t.quoteId.equals(quoteId))).go();
      return false;
    } else {
      await into(favorites).insert(
        FavoritesCompanion.insert(quoteId: quoteId),
        mode: InsertMode.insertOrIgnore,
      );
      return true;
    }
  }

  /// Records a quote display event without creating consecutive duplicates.
  Future<void> recordQuoteHistory(int quoteId) async {
    final latest =
        await (select(quoteHistory)
              ..orderBy([(t) => OrderingTerm.desc(t.displayedAt)])
              ..limit(1))
            .getSingleOrNull();

    if (latest != null && latest.quoteId == quoteId) {
      await (update(quoteHistory)..where((t) => t.id.equals(latest.id))).write(
        QuoteHistoryCompanion(displayedAt: Value(DateTime.now())),
      );
      return;
    }

    await into(
      quoteHistory,
    ).insert(QuoteHistoryCompanion.insert(quoteId: quoteId));
  }

  Future<int> countQuotes() async {
    final countExp = quotes.id.count();
    final query = selectOnly(quotes)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  /// Helper predicate enforcing SRS 2.5 language eligibility.
  Expression<bool> _languageEligibilityPredicate(String languageCode) {
    if (languageCode == 'all') {
      return quotes.originalText.trim().length.isBiggerThanValue(0);
    }
    if (languageCode == 'hi') {
      return (quotes.originalLanguage.equals('hi') &
              quotes.originalText.trim().length.isBiggerThanValue(0)) |
          (quotes.hindiText.isNotNull() &
              quotes.hindiText.trim().length.isBiggerThanValue(0));
    }
    if (languageCode == 'ar') {
      return (quotes.originalLanguage.equals('ar') &
              quotes.originalText.trim().length.isBiggerThanValue(0)) |
          (quotes.arabicTranslation.isNotNull() &
              quotes.arabicTranslation.trim().length.isBiggerThanValue(0));
    }
    return (quotes.originalLanguage.equals('en') &
            quotes.originalText.trim().length.isBiggerThanValue(0)) |
        (quotes.englishTranslation.isNotNull() &
            quotes.englishTranslation.trim().length.isBiggerThanValue(0));
  }

  /// Returns all active categories ordered by `sortOrder` along with
  /// deduplicated (`COUNT(DISTINCT quote_id)`) eligible quote counts for [languageCode],
  /// rolling up subcategory quotes into parent categories without double-counting.
  Future<List<CategoryWithCount>> getCategoriesWithCounts(
    String languageCode,
  ) async {
    final allCats =
        await (select(categories)
              ..where((t) => t.isActive.equals(true))
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();

    final langSql = switch (languageCode) {
      'ar' =>
        "(q.original_language = 'ar' OR length(trim(coalesce(q.arabic_translation, ''))) > 0)",
      'hi' =>
        "(q.original_language = 'hi' OR length(trim(coalesce(q.hindi_text, ''))) > 0)",
      _ =>
        "(q.original_language = 'en' OR length(trim(coalesce(q.english_translation, ''))) > 0)",
    };

    // Map each category to its own ID + any direct child category IDs
    final childrenByParent = <int, List<int>>{};
    for (final c in allCats) {
      if (c.parentId != null) {
        childrenByParent.putIfAbsent(c.parentId!, () => []).add(c.id);
      }
    }

    // Load (category_id, quote_id) pairs from both quote_categories & quotes.category_id
    final rows = await customSelect('''
      SELECT qc.category_id AS cid, q.id AS qid
      FROM quote_categories qc
      JOIN quotes q ON q.id = qc.quote_id
      WHERE $langSql
      UNION
      SELECT q.category_id AS cid, q.id AS qid
      FROM quotes q
      WHERE $langSql
    ''').get();

    final quotesByCat = <int, Set<int>>{};
    for (final r in rows) {
      final cid = r.read<int>('cid');
      final qid = r.read<int>('qid');
      quotesByCat.putIfAbsent(cid, () => <int>{}).add(qid);
    }

    return allCats.map((cat) {
      final distinctIds = <int>{...(quotesByCat[cat.id] ?? const <int>{})};
      for (final childId in (childrenByParent[cat.id] ?? const <int>[])) {
        distinctIds.addAll(quotesByCat[childId] ?? const <int>{});
      }
      return CategoryWithCount(category: cat, quoteCount: distinctIds.length);
    }).toList();
  }

  /// Returns eligible quotes belonging to [categoryId] (or any of its
  /// subcategories), deduplicated across multi-label `quote_categories` links.
  Future<List<QuoteWithDetails>> getQuotesByCategory(
    int categoryId, {
    required String languageCode,
  }) async {
    final childCats = await (select(
      categories,
    )..where((t) => t.parentId.equals(categoryId))).get();
    final targetIds = {categoryId, ...childCats.map((c) => c.id)}.toList();
    final placeholders = List.filled(targetIds.length, '?').join(',');

    final matchedRows = await customSelect(
      '''
      SELECT DISTINCT q.id AS qid
      FROM quotes q
      LEFT JOIN quote_categories qc ON qc.quote_id = q.id
      WHERE q.category_id IN ($placeholders) OR qc.category_id IN ($placeholders)
      ''',
      variables: [
        for (final id in targetIds) Variable.withInt(id),
        for (final id in targetIds) Variable.withInt(id),
      ],
    ).get();

    final matchedIds = matchedRows.map((r) => r.read<int>('qid')).toList();
    if (matchedIds.isEmpty) return const [];

    final query =
        select(quotes).join([
            innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
            innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
            innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
            leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
            leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
          ])
          ..where(
            quotes.id.isIn(matchedIds) &
                _languageEligibilityPredicate(languageCode),
          )
          ..orderBy([
            OrderingTerm.desc(quotes.createdAt),
            OrderingTerm.asc(quotes.id),
          ]);

    final rows = await query.get();
    return rows.map(_mapRowToDetails).toList();
  }

  /// Returns featured verified editorial quotes for Discover.
  Future<List<QuoteWithDetails>> getFeaturedEditorialQuotes({
    required String languageCode,
    int limit = 6,
  }) async {
    final query =
        select(quotes).join([
            innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
            innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
            innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
            leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
            leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
          ])
          ..where(
            quotes.origin.equals('editorial') &
                quotes.attributionStatus.equals('verified') &
                _languageEligibilityPredicate(languageCode),
          )
          ..orderBy([OrderingTerm.asc(quotes.id)])
          ..limit(limit);

    final rows = await query.get();
    return rows.map(_mapRowToDetails).toList();
  }

  /// Advanced bilingual search backed by FTS5 with optional category, author,
  /// and origin (`editorial` | `user`) filters.
  Future<List<QuoteWithDetails>> searchQuotesAdvanced({
    required String rawQuery,
    required String languageCode,
    int? categoryId,
    int? authorId,
    String? origin,
  }) async {
    final trimmed = rawQuery.trim();
    List<int>? ftsOrderedIds;

    if (trimmed.isNotEmpty) {
      final ftsQuery = SearchNormalizer.buildFtsQuery(trimmed);
      if (ftsQuery.isEmpty) return const [];

      final matches = await customSelect(
        'SELECT quote_id FROM quotes_fts WHERE quotes_fts MATCH ? ORDER BY bm25(quotes_fts)',
        variables: [Variable.withString(ftsQuery)],
      ).get();

      if (matches.isEmpty) return const [];
      ftsOrderedIds = matches.map((row) => row.read<int>('quote_id')).toList();
    }

    Expression<bool> predicate = _languageEligibilityPredicate(languageCode);
    if (ftsOrderedIds != null) {
      predicate = predicate & quotes.id.isIn(ftsOrderedIds);
    }
    if (categoryId != null) {
      predicate = predicate & quotes.categoryId.equals(categoryId);
    }
    if (authorId != null) {
      predicate = predicate & quotes.authorId.equals(authorId);
    }
    if (origin != null && (origin == 'editorial' || origin == 'user')) {
      predicate = predicate & quotes.origin.equals(origin);
    }

    final query = select(quotes).join([
      innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
      innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
      innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
      leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
      leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
    ])..where(predicate);

    if (ftsOrderedIds == null) {
      query.orderBy([OrderingTerm.asc(quotes.id)]);
    }

    final rows = await query.get();
    if (ftsOrderedIds == null) {
      return rows.map(_mapRowToDetails).toList();
    }

    final mapById = {
      for (final row in rows) row.readTable(quotes).id: _mapRowToDetails(row),
    };
    return ftsOrderedIds
        .map((id) => mapById[id])
        .whereType<QuoteWithDetails>()
        .toList();
  }

  /// Returns persisted favorite quotes ordered newest-first, optionally
  /// filtered by a search query within favorites.
  Future<List<QuoteWithDetails>> getFavoriteQuotes({
    required String languageCode,
    String? rawQuery,
  }) async {
    final query =
        select(favorites).join([
            innerJoin(quotes, quotes.id.equalsExp(favorites.quoteId)),
            innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
            innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
            innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
            leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
          ])
          ..where(
            _languageEligibilityPredicate(languageCode) |
                _languageEligibilityPredicate('hi'),
          )
          ..orderBy([OrderingTerm.desc(favorites.createdAt)]);

    final rows = await query.get();
    final items = rows.map(_mapRowToDetails).toList();

    final trimmed = rawQuery?.trim() ?? '';
    if (trimmed.isEmpty) return items;

    final needle = SearchNormalizer.normalizeMixed(trimmed);
    if (needle.isEmpty) return items;

    return items.where((item) {
      final hay = [
        item.quote.searchTextAr,
        item.quote.searchTextEn,
        item.quote.searchTextHi,
        SearchNormalizer.normalizeArabic(item.author.nameAr),
        SearchNormalizer.normalizeEnglish(item.author.nameEn),
        SearchNormalizer.normalizeEnglish(item.author.nameHi ?? ''),
        SearchNormalizer.normalizeArabic(item.category.nameAr),
        SearchNormalizer.normalizeEnglish(item.category.nameEn),
      ].join(' ');
      return hay.contains(needle);
    }).toList();
  }

  /// Returns chronological display history ordered newest-first.
  Future<List<HistoryQuoteEntry>> getQuoteHistory({
    required String languageCode,
    int limit = 100,
  }) async {
    final query =
        select(quoteHistory).join([
            innerJoin(quotes, quotes.id.equalsExp(quoteHistory.quoteId)),
            innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
            innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
            innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
            leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
            leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
          ])
          ..where(_languageEligibilityPredicate(languageCode))
          ..orderBy([OrderingTerm.desc(quoteHistory.displayedAt)])
          ..limit(limit);

    final rows = await query.get();
    return rows.map((row) {
      final h = row.readTable(quoteHistory);
      return HistoryQuoteEntry(
        historyId: h.id,
        displayedAt: h.displayedAt,
        details: _mapRowToDetails(row),
      );
    }).toList();
  }

  /// Clears all rows in `quote_history`.
  Future<int> clearQuoteHistory() {
    return delete(quoteHistory).go();
  }

  // ---------------------------------------------------------------------------
  // Polymorphic Islamic Library User State (stored in quotely.db v2)
  // ---------------------------------------------------------------------------

  static const Set<String> validIslamicContentTypes = {
    'quran',
    'tafsir',
    'hadith',
    'wisdom',
    'dhikr',
  };

  void _assertValidContentType(String contentType) {
    if (!validIslamicContentTypes.contains(contentType)) {
      throw ArgumentError('Unsupported Islamic contentType: "$contentType"');
    }
  }

  /// Adds or removes an Islamic Library item from `content_favorites`.
  /// Returns `true` if now favorited, `false` if removed.
  Future<bool> toggleContentFavorite({
    required String contentType,
    required int contentId,
  }) async {
    _assertValidContentType(contentType);
    final existing =
        await (select(contentFavorites)..where(
              (t) =>
                  t.contentType.equals(contentType) &
                  t.contentId.equals(contentId),
            ))
            .getSingleOrNull();

    if (existing != null) {
      await (delete(
        contentFavorites,
      )..where((t) => t.id.equals(existing.id))).go();
      return false;
    }

    await into(contentFavorites).insert(
      ContentFavoritesCompanion.insert(
        contentType: contentType,
        contentId: contentId,
      ),
      mode: InsertMode.insertOrIgnore,
    );
    return true;
  }

  Future<bool> isContentFavorite({
    required String contentType,
    required int contentId,
  }) async {
    _assertValidContentType(contentType);
    final row =
        await (select(contentFavorites)..where(
              (t) =>
                  t.contentType.equals(contentType) &
                  t.contentId.equals(contentId),
            ))
            .getSingleOrNull();
    return row != null;
  }

  Future<List<ContentFavorite>> getContentFavorites({String? contentType}) {
    final query = select(contentFavorites)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (contentType != null) {
      _assertValidContentType(contentType);
      query.where((t) => t.contentType.equals(contentType));
    }
    return query.get();
  }

  /// Records an Islamic Library reading event while preventing consecutive
  /// duplicate entries for the same `(contentType, contentId)`.
  Future<void> recordContentReadingHistory({
    required String contentType,
    required int contentId,
    String titleSnapshot = '',
  }) async {
    _assertValidContentType(contentType);
    final latest =
        await (select(contentReadingHistory)
              ..orderBy([(t) => OrderingTerm.desc(t.displayedAt)])
              ..limit(1))
            .getSingleOrNull();

    if (latest != null &&
        latest.contentType == contentType &&
        latest.contentId == contentId) {
      await (update(
        contentReadingHistory,
      )..where((t) => t.id.equals(latest.id))).write(
        ContentReadingHistoryCompanion(
          displayedAt: Value(DateTime.now()),
          titleSnapshot: Value(titleSnapshot),
        ),
      );
      return;
    }

    await into(contentReadingHistory).insert(
      ContentReadingHistoryCompanion.insert(
        contentType: contentType,
        contentId: contentId,
        titleSnapshot: Value(titleSnapshot),
      ),
    );
  }

  Future<List<ContentReadingHistoryData>> getContentReadingHistory({
    String? contentType,
    int limit = 100,
  }) {
    final query = select(contentReadingHistory)
      ..orderBy([(t) => OrderingTerm.desc(t.displayedAt)])
      ..limit(limit);
    if (contentType != null) {
      _assertValidContentType(contentType);
      query.where((t) => t.contentType.equals(contentType));
    }
    return query.get();
  }

  Future<int> clearContentReadingHistory({String? contentType}) {
    if (contentType != null) {
      _assertValidContentType(contentType);
      return (delete(
        contentReadingHistory,
      )..where((t) => t.contentType.equals(contentType))).go();
    }
    return delete(contentReadingHistory).go();
  }

  /// Returns all user-created personal quotations (`origin == 'user'`).
  Future<List<QuoteWithDetails>> getUserQuotes() async {
    final query =
        select(quotes).join([
            innerJoin(authors, authors.id.equalsExp(quotes.authorId)),
            innerJoin(categories, categories.id.equalsExp(quotes.categoryId)),
            innerJoin(licenses, licenses.id.equalsExp(quotes.licenseId)),
            leftOuterJoin(sources, sources.id.equalsExp(quotes.sourceId)),
            leftOuterJoin(favorites, favorites.quoteId.equalsExp(quotes.id)),
          ])
          ..where(quotes.origin.equals('user'))
          ..orderBy([OrderingTerm.desc(quotes.createdAt)]);

    final rows = await query.get();
    return rows.map(_mapRowToDetails).toList();
  }

  /// Creates a personal user quotation with strict governance:
  /// - Validates required text after `.trim()`
  /// - Always sets `origin = 'user'` and `personal_user` license
  /// - Author is optional; never auto-assigns a historical personality
  /// - Marks attribution as `'personal'` (no author) or `'unverified'`
  ///   (user-supplied author without verified editorial source)
  Future<int> createUserQuote({
    required String originalText,
    required String originalLanguage,
    required int categoryId,
    String? authorName,
    String? arabicTranslation,
    String? englishTranslation,
  }) async {
    final cleanText = originalText.trim();
    if (cleanText.isEmpty) {
      throw ArgumentError('Quote text cannot be empty.');
    }
    if (originalLanguage != 'ar' && originalLanguage != 'en') {
      throw ArgumentError('Unsupported language: $originalLanguage');
    }

    final cleanAuthor = authorName?.trim() ?? '';
    final cleanAr = arabicTranslation?.trim();
    final cleanEn = englishTranslation?.trim();

    final personalLicenseId = await _ensurePersonalLicenseId();
    final authorId = await _resolveUserAuthorId(cleanAuthor);

    final hasTranslation =
        (originalLanguage == 'ar' && cleanEn != null && cleanEn.isNotEmpty) ||
        (originalLanguage == 'en' && cleanAr != null && cleanAr.isNotEmpty);

    return insertQuoteWithSearch(
      QuotesCompanion.insert(
        originalText: cleanText,
        originalLanguage: originalLanguage,
        arabicTranslation: Value(
          (cleanAr != null && cleanAr.isNotEmpty) ? cleanAr : null,
        ),
        englishTranslation: Value(
          (cleanEn != null && cleanEn.isNotEmpty) ? cleanEn : null,
        ),
        translationStatus: Value(
          hasTranslation ? 'user_provided' : 'untranslated',
        ),
        translatorAttribution: Value(hasTranslation ? 'User Provided' : null),
        authorId: authorId,
        categoryId: categoryId,
        sourceId: const Value(null),
        attributionStatus: Value(
          cleanAuthor.isEmpty ? 'personal' : 'unverified',
        ),
        licenseId: personalLicenseId,
        originalWorkRights: const Value(
          'Personal User Entry — Not Editorial Verified Content',
        ),
        translationRights: Value(
          hasTranslation
              ? 'Personal User Translation'
              : 'No Translation Provided',
        ),
        licenseEvidence: const Value('User-authored local entry'),
        origin: const Value('user'),
      ),
    );
  }

  /// Updates an existing personal user quotation (`origin == 'user'` only).
  ///
  /// Throws [StateError] if attempting to modify an editorial quotation.
  Future<bool> updateUserQuote({
    required int quoteId,
    required String originalText,
    required String originalLanguage,
    required int categoryId,
    String? authorName,
    String? arabicTranslation,
    String? englishTranslation,
  }) async {
    final existing = await (select(
      quotes,
    )..where((t) => t.id.equals(quoteId))).getSingleOrNull();
    if (existing == null) return false;
    if (existing.origin != 'user') {
      throw StateError('Editorial quotations cannot be modified.');
    }

    final cleanText = originalText.trim();
    if (cleanText.isEmpty) {
      throw ArgumentError('Quote text cannot be empty.');
    }
    if (originalLanguage != 'ar' && originalLanguage != 'en') {
      throw ArgumentError('Unsupported language: $originalLanguage');
    }

    final cleanAuthor = authorName?.trim() ?? '';
    final cleanAr = arabicTranslation?.trim();
    final cleanEn = englishTranslation?.trim();
    final authorId = await _resolveUserAuthorId(cleanAuthor);

    final hasTranslation =
        (originalLanguage == 'ar' && cleanEn != null && cleanEn.isNotEmpty) ||
        (originalLanguage == 'en' && cleanAr != null && cleanAr.isNotEmpty);

    return updateQuoteWithSearch(
      quoteId,
      QuotesCompanion(
        originalText: Value(cleanText),
        originalLanguage: Value(originalLanguage),
        arabicTranslation: Value(
          (cleanAr != null && cleanAr.isNotEmpty) ? cleanAr : null,
        ),
        englishTranslation: Value(
          (cleanEn != null && cleanEn.isNotEmpty) ? cleanEn : null,
        ),
        translationStatus: Value(
          hasTranslation ? 'user_provided' : 'untranslated',
        ),
        translatorAttribution: Value(hasTranslation ? 'User Provided' : null),
        authorId: Value(authorId),
        categoryId: Value(categoryId),
        attributionStatus: Value(
          cleanAuthor.isEmpty ? 'personal' : 'unverified',
        ),
      ),
    );
  }

  /// Deletes a personal user quotation (`origin == 'user'` only).
  ///
  /// Throws [StateError] if attempting to delete an editorial quotation.
  Future<int> deleteUserQuote(int quoteId) async {
    final existing = await (select(
      quotes,
    )..where((t) => t.id.equals(quoteId))).getSingleOrNull();
    if (existing == null) return 0;
    if (existing.origin != 'user') {
      throw StateError('Editorial quotations cannot be deleted.');
    }
    return deleteQuoteWithSearch(quoteId);
  }

  Future<int> _ensurePersonalLicenseId() async {
    final existing = await (select(
      licenses,
    )..where((t) => t.code.equals('personal_user'))).getSingleOrNull();
    if (existing != null) return existing.id;

    return into(licenses).insert(
      LicensesCompanion.insert(
        code: 'personal_user',
        name: 'Personal User Content',
        allowsRedistribution: const Value(false),
        requiresAttribution: const Value(false),
      ),
    );
  }

  Future<int> _resolveUserAuthorId(String cleanAuthor) async {
    if (cleanAuthor.isEmpty) {
      const personalNameEn = 'Personal Note (Unspecified)';
      const personalNameAr = 'ملاحظة شخصية (غير محدد)';
      final existing = await (select(
        authors,
      )..where((t) => t.nameEn.equals(personalNameEn))).getSingleOrNull();
      if (existing != null) return existing.id;

      return into(authors).insert(
        AuthorsCompanion.insert(
          nameAr: personalNameAr,
          nameEn: personalNameEn,
          sourceReference: const Value('User-created personal entry'),
        ),
      );
    }

    // Store under a user-scoped author reference so we never overwrite or
    // conflate with verified historical authors.
    final scopedRef = 'user_author::$cleanAuthor';
    final existing = await (select(
      authors,
    )..where((t) => t.sourceReference.equals(scopedRef))).getSingleOrNull();
    if (existing != null) return existing.id;

    return into(authors).insert(
      AuthorsCompanion.insert(
        nameAr: cleanAuthor,
        nameEn: cleanAuthor,
        sourceReference: Value(scopedRef),
      ),
    );
  }

  QuoteWithDetails _mapRowToDetails(TypedResult row) {
    return QuoteWithDetails(
      quote: row.readTable(quotes),
      author: row.readTable(authors),
      category: row.readTable(categories),
      license: row.readTable(licenses),
      source: row.readTableOrNull(sources),
      isFavorite: row.readTableOrNull(favorites) != null,
    );
  }
}
