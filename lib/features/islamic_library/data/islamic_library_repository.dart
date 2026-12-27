import 'package:drift/drift.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';
import 'package:quotely/features/islamic_library/domain/discovery_models.dart';
import 'package:quotely/features/islamic_library/domain/islamic_models.dart';

/// Offline-first repository combining read-only religious texts from
/// `islamic_library.db` with user favorites and reading history in `quotely.db`.
class IslamicLibraryRepository {
  IslamicLibraryRepository({
    required IslamicDatabase islamicDb,
    required AppDatabase userDb,
  }) : _islamicDb = islamicDb,
       _userDb = userDb;

  final IslamicDatabase _islamicDb;
  final AppDatabase _userDb;

  Future<IslamicLibraryOverviewStats> getOverviewStats() async {
    final surahs = await _islamicDb.getAllSurahs();
    final totalCanonicalAyat = surahs.fold<int>(
      0,
      (sum, s) => sum + s.ayahCount,
    );

    final verseCountRow = await _islamicDb
        .customSelect(
          'SELECT COUNT(*) AS cnt, COUNT(DISTINCT surah_id) AS surah_cnt '
          'FROM quran_verses',
        )
        .getSingle();
    final tafsirCountRow = await _islamicDb
        .customSelect(
          'SELECT (SELECT COUNT(*) FROM tafsir_sources) AS src_cnt, '
          '(SELECT COUNT(*) FROM quran_tafsir) AS entry_cnt, '
          '(SELECT COUNT(*) FROM hadith) AS hadith_cnt, '
          '(SELECT COUNT(*) FROM islamic_sayings) AS wisdom_cnt, '
          '(SELECT COUNT(*) FROM adhkar) AS adhkar_cnt',
        )
        .getSingle();

    return IslamicLibraryOverviewStats(
      totalSurahs: surahs.length,
      totalCanonicalAyat: totalCanonicalAyat,
      availableVersesCount: verseCountRow.read<int>('cnt'),
      surahsWithVersesCount: verseCountRow.read<int>('surah_cnt'),
      tafsirSourcesCount: tafsirCountRow.read<int>('src_cnt'),
      availableTafsirCount: tafsirCountRow.read<int>('entry_cnt'),
      hadithCount: tafsirCountRow.read<int>('hadith_cnt'),
      wisdomCount: tafsirCountRow.read<int>('wisdom_cnt'),
      adhkarCount: tafsirCountRow.read<int>('adhkar_cnt'),
    );
  }

  Future<List<SurahWithAvailability>> getAllSurahsWithAvailability() async {
    final surahs = await _islamicDb.getAllSurahs();
    final verseRows = await _islamicDb
        .customSelect(
          'SELECT surah_id, COUNT(*) AS cnt FROM quran_verses GROUP BY surah_id',
        )
        .get();
    final tafsirRows = await _islamicDb
        .customSelect(
          'SELECT surah_id, COUNT(*) AS cnt FROM quran_tafsir GROUP BY surah_id',
        )
        .get();

    final verseCounts = {
      for (final r in verseRows) r.read<int>('surah_id'): r.read<int>('cnt'),
    };
    final tafsirCounts = {
      for (final r in tafsirRows) r.read<int>('surah_id'): r.read<int>('cnt'),
    };

    return surahs
        .map(
          (s) => SurahWithAvailability(
            surah: s,
            availableVersesCount: verseCounts[s.id] ?? 0,
            availableTafsirCount: tafsirCounts[s.id] ?? 0,
          ),
        )
        .toList();
  }

  Future<QuranSurah?> getSurahById(int surahId) {
    return (_islamicDb.select(
      _islamicDb.quranSurahs,
    )..where((t) => t.id.equals(surahId))).getSingleOrNull();
  }

  Future<List<QuranVerse>> getVersesBySurah(int surahId) {
    return _islamicDb.getVersesBySurah(surahId);
  }

