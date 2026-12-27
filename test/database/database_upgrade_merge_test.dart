import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_connection.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

void main() {
  test(
    'mergeSeedFileIntoLocalDb deduplicates prior duplicates, avoids JOIN multiplication, and preserves user data',
    () async {
      final tmp = await Directory.systemTemp.createTemp('quotely_merge_test');
      final localPath = '${tmp.path}/old_quotely.db';
      await File('assets/db/quotely_seed.db').copy(localPath);

      // Simulate an older DB with duplicate author/source rows + duplicate editorial Hindi quote + user quote + favorite
      final raw = sqlite.sqlite3.open(localPath);
      try {
        raw.execute('''
          INSERT INTO authors (name_ar, name_en, name_hi, nationality)
          VALUES ('رحيم مكرر', 'Rahim', 'रहीम', 'Indian');
        ''');
        raw.execute('''
          INSERT INTO sources (source_name, source_name_ar, source_url, license_id)
          SELECT source_name, source_name_ar, source_url, license_id FROM sources LIMIT 2;
        ''');
        // Insert a duplicate editorial quote & a personal user quote
        raw.execute('''
          INSERT INTO quotes (original_text, original_language, author_id, category_id, license_id, origin)
          SELECT original_text, original_language, author_id, category_id, license_id, 'editorial'
          FROM quotes WHERE original_language = 'hi' LIMIT 1;
        ''');
        raw.execute('''
          INSERT INTO quotes (original_text, original_language, author_id, category_id, license_id, origin, attribution_status)
          VALUES ('My personal note stays safe', 'en', 1, 1, 1, 'user', 'personal');
        ''');
        final userQuoteId = raw.lastInsertRowId;
        raw.execute('INSERT INTO favorites (quote_id) VALUES (?)', [
          userQuoteId,
        ]);
      } finally {
        raw.dispose();
      }

      mergeSeedFileIntoLocalDb(
        localDbPath: localPath,
        seedDbPath: 'assets/db/quotely_seed.db',
      );

      final db = AppDatabase(NativeDatabase(File(localPath)));
      try {
        final editorialCount =
            (await db
                    .customSelect(
                      "SELECT COUNT(*) AS c FROM quotes WHERE origin = 'editorial'",
                    )
                    .getSingle())
                .read<int>('c');
        final hindiCount =
            (await db
                    .customSelect(
                      "SELECT COUNT(*) AS c FROM quotes WHERE original_language = 'hi'",
                    )
                    .getSingle())
                .read<int>('c');
        final userQuotes = await db.getUserQuotes();
        final favs = await db.getFavoriteQuotes(languageCode: 'en');

        expect(editorialCount, 5582);
        expect(hindiCount, 845);
        expect(userQuotes.length, 1);
        expect(
          userQuotes.first.quote.originalText,
          'My personal note stays safe',
        );
        expect(
          favs.any((f) => f.quote.id == userQuotes.first.quote.id),
          isTrue,
        );
      } finally {
        await db.close();
        await tmp.delete(recursive: true);
      }
    },
  );
}
