import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';

/// Represents a single rejected quotation record during JSON ingestion.
class RejectedQuoteEntry {
  const RejectedQuoteEntry({
    required this.index,
    required this.preview,
    required this.reasons,
  });

  final int index;
  final String preview;
  final List<String> reasons;

  Map<String, dynamic> toJson() => {
    'index': index,
    'preview': preview,
    'reasons': reasons,
  };
}

/// Structured report produced by [QuoteSeedImporter].
class QuoteImportReport {
  const QuoteImportReport({
    required this.totalInputCount,
    required this.acceptedCount,
    required this.skippedDuplicateCount,
    required this.rejectedItems,
  });

  final int totalInputCount;
  final int acceptedCount;
  final int skippedDuplicateCount;
  final List<RejectedQuoteEntry> rejectedItems;

  int get rejectedCount => rejectedItems.length;

  Map<String, dynamic> toJson() => {
    'total_input': totalInputCount,
    'accepted': acceptedCount,
    'skipped_duplicates': skippedDuplicateCount,
    'rejected': rejectedCount,
    'rejected_items': rejectedItems.map((e) => e.toJson()).toList(),
  };
}

/// Idempotent, validated JSON-to-SQLite ingestion service for Quotely.
///
/// Pipeline stages:
/// 1. Schema & field validation
/// 2. Attribution & redistribution license verification
/// 3. Deduplication (within batch & against existing database rows)
/// 4. Safe persistence preserving original text + FTS5 synchronization
class QuoteSeedImporter {
  QuoteSeedImporter(this.db);

  final AppDatabase db;

  static const Set<String> _validLanguages = {'ar', 'en', 'hi'};
  static const Set<String> _validOrigins = {'editorial', 'user'};
  static const Set<String> _validTranslationStatuses = {
    'native',
    'reviewed',
    'untranslated',
    'user_provided',
  };
  static const Set<String> _validAttributionStatuses = {
    'verified',
    'attributed',
    'traditional',
    'unverified',
    'personal',
  };

