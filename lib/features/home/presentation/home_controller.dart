import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/quotes/data/quotes_repository.dart';
import 'package:quotely/features/quotes/domain/quote_selection_service.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/quotes_providers.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Immutable state for the Phase 2 Home Screen.
class HomeState {
  const HomeState({
    this.dailyQuote,
    this.currentQuote,
    this.eligibleCount = 0,
    this.isTransitioning = false,
  });

  final QuoteWithDetails? dailyQuote;
  final QuoteWithDetails? currentQuote;
  final int eligibleCount;
  final bool isTransitioning;

  bool get isEmpty => dailyQuote == null && currentQuote == null;

  HomeState copyWith({
    QuoteWithDetails? dailyQuote,
    QuoteWithDetails? currentQuote,
    int? eligibleCount,
    bool? isTransitioning,
  }) {
    return HomeState(
      dailyQuote: dailyQuote ?? this.dailyQuote,
      currentQuote: currentQuote ?? this.currentQuote,
      eligibleCount: eligibleCount ?? this.eligibleCount,
      isTransitioning: isTransitioning ?? this.isTransitioning,
    );
  }
}

class HomeController extends StateNotifier<AsyncValue<HomeState>> {
  HomeController({
    required QuoteSelectionService selectionService,
    required QuotesRepository repository,
    required String initialLanguageCode,
  }) : _selectionService = selectionService,
       _repository = repository,
       _languageCode = initialLanguageCode,
       super(const AsyncValue.loading()) {
    loadInitial();
  }

  final QuoteSelectionService _selectionService;
  final QuotesRepository _repository;
  String _languageCode;
  String? _lastDailyLocalDate;

  Future<void> loadInitial({DateTime? now}) async {
    state = const AsyncValue.loading();
    try {
      final effectiveNow = now ?? DateTime.now();
      final eligible = await _repository.getEligibleQuotesForLanguage(
        _languageCode,
      );
      final daily = await _selectionService.getDailyQuote(
        languageCode: _languageCode,
        now: effectiveNow,
      );
      final random = await _selectionService.pickRandomQuote(
        languageCode: _languageCode,
        excludeQuoteId: daily?.quote.id,
      );

      if (random != null) {
        await _repository.recordQuoteHistory(random.quote.id);
      }

      if (!mounted) return;
      _lastDailyLocalDate = QuoteSelectionService.formatLocalDate(effectiveNow);
      state = AsyncValue.data(
        HomeState(
          dailyQuote: daily,
          currentQuote: random ?? daily,
          eligibleCount: eligible.length,
        ),
      );
    } catch (error, stackTrace) {
      if (!mounted) return;
      state = AsyncValue.error(error, stackTrace);
    }
  }

  /// Checks whether the user's local calendar day changed (e.g., midnight
  /// rollover or timezone shift) on `AppLifecycleState.resumed`.
  ///
  /// - If the local calendar day is unchanged, preserves the existing Daily
  ///   Quote untouched (even if new quotes were inserted into SQLite).
  /// - If the local calendar day changed, refreshes Daily Quote for the new day.
  Future<void> refreshDailyQuoteIfNeeded({DateTime? now}) async {
    final current = state.valueOrNull;
    if (current == null) return;

    final effectiveNow = now ?? DateTime.now();
    final todayKey = QuoteSelectionService.formatLocalDate(effectiveNow);
    if (_lastDailyLocalDate == todayKey && current.dailyQuote != null) {
      return;
    }

    try {
      final daily = await _selectionService.getDailyQuote(
        languageCode: _languageCode,
        now: effectiveNow,
      );
      if (!mounted) return;
      _lastDailyLocalDate = todayKey;
      state = AsyncValue.data(current.copyWith(dailyQuote: daily));
    } catch (_) {
      // Preserve current UI state silently on transient resume read issues.
    }
  }

