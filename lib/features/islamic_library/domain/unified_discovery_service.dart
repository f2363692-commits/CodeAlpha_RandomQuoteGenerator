import 'dart:math';

import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/islamic_library/data/islamic_library_repository.dart';
import 'package:quotely/features/islamic_library/domain/discovery_models.dart';

/// Cross-section random discovery engine spanning all 7 verified content
/// sections across `islamic_library.db` and `quotely.db` (118 verified quotes,
/// strictly excluding quarantined entries).
///
/// Guarantees:
/// - Never picks an empty section or unverified item.
/// - Fairly distributes across all non-empty sections.
/// - Avoids consecutive same-section repetition (in random mode) and
///   consecutive same-item repetition whenever alternatives exist.
class UnifiedDiscoveryService {
  UnifiedDiscoveryService({
    required IslamicLibraryRepository islamicRepo,
    required AppDatabase userDb,
    Random? random,
  }) : _islamicRepo = islamicRepo,
       _userDb = userDb,
       _random = random ?? Random();

  final IslamicLibraryRepository _islamicRepo;
  final AppDatabase _userDb;
  final Random _random;

  Future<List<QuoteWithDetails>> _getVerifiedGeneralQuotes(
    String languageCode,
  ) async {
    final eligible = await _userDb.getEligibleQuotesForLanguage(languageCode);
    final hindiEligible = await _userDb.getEligibleQuotesForLanguage('hi');
    final combined = <int, QuoteWithDetails>{};
    for (final q in [...eligible, ...hindiEligible]) {
      if (q.quote.origin == 'editorial') {
        combined[q.quote.id] = q;
      }
    }
    return combined.values.toList();
  }

  /// Loads the verified item pool for a specific [DiscoverySection].
  Future<List<UnifiedDiscoveryItem>> getPoolForSection(
    DiscoverySection section, {
    required String languageCode,
    int? topicId,
  }) async {
    switch (section) {
      case DiscoverySection.quranWithTafsir:
        final bundles = await _islamicRepo.getLinkedReflectionBundles(
          topicId: topicId,
        );
        return bundles
            .map(
              (b) => UnifiedDiscoveryItem(
                section: DiscoverySection.quranWithTafsir,
                uniqueKey: 'quran_tafsir:${b.pair.verse.id}',
                reflection: b,
              ),
            )
            .toList();

      case DiscoverySection.quranTafsirRelatedQuote:
        final bundles = await _islamicRepo.getLinkedReflectionBundles(
          topicId: topicId,
          requireRelatedQuote: true,
        );
        return bundles
            .map(
              (b) => UnifiedDiscoveryItem(
                section: DiscoverySection.quranTafsirRelatedQuote,
                uniqueKey: 'quran_linked:${b.pair.verse.id}',
                reflection: b,
              ),
            )
            .toList();

      case DiscoverySection.thematicBundle:
        final bundles = await _islamicRepo.getLinkedReflectionBundles(
          topicId: topicId,
          requireRelatedQuote: true,
        );
        return bundles
            .map(
              (b) => UnifiedDiscoveryItem(
                section: DiscoverySection.thematicBundle,
                uniqueKey: 'thematic:${b.pair.verse.id}',
                reflection: b,
              ),
            )
            .toList();

      case DiscoverySection.hadith:
        final hadiths = await _islamicRepo.getAllVerifiedHadiths();
        return hadiths
            .map(
              (h) => UnifiedDiscoveryItem(
                section: DiscoverySection.hadith,
                uniqueKey: 'hadith:${h.hadith.id}',
                hadith: h,
              ),
            )
            .toList();

      case DiscoverySection.islamicWisdom:
        final sayings = await _islamicRepo.getAllVerifiedWisdomSayings();
        return sayings
            .map(
              (w) => UnifiedDiscoveryItem(
                section: DiscoverySection.islamicWisdom,
                uniqueKey: 'wisdom:${w.saying.id}',
                wisdom: w,
              ),
            )
            .toList();

      case DiscoverySection.adhkar:
        final adhkar = await _islamicRepo.getAllVerifiedAdhkar();
        return adhkar
            .map(
              (d) => UnifiedDiscoveryItem(
                section: DiscoverySection.adhkar,
                uniqueKey: 'dhikr:${d.dhikr.id}',
                dhikr: d,
              ),
            )
            .toList();

      case DiscoverySection.generalQuote:
        final quotes = await _getVerifiedGeneralQuotes(languageCode);
        return quotes
            .map(
              (q) => UnifiedDiscoveryItem(
                section: DiscoverySection.generalQuote,
                uniqueKey: 'quote:${q.quote.id}',
                generalQuote: q,
              ),
            )
            .toList();
    }
  }