  /// Imports a raw JSON string into [db] and returns a detailed [QuoteImportReport].
  Future<QuoteImportReport> importFromJsonString(String jsonContent) async {
    final decoded = jsonDecode(jsonContent);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Root JSON payload must be an object.');
    }
    return importFromMap(decoded);
  }

  /// Imports a decoded JSON payload into [db] idempotently.
  Future<QuoteImportReport> importFromMap(Map<String, dynamic> data) async {
    final licenseIdByCode = <String, int>{};
    final licenseAllowsRedist = <String, bool>{};
    final sourceIdByKey = <String, int>{};
    final categoryIdBySlug = <String, int>{};
    final authorIdByKey = <String, int>{};

    // 1. Upsert Licenses
    final rawLicenses = (data['licenses'] as List<dynamic>? ?? const []);
    for (final item in rawLicenses) {
      if (item is! Map<String, dynamic>) continue;
      final code = (item['code'] as String? ?? '').trim();
      final name = (item['name'] as String? ?? '').trim();
      if (code.isEmpty || name.isEmpty) continue;

      final allowsRedist = item['allows_redistribution'] as bool? ?? true;
      final requiresAttr = item['requires_attribution'] as bool? ?? true;
      final url = (item['url'] as String?)?.trim();

      final existing = await (db.select(
        db.licenses,
      )..where((t) => t.code.equals(code))).getSingleOrNull();

      final id = existing != null
          ? existing.id
          : await db
                .into(db.licenses)
                .insert(
                  LicensesCompanion.insert(
                    code: code,
                    name: name,
                    url: Value(url),
                    allowsRedistribution: Value(allowsRedist),
                    requiresAttribution: Value(requiresAttr),
                  ),
                );

      licenseIdByCode[code] = id;
      licenseAllowsRedist[code] = existing != null
          ? existing.allowsRedistribution
          : allowsRedist;
    }

    // 2. Upsert Sources
    final rawSources = (data['sources'] as List<dynamic>? ?? const []);
    for (final item in rawSources) {
      if (item is! Map<String, dynamic>) continue;
      final key = (item['key'] as String? ?? '').trim();
      final sourceName = (item['source_name'] as String? ?? '').trim();
      final licenseCode = (item['license_code'] as String? ?? '').trim();
      final licenseId = licenseIdByCode[licenseCode];
      if (key.isEmpty || sourceName.isEmpty || licenseId == null) continue;

      final existing = await (db.select(
        db.sources,
      )..where((t) => t.sourceName.equals(sourceName))).getSingleOrNull();

      final id = existing != null
          ? existing.id
          : await db
                .into(db.sources)
                .insert(
                  SourcesCompanion.insert(
                    sourceName: sourceName,
                    sourceNameAr: Value(
                      (item['source_name_ar'] as String?)?.trim(),
                    ),
                    sourceUrl: Value((item['source_url'] as String?)?.trim()),
                    bibliographicReference: Value(
                      (item['bibliographic_reference'] as String?)?.trim(),
                    ),
                    licenseId: licenseId,
                  ),
                );
      sourceIdByKey[key] = id;
    }

    // 3. Upsert Categories
    final rawCategories = (data['categories'] as List<dynamic>? ?? const []);
    for (final item in rawCategories) {
      if (item is! Map<String, dynamic>) continue;
      final slug = (item['slug'] as String? ?? '').trim();
      final nameAr = (item['name_ar'] as String? ?? '').trim();
      final nameEn = (item['name_en'] as String? ?? '').trim();
      final icon = (item['icon'] as String? ?? 'format_quote').trim();
      final sortOrder = item['sort_order'] as int? ?? 0;
      if (slug.isEmpty || nameAr.isEmpty || nameEn.isEmpty) continue;

      final existing = await (db.select(
        db.categories,
      )..where((t) => t.slug.equals(slug))).getSingleOrNull();

      final id = existing != null
          ? existing.id
          : await db
                .into(db.categories)
                .insert(
                  CategoriesCompanion.insert(
                    slug: slug,
                    nameAr: nameAr,
                    nameEn: nameEn,
                    icon: icon,
                    sortOrder: Value(sortOrder),
                  ),
                );
      categoryIdBySlug[slug] = id;
    }

    // 4. Upsert Authors
    final rawAuthors = (data['authors'] as List<dynamic>? ?? const []);
    for (final item in rawAuthors) {
      if (item is! Map<String, dynamic>) continue;
      final key = (item['key'] as String? ?? '').trim();
      final nameAr = (item['name_ar'] as String? ?? '').trim();
      final nameEn = (item['name_en'] as String? ?? '').trim();
      if (key.isEmpty || nameAr.isEmpty || nameEn.isEmpty) continue;

      final existing = await (db.select(
        db.authors,
      )..where((t) => t.nameEn.equals(nameEn))).getSingleOrNull();

      final id = existing != null
          ? existing.id
          : await db
                .into(db.authors)
                .insert(
                  AuthorsCompanion.insert(
                    nameAr: nameAr,
                    nameEn: nameEn,
                    nameHi: Value((item['name_hi'] as String?)?.trim()),
                    nationality: Value(
                      (item['nationality'] as String?)?.trim(),
                    ),
                    biographyAr: Value(
                      (item['biography_ar'] as String?)?.trim(),
                    ),
                    biographyEn: Value(
                      (item['biography_en'] as String?)?.trim(),
                    ),
                    sourceReference: Value(
                      (item['source_reference'] as String?)?.trim(),
                    ),
                  ),
                );
      authorIdByKey[key] = id;
    }

    // 5. Build dedup fingerprint set from existing database rows
    final existingQuotes = await db.select(db.quotes).get();
    final seenFingerprints = <String>{
      for (final q in existingQuotes)
        _fingerprint(q.originalLanguage, q.originalText),
    };

    // 6. Validate, Deduplicate & Insert Quotes
    final rawQuotes = (data['quotes'] as List<dynamic>? ?? const []);
    var acceptedCount = 0;
    var skippedDuplicateCount = 0;
    final rejectedItems = <RejectedQuoteEntry>[];

    for (var i = 0; i < rawQuotes.length; i++) {
      final item = rawQuotes[i];
      if (item is! Map<String, dynamic>) {
        rejectedItems.add(
          RejectedQuoteEntry(
            index: i,
            preview: '<non-object entry>',
            reasons: ['Quote entry must be a JSON object.'],
          ),
        );
        continue;
      }

      final reasons = <String>[];
      final originalText = (item['original_text'] as String? ?? '').trim();
      final originalLanguage = (item['original_language'] as String? ?? '')
          .trim();
      final arabicTranslation = (item['arabic_translation'] as String?)?.trim();
      final englishTranslation = (item['english_translation'] as String?)
          ?.trim();
      final translationStatus = (item['translation_status'] as String? ?? '')
          .trim();
      final translatorAttribution = (item['translator_attribution'] as String?)
          ?.trim();
      final authorKey = (item['author_key'] as String? ?? '').trim();
      final categorySlug = (item['category_slug'] as String? ?? '').trim();
      final sourceKey = (item['source_key'] as String?)?.trim();
      final attributionStatus = (item['attribution_status'] as String? ?? '')
          .trim();
      final licenseCode = (item['license_code'] as String? ?? '').trim();
      final originalWorkRights = (item['original_work_rights'] as String? ?? '')
          .trim();
      final translationRights = (item['translation_rights'] as String? ?? '')
          .trim();
      final licenseEvidence = (item['license_evidence'] as String? ?? '')
          .trim();
      final origin = (item['origin'] as String? ?? 'editorial').trim();

      if (originalText.isEmpty) {
        reasons.add('Missing or empty original_text.');
      }
      if (!_validLanguages.contains(originalLanguage)) {
        reasons.add('Invalid original_language: "$originalLanguage".');
      }
      if (!_validOrigins.contains(origin)) {
        reasons.add('Invalid origin: "$origin".');
      }
      if (!_validTranslationStatuses.contains(translationStatus)) {
        reasons.add('Invalid translation_status: "$translationStatus".');
      }
      if (!_validAttributionStatuses.contains(attributionStatus)) {
        reasons.add('Invalid attribution_status: "$attributionStatus".');
      }

      final authorId = authorIdByKey[authorKey];
      if (authorId == null) {
        reasons.add('Unknown or missing author_key: "$authorKey".');
      }

      final categoryId = categoryIdBySlug[categorySlug];
      if (categoryId == null) {
        reasons.add('Unknown or missing category_slug: "$categorySlug".');
      }

      final licenseId = licenseIdByCode[licenseCode];
      if (licenseId == null) {
        reasons.add('Unknown or missing license_code: "$licenseCode".');
      } else if (licenseAllowsRedist[licenseCode] != true) {
        reasons.add('License "$licenseCode" does not permit redistribution.');
      }

      int? sourceId;
      if (origin == 'editorial') {
        if (sourceKey == null || sourceKey.isEmpty) {
          reasons.add('Editorial quote requires a valid source_key.');
        } else {
          sourceId = sourceIdByKey[sourceKey];
          if (sourceId == null) {
            reasons.add('Unknown source_key: "$sourceKey".');
          }
        }
        if (attributionStatus == 'verified' && sourceId == null) {
          reasons.add('Verified attribution requires a linked source.');
        }
      } else if (sourceKey != null && sourceKey.isNotEmpty) {
        sourceId = sourceIdByKey[sourceKey];
      }

      // Translation consistency validation
      if (translationStatus == 'reviewed') {
        if (originalLanguage == 'ar' &&
            (englishTranslation == null || englishTranslation.isEmpty)) {
          reasons.add(
            'Arabic quote marked "reviewed" must include english_translation.',
          );
        }
        if (originalLanguage == 'en' &&
            (arabicTranslation == null || arabicTranslation.isEmpty)) {
          reasons.add(
            'English quote marked "reviewed" must include arabic_translation.',
          );
        }
      }

      if (reasons.isNotEmpty) {
        rejectedItems.add(
          RejectedQuoteEntry(
            index: i,
            preview: _preview(originalText),
            reasons: reasons,
          ),
        );
        continue;
      }

      // Deduplication check
      final fp = _fingerprint(originalLanguage, originalText);
      if (seenFingerprints.contains(fp)) {
        skippedDuplicateCount++;
        continue;
      }

      await db.insertQuoteWithSearch(
        QuotesCompanion.insert(
          originalText: originalText,
          originalLanguage: originalLanguage,
          arabicTranslation: Value(
            (arabicTranslation != null && arabicTranslation.isNotEmpty)
                ? arabicTranslation
                : null,
          ),
          englishTranslation: Value(
            (englishTranslation != null && englishTranslation.isNotEmpty)
                ? englishTranslation
                : null,
          ),
          hindiText: Value((item['hindi_text'] as String?)?.trim()),
          translationStatus: Value(translationStatus),
          translatorAttribution: Value(translatorAttribution),
          authorId: authorId!,
          categoryId: categoryId!,
          sourceId: Value(sourceId),
          attributionStatus: Value(attributionStatus),
          licenseId: licenseId!,
          originalWorkRights: Value(originalWorkRights),
          translationRights: Value(translationRights),
          licenseEvidence: Value(licenseEvidence),
          origin: Value(origin),
        ),
      );

      seenFingerprints.add(fp);
      acceptedCount++;
    }

    return QuoteImportReport(
      totalInputCount: rawQuotes.length,
      acceptedCount: acceptedCount,
      skippedDuplicateCount: skippedDuplicateCount,
      rejectedItems: rejectedItems,
    );
  }

  static String _fingerprint(String language, String originalText) {
    final normalized = language == 'ar'
        ? SearchNormalizer.normalizeArabic(originalText)
        : SearchNormalizer.normalizeEnglish(originalText);
    return '$language::$normalized';
  }

  static String _preview(String text) {
    if (text.isEmpty) return '<empty>';
    return text.length <= 48 ? text : '${text.substring(0, 48)}...';
  }
}
