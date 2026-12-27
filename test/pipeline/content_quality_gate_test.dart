import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

void main() {
  test('Content Quality Gate verifies quotely_seed.db integrity and provenance', () {
    final dbFile = File('assets/db/quotely_seed.db');
    expect(dbFile.existsSync(), isTrue);

    final db = sqlite.sqlite3.open(dbFile.path, mode: sqlite.OpenMode.readOnly);
    try {
      final total =
          db.select('SELECT COUNT(*) AS c FROM quotes').first['c'] as int;
      final emptyCount =
          db
                  .select(
                    "SELECT COUNT(*) AS c FROM quotes WHERE length(trim(original_text)) = 0",
                  )
                  .first['c']
              as int;
      final badUnicode =
          db
                  .select(
                    "SELECT COUNT(*) AS c FROM quotes WHERE instr(original_text, char(65533)) > 0",
                  )
                  .first['c']
              as int;
      final invalidLang =
          db
                  .select(
                    "SELECT COUNT(*) AS c FROM quotes WHERE original_language NOT IN ('ar','en','hi')",
                  )
                  .first['c']
              as int;
      final missingEvidence =
          db
                  .select(
                    "SELECT COUNT(*) AS c FROM quotes WHERE attribution_status = 'verified' AND length(trim(license_evidence)) = 0",
                  )
                  .first['c']
              as int;
      final missingSource =
          db
                  .select(
                    "SELECT COUNT(*) AS c FROM quotes WHERE source_id IS NULL",
                  )
                  .first['c']
              as int;

      expect(total, greaterThanOrEqualTo(5580));
      expect(emptyCount, 0);
      expect(badUnicode, 0);
      expect(invalidLang, 0);
      expect(missingEvidence, 0);
      expect(missingSource, 0);
    } finally {
      db.dispose();
    }
  });
}
