import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_connection.dart';

/// Application-wide Riverpod provider for the offline-first Drift database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(openQuotelyDatabase());
  ref.onDispose(db.close);
  return db;
});
