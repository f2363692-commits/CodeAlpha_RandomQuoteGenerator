import 'package:drift/drift.dart';
import 'package:quotely/core/database/islamic/islamic_tables.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';

part 'islamic_database.g.dart';

/// Unified FTS5 search hit returned from `islamic_fts`.
class IslamicSearchHit {
  const IslamicSearchHit({
    required this.contentType,
    required this.contentId,
    required this.categoryOrSurahId,
    required this.sourceId,
  });

  final String contentType;
  final int contentId;
  final int categoryOrSurahId;
  final int sourceId;
}

/// Independent read-only SQLite database for the Quotely Islamic Library
/// (`islamic_library.db`).
///
/// Completely separated from `quotely.db` so religious texts remain immutable
/// and future Islamic dataset updates never risk touching user favorites,
/// history, or personal quotes.
@DriftDatabase(
  tables: [
    IslamicLicenses,
    IslamicSources,
    QuranSurahs,
    QuranVerses,
    QuranTranslationSources,
    QuranTranslations,
    TafsirSources,
    QuranTafsir,
    HadithBooks,
    HadithEntries,
    HadithGradings,
    HadithExplanations,
    IslamicWisdomCategories,
    IslamicSayings,
    AdhkarCategories,
    AdhkarEntries,
    IslamicTopics,
    ThematicLinks,
  ],
)
class IslamicDatabase extends _$IslamicDatabase {
  IslamicDatabase(super.e, {this.enforceReadOnly = false});

  /// When `true` (production runtime), sets `PRAGMA query_only = ON` so
  /// religious texts cannot be mutated accidentally at runtime.
  final bool enforceReadOnly;

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await _createIslamicFts();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.createTable(islamicTopics);
        await m.createTable(thematicLinks);
      }
      if (from < 3) {
        await m.createTable(quranTranslationSources);
        await m.createTable(quranTranslations);
      }
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      if (!enforceReadOnly) {
        await _createIslamicFts();
      } else {
        await customStatement('PRAGMA query_only = ON');
      }
    },
  );

  Future<void> _createIslamicFts() async {
    await customStatement('''
      CREATE VIRTUAL TABLE IF NOT EXISTS islamic_fts USING fts5(
        content_type UNINDEXED,
        content_id UNINDEXED,
        category_or_surah_id UNINDEXED,
        source_id UNINDEXED,
        search_text_ar,
        meta_search_ar,
        tokenize = 'unicode61 remove_diacritics 0'
      );
    ''');
  }

  /// Indexes a record into `islamic_fts` (used by pipeline/tests when writable).
  Future<void> indexIslamicFtsEntry({
    required String contentType,
    required int contentId,
    required int categoryOrSurahId,
    required int sourceId,
    required String searchTextAr,
    required String metaSearchAr,
  }) async {
    await customStatement(
      'DELETE FROM islamic_fts WHERE content_type = ? AND content_id = ?',
      [contentType, contentId],
    );
    await customStatement(
      '''
      INSERT INTO islamic_fts (
        content_type,
        content_id,
        category_or_surah_id,
        source_id,
        search_text_ar,
        meta_search_ar
      ) VALUES (?, ?, ?, ?, ?, ?)
      ''',
      [
        contentType,
        contentId,
        categoryOrSurahId,
        sourceId,
        searchTextAr,
        metaSearchAr,
      ],
    );
  }

  /// Unified Arabic FTS5 search across Quran, Tafsir, Hadith, Wisdom, and
  /// Adhkar with optional filtering by [contentType], [sourceId], or
  /// [categoryOrSurahId].
  Future<List<IslamicSearchHit>> searchIslamicFts({
    required String rawQuery,
    String? contentType,
    int? sourceId,
    int? categoryOrSurahId,
    int limit = 100,
  }) async {
    final normalized = SearchNormalizer.normalizeQuranSearch(rawQuery);
    final ftsQuery = SearchNormalizer.buildFtsQuery(normalized);
    if (ftsQuery.isEmpty) return const [];

    final whereClauses = <String>['islamic_fts MATCH ?'];
    final vars = <Variable<Object>>[Variable.withString(ftsQuery)];

    if (contentType != null && contentType.isNotEmpty) {
      whereClauses.add('content_type = ?');
      vars.add(Variable.withString(contentType));
    }
    if (sourceId != null) {
      whereClauses.add('source_id = ?');
      vars.add(Variable.withInt(sourceId));
    }
    if (categoryOrSurahId != null) {
      whereClauses.add('category_or_surah_id = ?');
      vars.add(Variable.withInt(categoryOrSurahId));
    }

    vars.add(Variable.withInt(limit));

    final rows = await customSelect(
      'SELECT content_type, content_id, category_or_surah_id, source_id '
      'FROM islamic_fts '
      'WHERE ${whereClauses.join(' AND ')} '
      'ORDER BY bm25(islamic_fts) '
      'LIMIT ?',
      variables: vars,
    ).get();

    return rows
        .map(
          (r) => IslamicSearchHit(
            contentType: r.read<String>('content_type'),
            contentId: r.read<int>('content_id'),
            categoryOrSurahId: r.read<int>('category_or_surah_id'),
            sourceId: r.read<int>('source_id'),
          ),
        )
        .toList();
  }

  Future<int> countIslamicFtsRows() async {
    final row = await customSelect(
      'SELECT COUNT(*) AS cnt FROM islamic_fts',
    ).getSingle();
    return row.read<int>('cnt');
  }

  Future<List<QuranSurah>> getAllSurahs() {
    return (select(
      quranSurahs,
    )..orderBy([(t) => OrderingTerm.asc(t.surahNumber)])).get();
  }

  Future<List<QuranVerse>> getVersesBySurah(int surahId) {
    return (select(quranVerses)
          ..where((t) => t.surahId.equals(surahId))
          ..orderBy([(t) => OrderingTerm.asc(t.ayahNumber)]))
        .get();
  }

  Future<List<QuranTafsirData>> getTafsirForAyah({
    required int surahId,
    required int ayahNumber,
    int? tafsirSourceId,
  }) {
    final query = select(quranTafsir)
      ..where(
        (t) => t.surahId.equals(surahId) & t.ayahNumber.equals(ayahNumber),
      );
    if (tafsirSourceId != null) {
      query.where((t) => t.tafsirSourceId.equals(tafsirSourceId));
    }
    return query.get();
  }

  Future<List<HadithGrading>> getGradingsForHadith(int hadithId) {
    return (select(
      hadithGradings,
    )..where((t) => t.hadithId.equals(hadithId))).get();
  }

  Future<List<QuranTranslationSource>> getAllTranslationSources() {
    return (select(
      quranTranslationSources,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
  }

  Future<List<QuranTranslation>> getTranslationsForAyah({
    required int surahId,
    required int ayahNumber,
    int? translationSourceId,
  }) {
    final query = select(quranTranslations)
      ..where(
        (t) => t.surahId.equals(surahId) & t.ayahNumber.equals(ayahNumber),
      );
    if (translationSourceId != null) {
      query.where((t) => t.translationSourceId.equals(translationSourceId));
    }
    return query.get();
  }
}
