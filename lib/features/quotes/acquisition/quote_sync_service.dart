import 'package:drift/drift.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';
import 'package:quotely/features/quotes/acquisition/quote_source_adapter.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Summary of an incremental hybrid sync run across one or more [QuoteSourceAdapter]s.
class QuoteSyncResult {
  const QuoteSyncResult({
    required this.fetchedCount,
    required this.insertedCount,
    required this.skippedDuplicateCount,
    required this.succeededSources,
    required this.failedSources,
  });

  final int fetchedCount;
  final int insertedCount;
  final int skippedDuplicateCount;
  final List<String> succeededSources;
  final Map<String, String> failedSources;

  bool get hasAnySuccess => succeededSources.isNotEmpty;
}

/// Validates, deduplicates, and caches quotes from [QuoteSourceAdapter]s into
/// local SQLite (`quotely.db`) for full offline availability.
class QuoteSyncService {
  QuoteSyncService({required this.db, required this.adapters, this.prefs});

  final AppDatabase db;
  final List<QuoteSourceAdapter> adapters;
  final SharedPreferences? prefs;

  static const String lastSyncPrefKey = 'quotely.hybrid_sync.last_at';
  static const Set<String> _validLanguages = {'ar', 'en', 'hi'};
  static const Set<String> _validAttributionStatuses = {
    'verified',
    'attributed',
    'traditional',
    'unverified',
    'personal',
  };

