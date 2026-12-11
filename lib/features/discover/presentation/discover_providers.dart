import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

final categoriesWithCountsProvider = FutureProvider<List<CategoryWithCount>>((
  ref,
) {
  ref.watch(libraryRevisionProvider);
  final lang = ref.watch(appSettingsProvider.select((s) => s.languageCode));
  return ref.watch(appDatabaseProvider).getCategoriesWithCounts(lang);
});

final featuredEditorialQuotesProvider = FutureProvider<List<QuoteWithDetails>>((
  ref,
) {
  ref.watch(libraryRevisionProvider);
  final lang = ref.watch(appSettingsProvider.select((s) => s.languageCode));
  return ref
      .watch(appDatabaseProvider)
      .getFeaturedEditorialQuotes(languageCode: lang, limit: 6);
});

final categoryQuotesProvider =
    FutureProvider.family<List<QuoteWithDetails>, int>((ref, categoryId) {
      ref.watch(libraryRevisionProvider);
      final lang = ref.watch(appSettingsProvider.select((s) => s.languageCode));
      return ref
          .watch(appDatabaseProvider)
          .getQuotesByCategory(categoryId, languageCode: lang);
    });
