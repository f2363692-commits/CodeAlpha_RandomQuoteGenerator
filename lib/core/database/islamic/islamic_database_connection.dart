import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const String kIslamicSeedDbGzAssetPath = 'assets/db/islamic_library.db.gz';
const String kIslamicSeedDbAssetPath = 'assets/db/islamic_library.db';
const String kLocalIslamicDbFileName = 'islamic_library.db';
const String kLocalIslamicDbVersionFile = 'islamic_library.version';

/// Increment whenever a newer audited `assets/db/islamic_library.db(.gz)` is
/// bundled so existing installs refresh the read-only Islamic DB automatically
/// without touching user data in `quotely.db`.
const int kBundledIslamicDbVersion = 5;

/// Opens the independent, versioned, read-only Islamic Library SQLite database.
LazyDatabase openIslamicLibraryDatabase() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final dbFile = File(p.join(dbFolder.path, kLocalIslamicDbFileName));
    final versionFile = File(p.join(dbFolder.path, kLocalIslamicDbVersionFile));

    var installedVersion = 0;
    if (await versionFile.exists()) {
      installedVersion =
          int.tryParse((await versionFile.readAsString()).trim()) ?? 0;
    }

    final needsCopy =
        !await dbFile.exists() || installedVersion < kBundledIslamicDbVersion;

    if (needsCopy) {
      try {
        List<int> bytes;
        try {
          final gzBlob = await rootBundle.load(kIslamicSeedDbGzAssetPath);
          final gzBytes = gzBlob.buffer.asUint8List(
            gzBlob.offsetInBytes,
            gzBlob.lengthInBytes,
          );
          bytes = gzip.decode(gzBytes);
        } catch (_) {
          final blob = await rootBundle.load(kIslamicSeedDbAssetPath);
          bytes = blob.buffer.asUint8List(
            blob.offsetInBytes,
            blob.lengthInBytes,
          );
        }
        await dbFile.parent.create(recursive: true);
        await dbFile.writeAsBytes(bytes, flush: true);
        await versionFile.writeAsString(
          '$kBundledIslamicDbVersion',
          flush: true,
        );
      } catch (_) {
        // Test environments where bundled asset is absent:
        // Drift initializes an empty read-only-ready schema cleanly.
      }
    }

    return NativeDatabase.createInBackground(dbFile);
  });
}
