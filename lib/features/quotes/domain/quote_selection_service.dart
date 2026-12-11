import 'dart:math';

import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/quotes/data/daily_quote_storage.dart';
import 'package:quotely/features/quotes/data/quotes_repository.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';

/// Core quotation selection service governing Random Quote, New Quote
/// non-repetition, and Daily Quote local-day stability.
class QuoteSelectionService {
  QuoteSelectionService({
    required QuotesRepository repository,
    required DailyQuoteStorage dailyQuoteStorage,
    Random? random,
  }) : _repository = repository,
       _dailyQuoteStorage = dailyQuoteStorage,
       _random = random ?? Random();

  final QuotesRepository _repository;
  final DailyQuoteStorage _dailyQuoteStorage;
  final Random _random;

  /// Formats a [DateTime] into the local calendar date key `YYYY-MM-DD`.
  static String formatLocalDate(DateTime dateTime) {
    final local = dateTime.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Selects a random quote eligible for [languageCode].
  ///
  /// Enforces FR-02: never repeats [excludeQuoteId] when at least one
  /// alternative eligible quotation exists. Gracefully returns the sole
  /// quotation when the eligible collection contains only one item.
  Future<QuoteWithDetails?> pickRandomQuote({
    required String languageCode,
    int? excludeQuoteId,
  }) async {
    final eligible = await _repository.getEligibleQuotesForLanguage(
      languageCode,
    );
    if (eligible.isEmpty) return null;

    if (eligible.length == 1) {
      return eligible.first;
    }

    final candidates = excludeQuoteId == null
        ? eligible
        : eligible.where((q) => q.quote.id != excludeQuoteId).toList();

    final pool = candidates.isNotEmpty ? candidates : eligible;
    return pool[_random.nextInt(pool.length)];
  }

  /// Returns the Daily Quote for the user's local calendar day.
  ///
  /// Enforces FR-03:
  /// - Persists `(localDate, quoteId)` so the Daily Quote remains stable
  ///   throughout the local calendar day, even across app restarts or when
  ///   new quotations are added to the database.
  /// - When the application language changes, displays the corresponding
  ///   language version of the same Daily Quote if available.
  /// - If the stored Daily Quote lacks a translation in the newly selected
  ///   language, returns a deterministic eligible fallback for that language
  ///   without silently showing the wrong language.
  Future<QuoteWithDetails?> getDailyQuote({
    required String languageCode,
    DateTime? now,
  }) async {
    final todayKey = formatLocalDate(now ?? DateTime.now());
    final stored = _dailyQuoteStorage.read();

    if (stored != null && stored.localDate == todayKey) {
      final storedQuote = await _repository.getQuoteById(stored.quoteId);
      if (storedQuote != null) {
        if (QuoteTextResolver.isEligibleForLanguage(
          storedQuote,
          languageCode,
        )) {
          return storedQuote;
        }
        // Stored daily quote exists for today, but lacks a translation in the
        // currently selected language -> pick a deterministic eligible quote
        // for this language without overwriting today's primary record.
        final eligible = await _repository.getEligibleQuotesForLanguage(
          languageCode,
        );
        if (eligible.isEmpty) return null;
        return eligible[_deterministicIndex(todayKey, eligible.length)];
      }
    }

    // New local day (or no stored record yet) -> select & persist.
    final eligible = await _repository.getEligibleQuotesForLanguage(
      languageCode,
    );
    if (eligible.isEmpty) return null;

    // Prefer quotes that have both languages when assigning a brand-new daily
    // quote so language switching keeps the exact same quote seamlessly.
    final bilingual = eligible
        .where(
          (q) =>
              QuoteTextResolver.isEligibleForLanguage(q, 'ar') &&
              QuoteTextResolver.isEligibleForLanguage(q, 'en'),
        )
        .toList();
    final pool = bilingual.isNotEmpty ? bilingual : eligible;

    final chosen = pool[_deterministicIndex(todayKey, pool.length)];
    await _dailyQuoteStorage.write(
      DailyQuoteRecord(localDate: todayKey, quoteId: chosen.quote.id),
    );
    return chosen;
  }

  int _deterministicIndex(String dateKey, int length) {
    var hash = 2166136261;
    for (final unit in dateKey.codeUnits) {
      hash ^= unit;
      hash = (hash * 16777619) & 0x7fffffff;
    }
    return hash % length;
  }
}
