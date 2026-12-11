import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';

final userQuotesProvider = FutureProvider<List<QuoteWithDetails>>((ref) {
  ref.watch(libraryRevisionProvider);
  return ref.watch(appDatabaseProvider).getUserQuotes();
});