  /// Returns every currently bundled verse of [surahId] paired with ONLY its
  /// own verified Tafsir entries and English translations.
  Future<List<AyahWithTafsirPair>> getVersesWithInlineTafsirBySurah(
    int surahId,
  ) async {
    final surah = await getSurahById(surahId);
    if (surah == null) return const [];

    final verses = await getVersesBySurah(surahId);
    if (verses.isEmpty) return const [];

    final tafsirRows = await (_islamicDb.select(
      _islamicDb.quranTafsir,
    )..where((t) => t.surahId.equals(surahId))).get();
    final sources = await getAllTafsirSources();
    final sourceMap = {for (final s in sources) s.id: s};

    final transRows = await (_islamicDb.select(
      _islamicDb.quranTranslations,
    )..where((t) => t.surahId.equals(surahId))).get();
    final transSources = await _islamicDb.getAllTranslationSources();
    final transSourceMap = {for (final s in transSources) s.id: s};

    final favIds = await getFavoriteIds('quran');

    final tafsirByAyah = <int, List<TafsirEntryWithSource>>{};
    for (final row in tafsirRows) {
      final src = sourceMap[row.tafsirSourceId];
      if (src == null) continue;
      tafsirByAyah
          .putIfAbsent(row.ayahNumber, () => <TafsirEntryWithSource>[])
          .add(TafsirEntryWithSource(entry: row, source: src));
    }

    final transByAyah = <int, List<QuranTranslationWithSource>>{};
    for (final row in transRows) {
      final src = transSourceMap[row.translationSourceId];
      if (src == null) continue;
      transByAyah
          .putIfAbsent(row.ayahNumber, () => <QuranTranslationWithSource>[])
          .add(QuranTranslationWithSource(entry: row, source: src));
    }

    return verses
        .map(
          (v) => AyahWithTafsirPair(
            surah: surah,
            verse: v,
            tafsirEntries: tafsirByAyah[v.ayahNumber] ?? const [],
            translations: transByAyah[v.ayahNumber] ?? const [],
            isFavorite: favIds.contains(v.id),
          ),
        )
        .toList();
  }

  /// Fast, memory-safe loader for verified `Ayah + Tafsir + Translation` pairs.
  ///
  /// When [surahId] is null on a full 6,236-verse corpus, samples up to [limit]
  /// distinct Ayat with verified Tafsir so Home / Discovery opens in <25ms.
  Future<List<AyahWithTafsirPair>> getAllVerifiedAyahWithTafsirPairs({
    int? surahId,
    List<int>? onlyVerseIds,
    int limit = 40,
  }) async {
    List<int> verseIds;
    if (onlyVerseIds != null) {
      verseIds = onlyVerseIds.toSet().toList()..sort();
    } else if (surahId != null) {
      final rows = await _islamicDb
          .customSelect(
            'SELECT DISTINCT (surah_id * 1000 + ayah_number) AS vid '
            'FROM quran_tafsir WHERE surah_id = ? ORDER BY vid LIMIT ?',
            variables: [Variable.withInt(surahId), Variable.withInt(limit)],
          )
          .get();
      verseIds = rows.map((r) => r.read<int>('vid')).toList();
    } else {
      final rows = await _islamicDb
          .customSelect(
            'SELECT DISTINCT (surah_id * 1000 + ayah_number) AS vid '
            'FROM quran_tafsir ORDER BY RANDOM() LIMIT ?',
            variables: [Variable.withInt(limit)],
          )
          .get();
      verseIds = rows.map((r) => r.read<int>('vid')).toList();
    }
    if (verseIds.isEmpty) return const [];

    final verses = await (_islamicDb.select(
      _islamicDb.quranVerses,
    )..where((t) => t.id.isIn(verseIds))).get();
    if (verses.isEmpty) return const [];

    final surahIds = verses.map((v) => v.surahId).toSet().toList();
    final surahs = await (_islamicDb.select(
      _islamicDb.quranSurahs,
    )..where((t) => t.id.isIn(surahIds))).get();
    final surahMap = {for (final s in surahs) s.id: s};

    final sources = await getAllTafsirSources();
    final sourceMap = {for (final s in sources) s.id: s};
    final transSources = await _islamicDb.getAllTranslationSources();
    final transSourceMap = {for (final s in transSources) s.id: s};
    final favIds = await getFavoriteIds('quran');

    final result = <AyahWithTafsirPair>[];
    for (final verse in verses) {
      final surah = surahMap[verse.surahId];
      if (surah == null) continue;
      final tRows = await _islamicDb.getTafsirForAyah(
        surahId: verse.surahId,
        ayahNumber: verse.ayahNumber,
      );
      if (tRows.isEmpty) continue;
      final trRows = await _islamicDb.getTranslationsForAyah(
        surahId: verse.surahId,
        ayahNumber: verse.ayahNumber,
      );
      result.add(
        AyahWithTafsirPair(
          surah: surah,
          verse: verse,
          tafsirEntries: tRows
              .where((r) => sourceMap.containsKey(r.tafsirSourceId))
              .map(
                (r) => TafsirEntryWithSource(
                  entry: r,
                  source: sourceMap[r.tafsirSourceId]!,
                ),
              )
              .toList(),
          translations: trRows
              .where((r) => transSourceMap.containsKey(r.translationSourceId))
              .map(
                (r) => QuranTranslationWithSource(
                  entry: r,
                  source: transSourceMap[r.translationSourceId]!,
                ),
              )
              .toList(),
          isFavorite: favIds.contains(verse.id),
        ),
      );
    }
    return result;
  }

