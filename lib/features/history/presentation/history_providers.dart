import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

final quoteHistoryProvider = FutureProvider<List<HistoryQuoteEntry>>((ref) {
  ref.watch(libraryRevisionProvider);
  final lang = ref.watch(appSettingsProvider.select((s) => s.languageCode));
  return ref
      .watch(appDatabaseProvider)
      .getQuoteHistory(languageCode: lang, limit: 100);
});
