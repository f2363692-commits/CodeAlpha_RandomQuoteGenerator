import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/core/database/islamic/islamic_database_connection.dart';

/// Application-wide Riverpod provider for the independent read-only
/// Islamic Library database (`islamic_library.db`).
final islamicDatabaseProvider = Provider<IslamicDatabase>((ref) {
  final db = IslamicDatabase(
    openIslamicLibraryDatabase(),
    enforceReadOnly: true,
  );
  ref.onDispose(db.close);
  return db;
});
