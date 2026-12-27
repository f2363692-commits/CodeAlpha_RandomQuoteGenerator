import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Filter parameters for the FTS5 Search screen.
class SearchFilterState {
  const SearchFilterState({
    this.query = '',
    this.categoryId,
    this.origin,
    this.languageFilter,
  });

  final String query;
  final int? categoryId;
  final String? origin; // null (all) | 'editorial' | 'user'
  final String?
  languageFilter; // null (auto/app lang) | 'all' | 'ar' | 'en' | 'hi'

  bool get hasActiveCriteria =>
      query.trim().isNotEmpty ||
      categoryId != null ||
      origin != null ||
      languageFilter != null;

  SearchFilterState copyWith({
    String? query,
    int? categoryId,
    bool clearCategory = false,
    String? origin,
    bool clearOrigin = false,
    String? languageFilter,
    bool clearLanguageFilter = false,
  }) {
    return SearchFilterState(
      query: query ?? this.query,
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      origin: clearOrigin ? null : (origin ?? this.origin),
      languageFilter: clearLanguageFilter
          ? null
          : (languageFilter ?? this.languageFilter),
    );
  }
}

final searchFilterProvider = StateProvider<SearchFilterState>(
  (ref) => const SearchFilterState(),
);

bool _containsDevanagari(String text) {
  for (final code in text.runes) {
    if (code >= 0x0900 && code <= 0x097F) return true;
  }
  return false;
}

final searchResultsProvider = FutureProvider<List<QuoteWithDetails>>((ref) {
  ref.watch(libraryRevisionProvider);
  final filter = ref.watch(searchFilterProvider);
  final appLang = ref.watch(appSettingsProvider.select((s) => s.languageCode));

  if (!filter.hasActiveCriteria) {
    return Future.value(const []);
  }

  // If the user explicitly picked a language filter use it; if typing
  // Devanagari directly in the search box automatically query `'hi'`.
  final effectiveLang =
      filter.languageFilter ??
      (_containsDevanagari(filter.query) ? 'hi' : appLang);

  return ref
      .watch(appDatabaseProvider)
      .searchQuotesAdvanced(
        rawQuery: filter.query,
        languageCode: effectiveLang,
        categoryId: filter.categoryId,
        origin: filter.origin,
      );
});