  /// Returns only the sections that currently contain verified, non-empty data.
  Future<List<DiscoverySection>> getAvailableSections({
    required String languageCode,
  }) async {
    final available = <DiscoverySection>[];
    for (final section in DiscoverySection.values) {
      final pool = await getPoolForSection(section, languageCode: languageCode);
      if (pool.isNotEmpty) {
        available.add(section);
      }
    }
    return available;
  }

  /// Picks the next verified discovery item fairly across all non-empty
  /// sections (or from [pinnedSection] if manually selected), avoiding
  /// consecutive repetition of both section and item whenever possible.
  Future<UnifiedDiscoveryItem?> pickNextItem({
    required String languageCode,
    DiscoverySection? pinnedSection,
    DiscoverySection? previousSection,
    String? previousItemKey,
    int? topicId,
  }) async {
    if (pinnedSection != null) {
      final pool = await getPoolForSection(
        pinnedSection,
        languageCode: languageCode,
        topicId: topicId,
      );
      if (pool.isEmpty) return null;
      return _pickExcluding(pool, previousItemKey);
    }

    final availableSections = await getAvailableSections(
      languageCode: languageCode,
    );
    if (availableSections.isEmpty) return null;

    // Fair rotation: avoid picking the exact same section twice in a row.
    final sectionCandidates =
        previousSection != null && availableSections.length > 1
        ? availableSections.where((s) => s != previousSection).toList()
        : availableSections;
    final chosenSection =
        sectionCandidates[_random.nextInt(sectionCandidates.length)];

    final pool = await getPoolForSection(
      chosenSection,
      languageCode: languageCode,
      topicId: topicId,
    );
    if (pool.isEmpty) return null;
    return _pickExcluding(pool, previousItemKey);
  }

  /// Picks another verified Quran reflection bundle (changing Ayah, Tafsir,
  /// and related quote together as one atomic unit).
  Future<LinkedReflectionBundle?> pickAnotherReflection({
    int? excludeVerseId,
    int? topicId,
    bool requireRelatedQuote = false,
  }) async {
    final bundles = await _islamicRepo.getLinkedReflectionBundles(
      topicId: topicId,
      requireRelatedQuote: requireRelatedQuote,
    );
    if (bundles.isEmpty) return null;
    if (bundles.length == 1) return bundles.first;

    final filtered = excludeVerseId == null
        ? bundles
        : bundles.where((b) => b.pair.verse.id != excludeVerseId).toList();
    final pool = filtered.isEmpty ? bundles : filtered;
    return pool[_random.nextInt(pool.length)];
  }

  UnifiedDiscoveryItem _pickExcluding(
    List<UnifiedDiscoveryItem> pool,
    String? excludeKey,
  ) {
    if (pool.length == 1 || excludeKey == null) {
      return pool[_random.nextInt(pool.length)];
    }
    final filtered = pool.where((i) => i.uniqueKey != excludeKey).toList();
    final effective = filtered.isEmpty ? pool : filtered;
    return effective[_random.nextInt(effective.length)];
  }
}