  Future<Set<int>> getAyahNumbersWithTafsir(int surahId) async {
    final rows = await _islamicDb
        .customSelect(
          'SELECT DISTINCT ayah_number FROM quran_tafsir WHERE surah_id = ?',
          variables: [Variable.withInt(surahId)],
        )
        .get();
    return rows.map((r) => r.read<int>('ayah_number')).toSet();
  }

  Future<List<TafsirSource>> getAllTafsirSources() {
    return (_islamicDb.select(
      _islamicDb.tafsirSources,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
  }

  Future<List<TafsirEntryWithSource>> getTafsirForAyah({
    required int surahId,
    required int ayahNumber,
    int? tafsirSourceId,
  }) async {
    final entries = await _islamicDb.getTafsirForAyah(
      surahId: surahId,
      ayahNumber: ayahNumber,
      tafsirSourceId: tafsirSourceId,
    );
    if (entries.isEmpty) return const [];

    final sources = await getAllTafsirSources();
    final sourceMap = {for (final s in sources) s.id: s};

    return entries
        .where((e) => sourceMap.containsKey(e.tafsirSourceId))
        .map(
          (e) => TafsirEntryWithSource(
            entry: e,
            source: sourceMap[e.tafsirSourceId]!,
          ),
        )
        .toList();
  }

  Future<AyahDetailBundle?> getAyahDetail({
    required int surahId,
    required int ayahNumber,
  }) async {
    final surah = await getSurahById(surahId);
    if (surah == null) return null;

    final verses = await getVersesBySurah(surahId);
    QuranVerse? target;
    for (final v in verses) {
      if (v.ayahNumber == ayahNumber) {
        target = v;
        break;
      }
    }
    if (target == null) return null;

    final tafsir = await getTafsirForAyah(
      surahId: surahId,
      ayahNumber: ayahNumber,
    );
    final transRows = await _islamicDb.getTranslationsForAyah(
      surahId: surahId,
      ayahNumber: ayahNumber,
    );
    final transSources = await _islamicDb.getAllTranslationSources();
    final transSourceMap = {for (final s in transSources) s.id: s};
    final translations = transRows
        .where((r) => transSourceMap.containsKey(r.translationSourceId))
        .map(
          (r) => QuranTranslationWithSource(
            entry: r,
            source: transSourceMap[r.translationSourceId]!,
          ),
        )
        .toList();

    final isFav = await _userDb.isContentFavorite(
      contentType: 'quran',
      contentId: target.id,
    );

    return AyahDetailBundle(
      surah: surah,
      verse: target,
      tafsirEntries: tafsir,
      translations: translations,
      isFavorite: isFav,
      availableAyahNumbersInSurah: verses.map((v) => v.ayahNumber).toList(),
    );
  }

  /// Searches Quranic verses via unified `islamic_fts` (Arabic normalized).
  Future<List<QuranVerseSearchResult>> searchQuranVerses(
    String rawQuery,
  ) async {
    final trimmed = rawQuery.trim();
    if (trimmed.isEmpty) return const [];

    final hits = await _islamicDb.searchIslamicFts(
      rawQuery: trimmed,
      contentType: 'quran',
      limit: 60,
    );
    if (hits.isEmpty) return const [];

    final verseIds = hits.map((h) => h.contentId).toList();
    final verses = await (_islamicDb.select(
      _islamicDb.quranVerses,
    )..where((t) => t.id.isIn(verseIds))).get();
    final surahs = await _islamicDb.getAllSurahs();

    final verseById = {for (final v in verses) v.id: v};
    final surahById = {for (final s in surahs) s.id: s};

    final results = <QuranVerseSearchResult>[];
    for (final hit in hits) {
      final v = verseById[hit.contentId];
      if (v == null) continue;
      final s = surahById[v.surahId];
      if (s == null) continue;
      results.add(QuranVerseSearchResult(surah: s, verse: v));
    }
    return results;
  }

  /// Returns the set of favorited IDs for a given Islamic content type
  /// (`quran` | `tafsir`).
  Future<Set<int>> getFavoriteIds(String contentType) async {
    final rows = await _userDb.getContentFavorites(contentType: contentType);
    return rows.map((r) => r.contentId).toSet();
  }

  Future<List<QuranVerseSearchResult>> getFavoriteQuranVerses() async {
    final favs = await _userDb.getContentFavorites(contentType: 'quran');
    if (favs.isEmpty) return const [];

    final ids = favs.map((f) => f.contentId).toList();
    final verses = await (_islamicDb.select(
      _islamicDb.quranVerses,
    )..where((t) => t.id.isIn(ids))).get();
    final surahs = await _islamicDb.getAllSurahs();

    final verseById = {for (final v in verses) v.id: v};
    final surahById = {for (final s in surahs) s.id: s};

    final results = <QuranVerseSearchResult>[];
    for (final fav in favs) {
      final v = verseById[fav.contentId];
      if (v == null) continue;
      final s = surahById[v.surahId];
      if (s == null) continue;
      results.add(QuranVerseSearchResult(surah: s, verse: v));
    }
    return results;
  }

  Future<bool> toggleFavorite({
    required String contentType,
    required int contentId,
  }) {
    return _userDb.toggleContentFavorite(
      contentType: contentType,
      contentId: contentId,
    );
  }

  Future<void> recordReadingHistory({
    required String contentType,
    required int contentId,
    required String titleSnapshot,
  }) {
    return _userDb.recordContentReadingHistory(
      contentType: contentType,
      contentId: contentId,
      titleSnapshot: titleSnapshot,
    );
  }

  Future<List<ContentReadingHistoryData>> getRecentReadingHistory({
    int limit = 8,
  }) {
    return _userDb.getContentReadingHistory(limit: limit);
  }

  // ---------------------------------------------------------------------------
  // Thematic Links & Cross-Section Verified Content (Unified Discovery)
  // ---------------------------------------------------------------------------

  Future<List<IslamicTopic>> getAllTopics() {
    return (_islamicDb.select(
      _islamicDb.islamicTopics,
    )..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).get();
  }

  /// Loads all verified `LinkedReflectionBundle`s (Ayah + its exact Tafsir +
  /// editorially reviewed related quotes/hadiths/verses).
  Future<List<LinkedReflectionBundle>> getLinkedReflectionBundles({
    int? topicId,
    int? surahId,
    bool requireRelatedQuote = false,
  }) async {
    final links = await (_islamicDb.select(
      _islamicDb.thematicLinks,
    )..where((t) => t.reviewStatus.equals('verified'))).get();

    final linkedVerseIds = requireRelatedQuote
        ? links
              .where((l) => l.targetType == 'wisdom' || l.targetType == 'quote')
              .map((l) => l.verseId)
              .toSet()
              .toList()
        : (topicId != null
              ? links
                    .where((l) => l.topicId == topicId)
                    .map((l) => l.verseId)
                    .toSet()
                    .toList()
              : null);

    final pairs = await getAllVerifiedAyahWithTafsirPairs(
      surahId: surahId,
      onlyVerseIds: linkedVerseIds,
      limit: 30,
    );
    if (pairs.isEmpty) return const [];

    final topics = await getAllTopics();
    final topicById = {for (final t in topics) t.id: t};

    final sayingIds = links
        .where((l) => l.targetType == 'wisdom')
        .map((l) => l.targetId)
        .toSet()
        .toList();
    final sayings = sayingIds.isEmpty
        ? const <IslamicSaying>[]
        : await (_islamicDb.select(
            _islamicDb.islamicSayings,
          )..where((t) => t.id.isIn(sayingIds))).get();
    final sayingById = {for (final s in sayings) s.id: s};

    final hadithIds = links
        .where((l) => l.targetType == 'hadith')
        .map((l) => l.targetId)
        .toSet()
        .toList();
    final hadiths = hadithIds.isEmpty
        ? const <HadithEntry>[]
        : await (_islamicDb.select(
            _islamicDb.hadithEntries,
          )..where((t) => t.id.isIn(hadithIds))).get();
    final hadithById = {for (final h in hadiths) h.id: h};
    final books = await _islamicDb.select(_islamicDb.hadithBooks).get();
    final bookById = {for (final b in books) b.id: b};
    final gradings = hadithIds.isEmpty
        ? const <HadithGrading>[]
        : await (_islamicDb.select(
            _islamicDb.hadithGradings,
          )..where((t) => t.hadithId.isIn(hadithIds))).get();
    final gradingsByHadith = <int, List<HadithGrading>>{};
    for (final g in gradings) {
      gradingsByHadith.putIfAbsent(g.hadithId, () => []).add(g);
    }

    final relVerseIds = links
        .where((l) => l.targetType == 'quran')
        .map((l) => l.targetId)
        .toSet()
        .toList();
    final surahs = await _islamicDb.getAllSurahs();
    final surahById = {for (final s in surahs) s.id: s};
    final verses = relVerseIds.isEmpty
        ? const <QuranVerse>[]
        : await (_islamicDb.select(
            _islamicDb.quranVerses,
          )..where((t) => t.id.isIn(relVerseIds))).get();
    final verseById = {for (final v in verses) v.id: v};

    final linksByVerse = <int, List<ThematicLink>>{};
    for (final l in links) {
      linksByVerse.putIfAbsent(l.verseId, () => []).add(l);
    }

    final bundles = <LinkedReflectionBundle>[];
    for (final pair in pairs) {
      final verseLinks = linksByVerse[pair.verse.id] ?? const [];
      if (topicId != null && !verseLinks.any((l) => l.topicId == topicId)) {
        continue;
      }

      final relatedQuotes = <RelatedQuoteItem>[];
      final relatedHadiths = <RelatedHadithItem>[];
      final relatedVerses = <RelatedVerseItem>[];
      IslamicTopic? primaryTopic;

      for (final lk in verseLinks) {
        final tp = topicById[lk.topicId];
        primaryTopic ??= tp;

        if (lk.targetType == 'wisdom') {
          final s = sayingById[lk.targetId];
          if (s != null && s.attributionStatus == 'verified') {
            relatedQuotes.add(
              RelatedQuoteItem(
                linkId: lk.id,
                targetType: 'wisdom',
                targetId: s.id,
                textAr: s.sayingTextAr,
                speakerAr: s.speakerAr ?? '',
                sourceAr: [
                  if (s.bookTitleAr != null && s.bookTitleAr!.isNotEmpty)
                    s.bookTitleAr!,
                  if (s.volumePage != null && s.volumePage!.isNotEmpty)
                    s.volumePage!,
                ].join(' • '),
                attributionStatus: s.attributionStatus,
                relationReasonAr: lk.relationReasonAr,
                relationReasonEn: lk.relationReasonEn,
                topic: tp,
              ),
            );
          }
        } else if (lk.targetType == 'hadith') {
          final h = hadithById[lk.targetId];
          final b = h != null ? bookById[h.bookId] : null;
          if (h != null && b != null) {
            relatedHadiths.add(
              RelatedHadithItem(
                hadith: h,
                book: b,
                gradings: gradingsByHadith[h.id] ?? const [],
                relationReasonAr: lk.relationReasonAr,
                relationReasonEn: lk.relationReasonEn,
                topic: tp,
              ),
            );
          }
        } else if (lk.targetType == 'quran') {
          final v = verseById[lk.targetId];
          final s = v != null ? surahById[v.surahId] : null;
          if (v != null && s != null) {
            relatedVerses.add(
              RelatedVerseItem(
                surah: s,
                verse: v,
                relationReasonAr: lk.relationReasonAr,
                relationReasonEn: lk.relationReasonEn,
                topic: tp,
              ),
            );
          }
        }
      }

      if (requireRelatedQuote && relatedQuotes.isEmpty) continue;

      bundles.add(
        LinkedReflectionBundle(
          pair: pair,
          primaryTopic: primaryTopic,
          relatedQuotes: relatedQuotes,
          relatedHadiths: relatedHadiths,
          relatedVerses: relatedVerses,
        ),
      );
    }

    return bundles;
  }

  Future<LinkedReflectionBundle?> getLinkedReflectionForVerse(
    int verseId,
  ) async {
    final pairs = await getAllVerifiedAyahWithTafsirPairs(
      onlyVerseIds: [verseId],
      limit: 1,
    );
    if (pairs.isEmpty) return null;
    final bundles = await getLinkedReflectionBundles(
      surahId: pairs.first.surah.id,
    );
    for (final b in bundles) {
      if (b.pair.verse.id == verseId) return b;
    }
    return LinkedReflectionBundle(pair: pairs.first);
  }

  /// All verified Prophetic Hadiths paired with book, gradings, and favorite state.
  Future<List<HadithDiscoveryData>> getAllVerifiedHadiths() async {
    final hadiths = await (_islamicDb.select(
      _islamicDb.hadithEntries,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
    if (hadiths.isEmpty) return const [];

    final books = await _islamicDb.select(_islamicDb.hadithBooks).get();
    final bookById = {for (final b in books) b.id: b};
    final gradings = await _islamicDb.select(_islamicDb.hadithGradings).get();
    final explanations = await _islamicDb
        .select(_islamicDb.hadithExplanations)
        .get();
    final favIds = await getFavoriteIds('hadith');

    final gradingsById = <int, List<HadithGrading>>{};
    for (final g in gradings) {
      gradingsById.putIfAbsent(g.hadithId, () => []).add(g);
    }
    final expById = <int, List<HadithExplanation>>{};
    for (final e in explanations) {
      expById.putIfAbsent(e.hadithId, () => []).add(e);
    }

    return hadiths
        .where((h) => bookById.containsKey(h.bookId))
        .map(
          (h) => HadithDiscoveryData(
            hadith: h,
            book: bookById[h.bookId]!,
            gradings: gradingsById[h.id] ?? const [],
            explanations: expById[h.id] ?? const [],
            isFavorite: favIds.contains(h.id),
          ),
        )
        .toList();
  }

  /// Returns only Hadith collections that currently hold rows in `hadith`.
  Future<List<HadithBook>> getHadithBooks() async {
    final rows = await _islamicDb
        .customSelect(
          'SELECT DISTINCT b.* FROM hadith_books b '
          'INNER JOIN hadith h ON h.book_id = b.id ORDER BY b.id ASC',
        )
        .get();
    return rows
        .map(
          (r) => HadithBook(
            id: r.read<int>('id'),
            slug: r.read<String>('slug'),
            nameAr: r.read<String>('name_ar'),
            nameEn: r.read<String>('name_en'),
            authorAr: r.read<String>('author_ar'),
            authorEn: r.read<String>('author_en'),
            sourceId: r.read<int>('source_id'),
          ),
        )
        .toList();
  }

  /// Returns a single [HadithDiscoveryData] by [hadithId] with its book,
  /// gradings, explanations, and favorite state in `quotely.db`.
  Future<HadithDiscoveryData?> getHadithById(int hadithId) async {
    final h = await (_islamicDb.select(
      _islamicDb.hadithEntries,
    )..where((t) => t.id.equals(hadithId))).getSingleOrNull();
    if (h == null) return null;

    final book = await (_islamicDb.select(
      _islamicDb.hadithBooks,
    )..where((t) => t.id.equals(h.bookId))).getSingleOrNull();
    if (book == null) return null;

    final gradings = await (_islamicDb.select(
      _islamicDb.hadithGradings,
    )..where((t) => t.hadithId.equals(hadithId))).get();
    final explanations = await (_islamicDb.select(
      _islamicDb.hadithExplanations,
    )..where((t) => t.hadithId.equals(hadithId))).get();
    final favIds = await getFavoriteIds('hadith');

    return HadithDiscoveryData(
      hadith: h,
      book: book,
      gradings: gradings,
      explanations: explanations,
      isFavorite: favIds.contains(h.id),
    );
  }

  /// Searches & filters Hadiths using `islamic_fts` (Arabic normalized +
  /// English), optional [bookId], optional [gradeFilter] (`'sahih'` | `'hasan'`),
  /// and optional [favoritesOnly].
  Future<List<HadithDiscoveryData>> searchHadiths({
    String query = '',
    int? bookId,
    String? gradeFilter,
    bool favoritesOnly = false,
  }) async {
    final trimmed = query.trim();
    Set<int>? ftsMatchedIds;
    if (trimmed.isNotEmpty) {
      final ftsQuery = SearchNormalizer.buildFtsQuery(trimmed);
      if (ftsQuery.isNotEmpty) {
        final rows = await _islamicDb
            .customSelect(
              "SELECT content_id FROM islamic_fts WHERE content_type = 'hadith' "
              'AND islamic_fts MATCH ? ORDER BY bm25(islamic_fts)',
              variables: [Variable.withString(ftsQuery)],
            )
            .get();
        ftsMatchedIds = rows.map((r) => r.read<int>('content_id')).toSet();
      } else {
        ftsMatchedIds = <int>{};
      }
    }

    final all = await getAllVerifiedHadiths();
    final lowerQuery = trimmed.toLowerCase();

    return all.where((item) {
      if (bookId != null && item.hadith.bookId != bookId) return false;
      if (favoritesOnly && !item.isFavorite) return false;

      if (gradeFilter == 'sahih') {
        final matchSahih = item.gradings.any(
          (g) =>
              g.gradeAr.contains('صحيح') ||
              (g.gradeEn?.toLowerCase().contains('sahih') ?? false) ||
              (g.gradeEn?.toLowerCase().contains('authentic') ?? false),
        );
        if (!matchSahih) return false;
      } else if (gradeFilter == 'hasan') {
        final matchHasan = item.gradings.any(
          (g) =>
              g.gradeAr.contains('حسن') ||
              (g.gradeEn?.toLowerCase().contains('hasan') ?? false) ||
              (g.gradeEn?.toLowerCase().contains('good') ?? false),
        );
        if (!matchHasan) return false;
      }

      if (trimmed.isNotEmpty) {
        final idHit = ftsMatchedIds?.contains(item.hadith.id) ?? false;
        final numberHit = item.hadith.hadithNumber.toLowerCase().contains(
          lowerQuery,
        );
        final titleHit =
            (item.hadith.titleEn?.toLowerCase().contains(lowerQuery) ??
                false) ||
            (item.hadith.titleAr?.contains(trimmed) ?? false);
        final narratorHit =
            (item.hadith.narratorEn?.toLowerCase().contains(lowerQuery) ??
                false) ||
            (item.hadith.narratorAr?.contains(trimmed) ?? false);
        if (!idHit && !numberHit && !titleHit && !narratorHit) return false;
      }
      return true;
    }).toList();
  }

  /// All verified/attributed Islamic Wisdom sayings paired with category and favorite state.
  Future<List<WisdomDiscoveryData>> getAllVerifiedWisdomSayings() async {
    final sayings =
        await (_islamicDb.select(_islamicDb.islamicSayings)
              ..where(
                (t) =>
                    t.attributionStatus.equals('verified') |
                    t.attributionStatus.equals('attributed'),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.id)]))
            .get();
    if (sayings.isEmpty) return const [];

    final cats = await _islamicDb
        .select(_islamicDb.islamicWisdomCategories)
        .get();
    final catById = {for (final c in cats) c.id: c};
    final favIds = await getFavoriteIds('wisdom');

    return sayings
        .where((s) => catById.containsKey(s.categoryId))
        .map(
          (s) => WisdomDiscoveryData(
            saying: s,
            category: catById[s.categoryId]!,
            isFavorite: favIds.contains(s.id),
          ),
        )
        .toList();
  }

  /// All verified Adhkar & Duas paired with category and favorite state.
  Future<List<DhikrDiscoveryData>> getAllVerifiedAdhkar() async {
    final entries = await (_islamicDb.select(
      _islamicDb.adhkarEntries,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
    if (entries.isEmpty) return const [];

    final cats = await _islamicDb.select(_islamicDb.adhkarCategories).get();
    final catById = {for (final c in cats) c.id: c};
    final favIds = await getFavoriteIds('dhikr');

    return entries
        .where((a) => catById.containsKey(a.categoryId))
        .map(
          (a) => DhikrDiscoveryData(
            dhikr: a,
            category: catById[a.categoryId]!,
            isFavorite: favIds.contains(a.id),
          ),
        )
        .toList();
  }
}
