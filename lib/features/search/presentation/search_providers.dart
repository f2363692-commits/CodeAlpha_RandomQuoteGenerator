import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Filter parameters for the FTS5 Search screen.
class SearchFilterState {
  const SearchFilterState({this.query = '', this.categoryId, this.origin});

  final String query;
  final int? categoryId;
  final String? origin; // null (all) | 'editorial' | 'user'

  bool get hasActiveCriteria =>
      query.trim().isNotEmpty || categoryId != null || origin != null;

  SearchFilterState copyWith({
    String? query,
    int? categoryId,
    bool clearCategory = false,
    String? origin,
    bool clearOrigin = false,
  }) {
    return SearchFilterState(
      query: query ?? this.query,
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      origin: clearOrigin ? null : (origin ?? this.origin),
    );
  }
}

final searchFilterProvider = StateProvider<SearchFilterState>(
  (ref) => const SearchFilterState(),
);

final searchResultsProvider = FutureProvider<List<QuoteWithDetails>>((ref) {
  ref.watch(libraryRevisionProvider);
  final filter = ref.watch(searchFilterProvider);
  final lang = ref.watch(appSettingsProvider.select((s) => s.languageCode));

  if (!filter.hasActiveCriteria) {
    return Future.value(const []);
  }

  return ref
      .watch(appDatabaseProvider)
      .searchQuotesAdvanced(
        rawQuery: filter.query,
        languageCode: lang,
        categoryId: filter.categoryId,
        origin: filter.origin,
      );
});
