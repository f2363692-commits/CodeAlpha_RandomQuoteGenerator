import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';

/// Incremented whenever favorites, history, or user quotes mutate so all
/// reactive library views refresh seamlessly.
final libraryRevisionProvider = StateProvider<int>((ref) => 0);

/// Centralized mutations for Favorites, History, and User Quotes.
class LibraryActions {
  LibraryActions(this._ref, this._db);

  final Ref _ref;
  final AppDatabase _db;

  void _bump() {
    _ref.read(libraryRevisionProvider.notifier).state++;
  }

  Future<bool> toggleFavorite(int quoteId) async {
    final isNowFavorite = await _db.toggleFavorite(quoteId);
    _bump();
    return isNowFavorite;
  }

  Future<void> recordHistory(int quoteId) async {
    await _db.recordQuoteHistory(quoteId);
    _bump();
  }

  Future<int> clearHistory() async {
    final removed = await _db.clearQuoteHistory();
    _bump();
    return removed;
  }

  Future<int> createUserQuote({
    required String originalText,
    required String originalLanguage,
    required int categoryId,
    String? authorName,
    String? arabicTranslation,
    String? englishTranslation,
  }) async {
    final id = await _db.createUserQuote(
      originalText: originalText,
      originalLanguage: originalLanguage,
      categoryId: categoryId,
      authorName: authorName,
      arabicTranslation: arabicTranslation,
      englishTranslation: englishTranslation,
    );
    _bump();
    return id;
  }

  Future<bool> updateUserQuote({
    required int quoteId,
    required String originalText,
    required String originalLanguage,
    required int categoryId,
    String? authorName,
    String? arabicTranslation,
    String? englishTranslation,
  }) async {
    final updated = await _db.updateUserQuote(
      quoteId: quoteId,
      originalText: originalText,
      originalLanguage: originalLanguage,
      categoryId: categoryId,
      authorName: authorName,
      arabicTranslation: arabicTranslation,
      englishTranslation: englishTranslation,
    );
    _bump();
    return updated;
  }

  Future<int> deleteUserQuote(int quoteId) async {
    final deleted = await _db.deleteUserQuote(quoteId);
    _bump();
    return deleted;
  }
}

final libraryActionsProvider = Provider<LibraryActions>((ref) {
  return LibraryActions(ref, ref.watch(appDatabaseProvider));
});
