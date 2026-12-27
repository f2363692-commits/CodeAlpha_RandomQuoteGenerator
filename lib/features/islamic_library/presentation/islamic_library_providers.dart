import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/core/database/islamic/islamic_database_providers.dart';
import 'package:quotely/features/islamic_library/data/islamic_library_repository.dart';
import 'package:quotely/features/islamic_library/domain/ayah_tafsir_selection_service.dart';
import 'package:quotely/features/islamic_library/domain/discovery_models.dart';
import 'package:quotely/features/islamic_library/domain/islamic_models.dart';
import 'package:quotely/features/islamic_library/domain/unified_discovery_service.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Repository provider bridging `islamic_library.db` (read-only) and `quotely.db`.
final islamicLibraryRepositoryProvider = Provider<IslamicLibraryRepository>((
  ref,
) {
  final islamicDb = ref.watch(islamicDatabaseProvider);
  final userDb = ref.watch(appDatabaseProvider);
  return IslamicLibraryRepository(islamicDb: islamicDb, userDb: userDb);
});

/// Overview counts for the Islamic Library Hub.
final islamicOverviewStatsProvider =
    FutureProvider<IslamicLibraryOverviewStats>((ref) {
      return ref.watch(islamicLibraryRepositoryProvider).getOverviewStats();
    });

/// All 114 Surahs paired with their actual verified verse & tafsir availability.
final allSurahsWithAvailabilityProvider =
    FutureProvider<List<SurahWithAvailability>>((ref) {
      return ref
          .watch(islamicLibraryRepositoryProvider)
          .getAllSurahsWithAvailability();
    });

/// Single Surah metadata by ID (`1..114`).
final surahByIdProvider = FutureProvider.family<QuranSurah?, int>((
  ref,
  surahId,
) {
  return ref.watch(islamicLibraryRepositoryProvider).getSurahById(surahId);
});

/// Verified verses currently bundled for a specific Surah.
final versesBySurahProvider = FutureProvider.family<List<QuranVerse>, int>((
  ref,
  surahId,
) {
  return ref.watch(islamicLibraryRepositoryProvider).getVersesBySurah(surahId);
});

/// Verified verses of a Surah paired inline with ONLY their own Tafsir entries.
final versesWithInlineTafsirBySurahProvider =
    FutureProvider.family<List<AyahWithTafsirPair>, int>((ref, surahId) {
      return ref
          .watch(islamicLibraryRepositoryProvider)
          .getVersesWithInlineTafsirBySurah(surahId);
    });

/// All verified Ayah + Tafsir pairs available across the bundled DB.
final allVerifiedAyahTafsirPairsProvider =
    FutureProvider<List<AyahWithTafsirPair>>((ref) {
      return ref
          .watch(islamicLibraryRepositoryProvider)
          .getAllVerifiedAyahWithTafsirPairs();
    });

/// Daily & non-repeating random Ayah + Tafsir selection service.
final ayahTafsirSelectionServiceProvider = Provider<AyahTafsirSelectionService>(
  (ref) {
    return AyahTafsirSelectionService(
      repository: ref.watch(islamicLibraryRepositoryProvider),
      prefs: ref.watch(sharedPreferencesProvider),
    );
  },
);

/// State holding both the stable Daily Ayah+Tafsir and the active discoverable
/// Ayah+Tafsir pair (plus selected Tafsir source index and optional Surah filter).
class AyahTafsirShowcaseState {
  const AyahTafsirShowcaseState({
    required this.dailyPair,
    required this.activePair,
    this.activeTafsirIndex = 0,
    this.filterSurahId,
    this.availableSurahsWithTafsir = const [],
  });

  final AyahWithTafsirPair? dailyPair;
  final AyahWithTafsirPair? activePair;
  final int activeTafsirIndex;
  final int? filterSurahId;
  final List<QuranSurah> availableSurahsWithTafsir;

  TafsirEntryWithSource? get currentTafsir {
    final pair = activePair;
    if (pair == null || pair.tafsirEntries.isEmpty) return null;
    final safeIdx = activeTafsirIndex % pair.tafsirEntries.length;
    return pair.tafsirEntries[safeIdx];
  }

