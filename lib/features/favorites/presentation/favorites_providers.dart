import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

final favoritesSearchQueryProvider = StateProvider<String>((ref) => '');

final favoriteQuotesProvider = FutureProvider<List<QuoteWithDetails>>((ref) {
  ref.watch(libraryRevisionProvider);
  final lang = ref.watch(appSettingsProvider.select((s) => s.languageCode));
  final query = ref.watch(favoritesSearchQueryProvider);
  return ref
      .watch(appDatabaseProvider)
      .getFavoriteQuotes(languageCode: lang, rawQuery: query);
});
