import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const String kSeedDbAssetPath = 'assets/db/quotely_seed.db';
const String kLocalDbFileName = 'quotely.db';

/// Opens the persistent offline-first SQLite database.
///
/// On first launch (when `quotely.db` does not exist yet in the app documents
/// directory), copies the pre-populated seed database from `assets/db/quotely_seed.db`
/// so the user immediately has the verified curated quotation library offline.
LazyDatabase openQuotelyDatabase() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, kLocalDbFileName));

    if (!await file.exists()) {
      try {
        final blob = await rootBundle.load(kSeedDbAssetPath);
        final bytes = blob.buffer.asUint8List(
          blob.offsetInBytes,
          blob.lengthInBytes,
        );
        await file.parent.create(recursive: true);
        await file.writeAsBytes(bytes, flush: true);
      } catch (_) {
        // If seed asset is absent in a custom test environment, Drift will
        // create an empty schema cleanly via onCreate.
      }
    }

    return NativeDatabase.createInBackground(file);
  });
}
