import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/features/quotes/acquisition/online_quote_adapters.dart';
import 'package:quotely/features/quotes/acquisition/quote_source_adapter.dart';
import 'package:quotely/features/quotes/acquisition/quote_sync_service.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

class QuoteSyncUiState {
  const QuoteSyncUiState({
    this.isSyncing = false,
    this.lastResult,
    this.lastSyncAt,
  });

  final bool isSyncing;
  final QuoteSyncResult? lastResult;
  final DateTime? lastSyncAt;
}

final quoteSourceAdaptersProvider = Provider<List<QuoteSourceAdapter>>((ref) {
  return [
    DummyJsonQuoteAdapter(),
    StoicQuoteAdapter(),
    FavQsQotdAdapter(),
    HindiQuotesApiAdapter(),
    ReciteBookQuoteAdapter(),
    PoetryDbQuoteAdapter(),
  ];
});

final quoteSyncServiceProvider = Provider<QuoteSyncService>((ref) {
  return QuoteSyncService(
    db: ref.watch(appDatabaseProvider),
    adapters: ref.watch(quoteSourceAdaptersProvider),
    prefs: ref.watch(sharedPreferencesProvider),
  );
});

class QuoteSyncNotifier extends StateNotifier<QuoteSyncUiState> {
  QuoteSyncNotifier(this._service)
    : super(QuoteSyncUiState(lastSyncAt: _service.lastSyncAt));

  final QuoteSyncService _service;

  Future<QuoteSyncResult> syncNow({int limitPerAdapter = 5}) async {
    state = QuoteSyncUiState(
      isSyncing: true,
      lastResult: state.lastResult,
      lastSyncAt: state.lastSyncAt,
    );
    final result = await _service.syncAll(limitPerAdapter: limitPerAdapter);
    state = QuoteSyncUiState(
      isSyncing: false,
      lastResult: result,
      lastSyncAt: _service.lastSyncAt ?? state.lastSyncAt,
    );
    return result;
  }
}

final quoteSyncProvider =
    StateNotifierProvider<QuoteSyncNotifier, QuoteSyncUiState>((ref) {
      return QuoteSyncNotifier(ref.watch(quoteSyncServiceProvider));
    });