  /// Refreshes favorite flags and eligible count when library mutations occur
  /// without replacing the active Daily Quote or Featured Quote.
  Future<void> syncLibraryMetadata() async {
    final current = state.valueOrNull;
    if (current == null) return;
    try {
      final eligible = await _repository.getEligibleQuotesForLanguage(
        _languageCode,
      );
      final refreshedDaily = current.dailyQuote != null
          ? await _repository.getQuoteById(current.dailyQuote!.quote.id)
          : null;
      final refreshedCurrent = current.currentQuote != null
          ? await _repository.getQuoteById(current.currentQuote!.quote.id)
          : null;
      if (!mounted) return;
      state = AsyncValue.data(
        current.copyWith(
          dailyQuote: refreshedDaily ?? current.dailyQuote,
          currentQuote: refreshedCurrent ?? current.currentQuote,
          eligibleCount: eligible.length,
        ),
      );
    } catch (_) {
      // Ignore transient refresh failures.
    }
  }

  /// Loads a new random quote, preventing immediate repetition whenever
  /// alternatives exist.
  Future<void> loadNewQuote() async {
    final current = state.valueOrNull;
    if (current == null) {
      await loadInitial();
      return;
    }

    state = AsyncValue.data(current.copyWith(isTransitioning: true));
    try {
      final next = await _selectionService.pickRandomQuote(
        languageCode: _languageCode,
        excludeQuoteId: current.currentQuote?.quote.id,
      );
      if (next != null) {
        await _repository.recordQuoteHistory(next.quote.id);
      }
      if (!mounted) return;
      state = AsyncValue.data(
        current.copyWith(
          currentQuote: next ?? current.currentQuote,
          isTransitioning: false,
        ),
      );
    } catch (error, stackTrace) {
      if (!mounted) return;
      state = AsyncValue.error(error, stackTrace);
    }
  }

  /// Updates the displayed quotations when the app language changes.
  ///
  /// Keeps the same Daily Quote and Current Quote if eligible in the new
  /// language; otherwise selects an eligible replacement without silently
  /// displaying a quote in the wrong language.
  Future<void> onLanguageChanged(String newLanguageCode) async {
    if (_languageCode == newLanguageCode) return;
    _languageCode = newLanguageCode;

    final current = state.valueOrNull;
    if (current == null) {
      await loadInitial();
      return;
    }

    try {
      final eligible = await _repository.getEligibleQuotesForLanguage(
        _languageCode,
      );
      final daily = await _selectionService.getDailyQuote(
        languageCode: _languageCode,
      );

      QuoteWithDetails? updatedCurrent = current.currentQuote;
      if (updatedCurrent == null ||
          !QuoteTextResolver.isEligibleForLanguage(
            updatedCurrent,
            _languageCode,
          )) {
        updatedCurrent = await _selectionService.pickRandomQuote(
          languageCode: _languageCode,
          excludeQuoteId: daily?.quote.id,
        );
      }

      if (!mounted) return;
      state = AsyncValue.data(
        HomeState(
          dailyQuote: daily,
          currentQuote: updatedCurrent ?? daily,
          eligibleCount: eligible.length,
        ),
      );
    } catch (error, stackTrace) {
      if (!mounted) return;
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

final homeControllerProvider =
    StateNotifierProvider<HomeController, AsyncValue<HomeState>>((ref) {
      final initialLang = ref.read(appSettingsProvider).languageCode;
      final controller = HomeController(
        selectionService: ref.watch(quoteSelectionServiceProvider),
        repository: ref.watch(quotesRepositoryProvider),
        initialLanguageCode: initialLang,
      );

      ref.listen<String>(appSettingsProvider.select((s) => s.languageCode), (
        previous,
        next,
      ) {
        if (previous != next) {
          controller.onLanguageChanged(next);
        }
      });

      ref.listen<int>(libraryRevisionProvider, (previous, next) {
        if (previous != next) {
          controller.syncLibraryMetadata();
        }
      });

      return controller;
    });
