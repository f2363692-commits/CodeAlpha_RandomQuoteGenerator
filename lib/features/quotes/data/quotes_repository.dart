import 'package:quotely/core/database/app_database.dart';

/// Repository contract for quotation persistence and queries.
abstract class QuotesRepository {
  Future<List<QuoteWithDetails>> getEligibleQuotesForLanguage(
    String languageCode,
  );
  Future<QuoteWithDetails?> getQuoteById(int quoteId);
  Future<void> recordQuoteHistory(int quoteId);
  Future<int> countAllQuotes();
}

/// Offline-first Drift implementation of [QuotesRepository].
class DriftQuotesRepository implements QuotesRepository {
  DriftQuotesRepository(this._db);

  final AppDatabase _db;

  @override
  Future<List<QuoteWithDetails>> getEligibleQuotesForLanguage(
    String languageCode,
  ) {
    return _db.getEligibleQuotesForLanguage(languageCode);
  }

  @override
  Future<QuoteWithDetails?> getQuoteById(int quoteId) {
    return _db.getQuoteDetailsById(quoteId);
  }

  @override
  Future<void> recordQuoteHistory(int quoteId) {
    return _db.recordQuoteHistory(quoteId);
  }

  @override
  Future<int> countAllQuotes() {
    return _db.countQuotes();
  }
}