  AyahTafsirShowcaseState copyWith({
    AyahWithTafsirPair? dailyPair,
    AyahWithTafsirPair? activePair,
    int? activeTafsirIndex,
    int? filterSurahId,
    bool clearFilterSurah = false,
    List<QuranSurah>? availableSurahsWithTafsir,
  }) {
    return AyahTafsirShowcaseState(
      dailyPair: dailyPair ?? this.dailyPair,
      activePair: activePair ?? this.activePair,
      activeTafsirIndex: activeTafsirIndex ?? this.activeTafsirIndex,
      filterSurahId: clearFilterSurah
          ? null
          : (filterSurahId ?? this.filterSurahId),
      availableSurahsWithTafsir:
          availableSurahsWithTafsir ?? this.availableSurahsWithTafsir,
    );
  }
}

class AyahTafsirShowcaseNotifier
    extends StateNotifier<AsyncValue<AyahTafsirShowcaseState>> {
  AyahTafsirShowcaseNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadInitial();
  }

  final Ref _ref;

  Future<void> loadInitial() async {
    try {
      final repo = _ref.read(islamicLibraryRepositoryProvider);
      final selector = _ref.read(ayahTafsirSelectionServiceProvider);
      final allPairs = await repo.getAllVerifiedAyahWithTafsirPairs();
      final daily = await selector.getDailyAyahWithTafsir();

      final surahMap = <int, QuranSurah>{};
      for (final p in allPairs) {
        surahMap[p.surah.id] = p.surah;
      }
      final surahs = surahMap.values.toList()
        ..sort((a, b) => a.surahNumber.compareTo(b.surahNumber));

      state = AsyncValue.data(
        AyahTafsirShowcaseState(
          dailyPair: daily,
          activePair: daily ?? (allPairs.isNotEmpty ? allPairs.first : null),
          activeTafsirIndex: 0,
          availableSurahsWithTafsir: surahs,
        ),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Replaces the active Ayah and its Tafsir together as one atomic unit,
  /// preventing immediate repetition whenever alternatives exist.
  Future<void> pickAnotherAyahWithTafsir() async {
    final current = state.valueOrNull;
    if (current == null) return;
    final selector = _ref.read(ayahTafsirSelectionServiceProvider);
    final next = await selector.pickAnotherAyahWithTafsir(
      excludeVerseId: current.activePair?.verse.id,
      surahId: current.filterSurahId,
    );
    if (next == null) return;

    final repo = _ref.read(islamicLibraryRepositoryProvider);
    await repo.recordReadingHistory(
      contentType: 'quran',
      contentId: next.verse.id,
      titleSnapshot: 'سورة ${next.surah.nameAr} : ${next.verse.ayahNumber}',
    );
    _ref.invalidate(islamicReadingHistoryProvider);

    state = AsyncValue.data(
      current.copyWith(activePair: next, activeTafsirIndex: 0),
    );
  }

  /// Filters discoverable Ayah+Tafsir pairs to a specific Surah (or all when null).
  Future<void> setFilterSurah(int? surahId) async {
    final current = state.valueOrNull;
    if (current == null) return;
    final selector = _ref.read(ayahTafsirSelectionServiceProvider);
    final next = await selector.pickAnotherAyahWithTafsir(surahId: surahId);
    state = AsyncValue.data(
      current.copyWith(
        activePair: next ?? current.activePair,
        activeTafsirIndex: 0,
        filterSurahId: surahId,
        clearFilterSurah: surahId == null,
      ),
    );
  }

  /// Cycles to another verified Tafsir source for the SAME Ayah when >1 exists.
  void cycleTafsirSource() {
    final current = state.valueOrNull;
    final pair = current?.activePair;
    if (current == null || pair == null || pair.tafsirEntries.length <= 1) {
      return;
    }
    state = AsyncValue.data(
      current.copyWith(
        activeTafsirIndex:
            (current.activeTafsirIndex + 1) % pair.tafsirEntries.length,
      ),
    );
  }

  Future<bool> toggleActiveFavorite() async {
    final current = state.valueOrNull;
    final pair = current?.activePair;
    if (current == null || pair == null) return false;
    final repo = _ref.read(islamicLibraryRepositoryProvider);
    final added = await repo.toggleFavorite(
      contentType: 'quran',
      contentId: pair.verse.id,
    );
    _ref.invalidate(favoriteQuranIdsProvider);
    _ref.invalidate(favoriteQuranVersesProvider);
    state = AsyncValue.data(
      current.copyWith(activePair: pair.copyWith(isFavorite: added)),
    );
    return added;
  }
}

final ayahTafsirShowcaseProvider =
    StateNotifierProvider<
      AyahTafsirShowcaseNotifier,
      AsyncValue<AyahTafsirShowcaseState>
    >(AyahTafsirShowcaseNotifier.new);

/// Set of ayah numbers in a Surah that have at least one linked Tafsir entry.
final ayahNumbersWithTafsirProvider = FutureProvider.family<Set<int>, int>((
  ref,
  surahId,
) {
  return ref
      .watch(islamicLibraryRepositoryProvider)
      .getAyahNumbersWithTafsir(surahId);
});

/// Available Tafsir sources registered in `islamic_library.db`.
final allTafsirSourcesProvider = FutureProvider<List<TafsirSource>>((ref) {
  return ref.watch(islamicLibraryRepositoryProvider).getAllTafsirSources();
});

/// Currently selected preferred Tafsir source ID (`null` means show all/default).
final selectedTafsirSourceIdProvider = StateProvider<int?>((ref) => null);

/// Reader font size for comfortable long-form Uthmani Quran reading.
final quranFontSizeProvider = StateProvider<double>((ref) => 24.0);

/// Composite key for querying a specific `(surahId, ayahNumber)`.
typedef AyahKey = ({int surahId, int ayahNumber});

/// Complete Ayah detail bundle (Surah + Verse + Tafsir + Favorite + Neighbors).
final ayahDetailProvider = FutureProvider.family<AyahDetailBundle?, AyahKey>((
  ref,
  key,
) {
  return ref
      .watch(islamicLibraryRepositoryProvider)
      .getAyahDetail(surahId: key.surahId, ayahNumber: key.ayahNumber);
});

/// Favorite Quran verse IDs stored in `quotely.db`.
final favoriteQuranIdsProvider = FutureProvider<Set<int>>((ref) {
  return ref.watch(islamicLibraryRepositoryProvider).getFavoriteIds('quran');
});

/// Favorite Tafsir entry IDs stored in `quotely.db`.
final favoriteTafsirIdsProvider = FutureProvider<Set<int>>((ref) {
  return ref.watch(islamicLibraryRepositoryProvider).getFavoriteIds('tafsir');
});

/// Favorited Quran verses resolved with Surah metadata for the Hub.
final favoriteQuranVersesProvider =
    FutureProvider<List<QuranVerseSearchResult>>((ref) {
      return ref
          .watch(islamicLibraryRepositoryProvider)
          .getFavoriteQuranVerses();
    });

/// Recent Islamic Library reading history from `quotely.db`.
final islamicReadingHistoryProvider =
    FutureProvider<List<ContentReadingHistoryData>>((ref) {
      return ref
          .watch(islamicLibraryRepositoryProvider)
          .getRecentReadingHistory(limit: 6);
    });

/// Quranic FTS5 search results for a query string.
final quranVerseSearchProvider =
    FutureProvider.family<List<QuranVerseSearchResult>, String>((ref, query) {
      return ref
          .watch(islamicLibraryRepositoryProvider)
          .searchQuranVerses(query);
    });

/// All 12 canonical editorial topics for thematic filtering.
final allIslamicTopicsProvider = FutureProvider<List<IslamicTopic>>((ref) {
  return ref.watch(islamicLibraryRepositoryProvider).getAllTopics();
});

/// Full linked reflection bundle for a specific Quranic verse ID.
final linkedReflectionForVerseProvider =
    FutureProvider.family<LinkedReflectionBundle?, int>((ref, verseId) {
      return ref
          .watch(islamicLibraryRepositoryProvider)
          .getLinkedReflectionForVerse(verseId);
    });

/// Cross-section random discovery service across all 7 verified content sections.
final unifiedDiscoveryServiceProvider = Provider<UnifiedDiscoveryService>((
  ref,
) {
  return UnifiedDiscoveryService(
    islamicRepo: ref.watch(islamicLibraryRepositoryProvider),
    userDb: ref.watch(appDatabaseProvider),
  );
});

/// State for the Dynamic Unified Discovery Card shared across Home & Islamic Hub.
class UnifiedDiscoveryState {
  const UnifiedDiscoveryState({
    required this.currentItem,
    required this.availableSections,
    this.pinnedSection,
    this.reflectionMode = ReflectionDisplayMode.ayahTafsirAndQuote,
    this.activeTafsirIndex = 0,
    this.activeQuoteIndex = 0,
    this.selectedTopicId,
  });

  final UnifiedDiscoveryItem? currentItem;
  final List<DiscoverySection> availableSections;
  final DiscoverySection? pinnedSection;
  final ReflectionDisplayMode reflectionMode;
  final int activeTafsirIndex;
  final int activeQuoteIndex;
  final int? selectedTopicId;

  UnifiedDiscoveryState copyWith({
    UnifiedDiscoveryItem? currentItem,
    List<DiscoverySection>? availableSections,
    DiscoverySection? pinnedSection,
    bool clearPinnedSection = false,
    ReflectionDisplayMode? reflectionMode,
    int? activeTafsirIndex,
    int? activeQuoteIndex,
    int? selectedTopicId,
    bool clearTopicId = false,
  }) {
    return UnifiedDiscoveryState(
      currentItem: currentItem ?? this.currentItem,
      availableSections: availableSections ?? this.availableSections,
      pinnedSection: clearPinnedSection
          ? null
          : (pinnedSection ?? this.pinnedSection),
      reflectionMode: reflectionMode ?? this.reflectionMode,
      activeTafsirIndex: activeTafsirIndex ?? this.activeTafsirIndex,
      activeQuoteIndex: activeQuoteIndex ?? this.activeQuoteIndex,
      selectedTopicId: clearTopicId
          ? null
          : (selectedTopicId ?? this.selectedTopicId),
    );
  }
}

class UnifiedDiscoveryNotifier
    extends StateNotifier<AsyncValue<UnifiedDiscoveryState>> {
  UnifiedDiscoveryNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadInitial();
  }

  final Ref _ref;

  String get _lang => _ref.read(appSettingsProvider).languageCode;

  Future<void> loadInitial() async {
    try {
      final service = _ref.read(unifiedDiscoveryServiceProvider);
      final available = await service.getAvailableSections(languageCode: _lang);
      final item = await service.pickNextItem(languageCode: _lang);
      state = AsyncValue.data(
        UnifiedDiscoveryState(currentItem: item, availableSections: available),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// «محتوى آخر» — picks a new item fairly across all 7 verified sections
  /// (or within the manually pinned section), avoiding immediate repetition.
  Future<void> pickAnotherContent() async {
    final current = state.valueOrNull;
    if (current == null) return;
    final service = _ref.read(unifiedDiscoveryServiceProvider);
    final next = await service.pickNextItem(
      languageCode: _lang,
      pinnedSection: current.pinnedSection,
      previousSection: current.currentItem?.section,
      previousItemKey: current.currentItem?.uniqueKey,
      topicId: current.selectedTopicId,
    );
    if (next == null) return;
    state = AsyncValue.data(
      current.copyWith(
        currentItem: next,
        activeTafsirIndex: 0,
        activeQuoteIndex: 0,
      ),
    );
  }

  /// Manual section filter (`null` = All / Random across all 7 sections).
  Future<void> selectSection(DiscoverySection? section) async {
    final current = state.valueOrNull;
    if (current == null) return;
    final service = _ref.read(unifiedDiscoveryServiceProvider);
    final next = await service.pickNextItem(
      languageCode: _lang,
      pinnedSection: section,
      previousItemKey: current.currentItem?.uniqueKey,
      topicId: current.selectedTopicId,
    );
    state = AsyncValue.data(
      current.copyWith(
        currentItem: next ?? current.currentItem,
        pinnedSection: section,
        clearPinnedSection: section == null,
        activeTafsirIndex: 0,
        activeQuoteIndex: 0,
      ),
    );
  }

  /// «آية أخرى» — atomically replaces Ayah + Tafsir + Related Quote together.
  Future<void> pickAnotherAyah() async {
    final current = state.valueOrNull;
    if (current == null) return;
    final service = _ref.read(unifiedDiscoveryServiceProvider);
    final currentVerseId = current.currentItem?.reflection?.pair.verse.id;
    final requireQuote =
        current.currentItem?.section ==
            DiscoverySection.quranTafsirRelatedQuote ||
        current.currentItem?.section == DiscoverySection.thematicBundle ||
        current.reflectionMode == ReflectionDisplayMode.ayahAndQuote ||
        current.reflectionMode == ReflectionDisplayMode.quoteAndAyah;

    final bundle = await service.pickAnotherReflection(
      excludeVerseId: currentVerseId,
      topicId: current.selectedTopicId,
      requireRelatedQuote: requireQuote,
    );
    if (bundle == null) return;

    final targetSection = current.currentItem?.reflection != null
        ? current.currentItem!.section
        : (bundle.hasRelatedQuotes
              ? DiscoverySection.quranTafsirRelatedQuote
              : DiscoverySection.quranWithTafsir);

    state = AsyncValue.data(
      current.copyWith(
        currentItem: UnifiedDiscoveryItem(
          section: targetSection,
          uniqueKey: 'quran_linked:${bundle.pair.verse.id}',
          reflection: bundle,
        ),
        activeTafsirIndex: 0,
        activeQuoteIndex: 0,
      ),
    );
  }

  /// «اقتباس آخر» — changes ONLY the related quote while keeping Ayah & Tafsir intact.
  void cycleRelatedQuote() {
    final current = state.valueOrNull;
    final quotes = current?.currentItem?.reflection?.relatedQuotes;
    if (current == null || quotes == null || quotes.length <= 1) return;
    state = AsyncValue.data(
      current.copyWith(
        activeQuoteIndex: (current.activeQuoteIndex + 1) % quotes.length,
      ),
    );
  }

  /// «تفسير آخر» — changes ONLY the Tafsir source while keeping Ayah & Quote intact.
  void cycleTafsirSource() {
    final current = state.valueOrNull;
    final tafsirs = current?.currentItem?.reflection?.pair.tafsirEntries;
    if (current == null || tafsirs == null || tafsirs.length <= 1) return;
    state = AsyncValue.data(
      current.copyWith(
        activeTafsirIndex: (current.activeTafsirIndex + 1) % tafsirs.length,
      ),
    );
  }

  /// Switches among the 5 reflection display modes.
  Future<void> setReflectionMode(ReflectionDisplayMode mode) async {
    final current = state.valueOrNull;
    if (current == null) return;
    if (mode == ReflectionDisplayMode.randomDiscover) {
      state = AsyncValue.data(current.copyWith(reflectionMode: mode));
      await pickAnotherContent();
      return;
    }
    state = AsyncValue.data(current.copyWith(reflectionMode: mode));
  }

  /// Toggles favorite in `quotely.db` for the active discovery item or granular scope.
  Future<bool> toggleCurrentFavorite({SaveShareScope? scope}) async {
    final current = state.valueOrNull;
    final item = current?.currentItem;
    if (current == null || item == null) return false;

    final islamicRepo = _ref.read(islamicLibraryRepositoryProvider);
    final userDb = _ref.read(appDatabaseProvider);

    if (item.reflection != null) {
      final bundle = item.reflection!;
      final effectiveScope = scope ?? SaveShareScope.ayahOnly;
      bool added = false;

      if (effectiveScope == SaveShareScope.ayahOnly ||
          effectiveScope == SaveShareScope.ayahAndTafsir ||
          effectiveScope == SaveShareScope.ayahAndQuote ||
          effectiveScope == SaveShareScope.allTogether) {
        added = await islamicRepo.toggleFavorite(
          contentType: 'quran',
          contentId: bundle.pair.verse.id,
        );
      }
      if ((effectiveScope == SaveShareScope.ayahAndTafsir ||
              effectiveScope == SaveShareScope.allTogether) &&
          bundle.pair.tafsirEntries.isNotEmpty) {
        final tafsir =
            bundle.pair.tafsirEntries[current.activeTafsirIndex %
                bundle.pair.tafsirEntries.length];
        await islamicRepo.toggleFavorite(
          contentType: 'tafsir',
          contentId: tafsir.entry.id,
        );
        _ref.invalidate(favoriteTafsirIdsProvider);
      }
      if ((effectiveScope == SaveShareScope.ayahAndQuote ||
              effectiveScope == SaveShareScope.allTogether) &&
          bundle.relatedQuotes.isNotEmpty) {
        final rq =
            bundle.relatedQuotes[current.activeQuoteIndex %
                bundle.relatedQuotes.length];
        if (rq.targetType == 'wisdom') {
          await islamicRepo.toggleFavorite(
            contentType: 'wisdom',
            contentId: rq.targetId,
          );
        }
      }

      _ref.invalidate(favoriteQuranIdsProvider);
      _ref.invalidate(favoriteQuranVersesProvider);
      state = AsyncValue.data(
        current.copyWith(
          currentItem: UnifiedDiscoveryItem(
            section: item.section,
            uniqueKey: item.uniqueKey,
            reflection: bundle.copyWith(
              pair: bundle.pair.copyWith(isFavorite: added),
            ),
          ),
        ),
      );
      return added;
    }

    if (item.hadith != null) {
      final added = await islamicRepo.toggleFavorite(
        contentType: 'hadith',
        contentId: item.hadith!.hadith.id,
      );
      state = AsyncValue.data(
        current.copyWith(
          currentItem: UnifiedDiscoveryItem(
            section: item.section,
            uniqueKey: item.uniqueKey,
            hadith: item.hadith!.copyWith(isFavorite: added),
          ),
        ),
      );
      return added;
    }

    if (item.wisdom != null) {
      final added = await islamicRepo.toggleFavorite(
        contentType: 'wisdom',
        contentId: item.wisdom!.saying.id,
      );
      state = AsyncValue.data(
        current.copyWith(
          currentItem: UnifiedDiscoveryItem(
            section: item.section,
            uniqueKey: item.uniqueKey,
            wisdom: item.wisdom!.copyWith(isFavorite: added),
          ),
        ),
      );
      return added;
    }

    if (item.dhikr != null) {
      final added = await islamicRepo.toggleFavorite(
        contentType: 'dhikr',
        contentId: item.dhikr!.dhikr.id,
      );
      state = AsyncValue.data(
        current.copyWith(
          currentItem: UnifiedDiscoveryItem(
            section: item.section,
            uniqueKey: item.uniqueKey,
            dhikr: item.dhikr!.copyWith(isFavorite: added),
          ),
        ),
      );
      return added;
    }

    if (item.generalQuote != null) {
      final q = item.generalQuote!;
      final added = await userDb.toggleFavorite(q.quote.id);
      state = AsyncValue.data(
        current.copyWith(
          currentItem: UnifiedDiscoveryItem(
            section: item.section,
            uniqueKey: item.uniqueKey,
            generalQuote: QuoteWithDetails(
              quote: q.quote,
              author: q.author,
              category: q.category,
              license: q.license,
              source: q.source,
              isFavorite: added,
            ),
          ),
        ),
      );
      return added;
    }

    return false;
  }
}

final unifiedDiscoveryProvider =
    StateNotifierProvider<
      UnifiedDiscoveryNotifier,
      AsyncValue<UnifiedDiscoveryState>
    >(UnifiedDiscoveryNotifier.new);

/// Revision counter bumped when a Hadith favorite changes so list & detail
/// views synchronize immediately with `quotely.db`.
final hadithRevisionProvider = StateProvider<int>((ref) => 0);

class HadithFilterState {
  const HadithFilterState({
    this.query = '',
    this.bookId,
    this.gradeFilter,
    this.favoritesOnly = false,
  });

  final String query;
  final int? bookId;
  final String? gradeFilter; // null | 'sahih' | 'hasan'
  final bool favoritesOnly;

  bool get hasActiveFilters =>
      query.trim().isNotEmpty ||
      bookId != null ||
      gradeFilter != null ||
      favoritesOnly;

  HadithFilterState copyWith({
    String? query,
    int? bookId,
    bool clearBook = false,
    String? gradeFilter,
    bool clearGrade = false,
    bool? favoritesOnly,
  }) {
    return HadithFilterState(
      query: query ?? this.query,
      bookId: clearBook ? null : (bookId ?? this.bookId),
      gradeFilter: clearGrade ? null : (gradeFilter ?? this.gradeFilter),
      favoritesOnly: favoritesOnly ?? this.favoritesOnly,
    );
  }
}

final hadithFilterProvider = StateProvider<HadithFilterState>(
  (ref) => const HadithFilterState(),
);

final hadithBooksProvider = FutureProvider<List<HadithBook>>((ref) {
  return ref.watch(islamicLibraryRepositoryProvider).getHadithBooks();
});

final filteredHadithsProvider = FutureProvider<List<HadithDiscoveryData>>((
  ref,
) {
  ref.watch(hadithRevisionProvider);
  final filter = ref.watch(hadithFilterProvider);
  return ref
      .watch(islamicLibraryRepositoryProvider)
      .searchHadiths(
        query: filter.query,
        bookId: filter.bookId,
        gradeFilter: filter.gradeFilter,
        favoritesOnly: filter.favoritesOnly,
      );
});

final hadithDetailProvider = FutureProvider.family<HadithDiscoveryData?, int>((
  ref,
  hadithId,
) {
  ref.watch(hadithRevisionProvider);
  return ref.watch(islamicLibraryRepositoryProvider).getHadithById(hadithId);
});