  DateTime? get lastSyncAt {
    final raw = prefs?.getString(lastSyncPrefKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  /// Fetches from all configured [adapters], retaining partial successes even if
  /// individual adapters fail or the device is offline.
  Future<QuoteSyncResult> syncAll({int limitPerAdapter = 5}) async {
    var fetched = 0;
    var inserted = 0;
    var skippedDup = 0;
    final succeeded = <String>[];
    final failed = <String, String>{};

    final existingNorm = await _loadNormalizedExistingQuotes();

    for (final adapter in adapters) {
      try {
        final records = await adapter.fetchQuotes(limit: limitPerAdapter);
        fetched += records.length;
        succeeded.add(adapter.sourceId);

        for (final rec in records) {
          final text = rec.originalText.trim();
          final lang = rec.originalLanguage.trim().toLowerCase();
          if (text.length < 8 || !_validLanguages.contains(lang)) {
            continue;
          }
          final normKey = _dedupKey(text);
          if (normKey.isEmpty || existingNorm.contains(normKey)) {
            skippedDup++;
            continue;
          }

          await _persistRecord(rec);
          existingNorm.add(normKey);
          inserted++;
        }
      } catch (e) {
        failed[adapter.sourceId] = e.toString();
      }
    }

    if (succeeded.isNotEmpty && prefs != null) {
      await prefs!.setString(
        lastSyncPrefKey,
        DateTime.now().toUtc().toIso8601String(),
      );
    }

    return QuoteSyncResult(
      fetchedCount: fetched,
      insertedCount: inserted,
      skippedDuplicateCount: skippedDup,
      succeededSources: succeeded,
      failedSources: failed,
    );
  }

  Future<Set<String>> _loadNormalizedExistingQuotes() async {
    final rows = await db
        .customSelect('SELECT original_text FROM quotes')
        .get();
    return rows
        .map((r) => _dedupKey(r.read<String>('original_text')))
        .where((k) => k.isNotEmpty)
        .toSet();
  }

  static String _dedupKey(String text) {
    final normalized = SearchNormalizer.normalizeArabic(text);
    return normalized
        .replaceAll(RegExp(r'[^\w\u0600-\u06FF\u0900-\u097F]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  Future<void> _persistRecord(AcquiredQuoteRecord rec) async {
    await db.transaction(() async {
      final licenseId = await _ensureLicense(
        code: rec.licenseCode,
        name: rec.licenseName,
        url: rec.licenseEvidence,
      );
      final sourceId = await _ensureSource(
        sourceName: rec.sourceName,
        sourceUrl: rec.sourceUrl,
        licenseId: licenseId,
      );
      final categoryId = await _ensureCategory(rec.categorySlug);
      final authorId = await _ensureAuthor(
        name: rec.authorName,
        nationality: rec.authorNationality,
        sourceReference: rec.sourceUrl,
      );

      final lang = rec.originalLanguage.trim().toLowerCase();
      final status = _validAttributionStatuses.contains(rec.attributionStatus)
          ? rec.attributionStatus
          : 'attributed';

      final searchAr = lang == 'ar'
          ? SearchNormalizer.normalizeArabic(rec.originalText)
          : '';
      final searchEn = lang == 'en'
          ? SearchNormalizer.normalizeEnglish(rec.originalText)
          : '';
      final searchHi = lang == 'hi'
          ? SearchNormalizer.normalizeEnglish(rec.originalText)
          : '';

      await db
          .into(db.quotes)
          .insert(
            QuotesCompanion.insert(
              originalText: rec.originalText.trim(),
              originalLanguage: lang,
              hindiText: lang == 'hi'
                  ? Value(rec.originalText.trim())
                  : const Value.absent(),
              translationStatus: const Value('native'),
              authorId: authorId,
              categoryId: categoryId,
              sourceId: Value(sourceId),
              attributionStatus: Value(status),
              licenseId: licenseId,
              originalWorkRights: Value(rec.licenseName),
              translationRights: const Value('N/A (original language)'),
              licenseEvidence: Value(rec.licenseEvidence),
              origin: const Value('editorial'),
              searchTextAr: Value(searchAr),
              searchTextEn: Value(searchEn),
              searchTextHi: Value(searchHi),
            ),
          );
    });
  }

  Future<int> _ensureLicense({
    required String code,
    required String name,
    required String url,
  }) async {
    final existing = await (db.select(
      db.licenses,
    )..where((t) => t.code.equals(code))).getSingleOrNull();
    if (existing != null) return existing.id;
    return db
        .into(db.licenses)
        .insert(
          LicensesCompanion.insert(code: code, name: name, url: Value(url)),
        );
  }

  Future<int> _ensureSource({
    required String sourceName,
    required String sourceUrl,
    required int licenseId,
  }) async {
    final existing = await (db.select(
      db.sources,
    )..where((t) => t.sourceName.equals(sourceName))).getSingleOrNull();
    if (existing != null) return existing.id;
    return db
        .into(db.sources)
        .insert(
          SourcesCompanion.insert(
            sourceName: sourceName,
            sourceUrl: Value(sourceUrl),
            licenseId: licenseId,
          ),
        );
  }

  Future<int> _ensureCategory(String slug) async {
    final existing = await (db.select(
      db.categories,
    )..where((t) => t.slug.equals(slug))).getSingleOrNull();
    if (existing != null) return existing.id;
    final fallback = await (db.select(
      db.categories,
    )..where((t) => t.slug.equals('wisdom'))).getSingleOrNull();
    if (fallback != null) return fallback.id;
    return db
        .into(db.categories)
        .insert(
          CategoriesCompanion.insert(
            slug: slug,
            nameAr: slug,
            nameEn: slug,
            icon: 'auto_awesome',
          ),
        );
  }

  Future<int> _ensureAuthor({
    required String name,
    String? nationality,
    String? sourceReference,
  }) async {
    final cleanName = name.trim();
    final existing = await (db.select(
      db.authors,
    )..where((t) => t.nameEn.equals(cleanName))).getSingleOrNull();
    if (existing != null) return existing.id;
    return db
        .into(db.authors)
        .insert(
          AuthorsCompanion.insert(
            nameAr: cleanName,
            nameEn: cleanName,
            nationality: Value(nationality),
            sourceReference: Value(sourceReference),
          ),
        );
  }
}
