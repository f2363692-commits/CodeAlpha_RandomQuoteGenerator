import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/features/quotes/data/daily_quote_storage.dart';
import 'package:quotely/features/quotes/data/quotes_repository.dart';
import 'package:quotely/features/quotes/domain/quote_selection_service.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

final quotesRepositoryProvider = Provider<QuotesRepository>((ref) {
  return DriftQuotesRepository(ref.watch(appDatabaseProvider));
});

final dailyQuoteStorageProvider = Provider<DailyQuoteStorage>((ref) {
  return SharedPreferencesDailyQuoteStorage(
    ref.watch(sharedPreferencesProvider),
  );
});

final quoteSelectionServiceProvider = Provider<QuoteSelectionService>((ref) {
  return QuoteSelectionService(
    repository: ref.watch(quotesRepositoryProvider),
    dailyQuoteStorage: ref.watch(dailyQuoteStorageProvider),
  );
});
