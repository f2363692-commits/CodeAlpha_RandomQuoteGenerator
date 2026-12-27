import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/quote_seed_importer.dart';

void main() {
  group('QuoteSeedImporter — Validation, Deduplication & Idempotency', () {
    late AppDatabase db;
    late QuoteSeedImporter importer;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      importer = QuoteSeedImporter(db);
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'validates fields, rejects non-redistributable licenses & missing sources, and deduplicates',
      () async {
        final payload = <String, dynamic>{
          'licenses': [
            {
              'code': 'public_domain',
              'name': 'Public Domain',
              'allows_redistribution': true,
              'requires_attribution': true,
            },
            {
              'code': 'all_rights_reserved',
              'name': 'Restricted Copyright',
              'allows_redistribution': false,
              'requires_attribution': true,
            },
          ],
          'sources': [
            {
              'key': 'meditations',
              'source_name': 'Meditations',
              'license_code': 'public_domain',
            },
          ],
          'categories': [
            {
              'slug': 'wisdom',
              'name_ar': 'الحكمة',
              'name_en': 'Wisdom',
              'icon': 'auto_awesome',
              'sort_order': 4,
            },
          ],
          'authors': [
            {
              'key': 'marcus',
              'name_ar': 'ماركوس أوريليوس',
              'name_en': 'Marcus Aurelius',
            },
          ],
          'quotes': [
            // Valid quote
            {
              'original_text':
                  'The soul becomes dyed with the color of its thoughts.',
              'original_language': 'en',
              'arabic_translation': 'تتلوّن الروح بلون أفكارها.',
              'translation_status': 'reviewed',
              'author_key': 'marcus',
              'category_slug': 'wisdom',
              'source_key': 'meditations',
              'attribution_status': 'verified',
              'license_code': 'public_domain',
              'origin': 'editorial',
            },
            // Duplicate of valid quote (different casing/punctuation)
            {
              'original_text':
                  '  THE SOUL BECOMES DYED WITH THE COLOR OF ITS THOUGHTS! ',
              'original_language': 'en',
              'arabic_translation': 'تتلوّن الروح بلون أفكارها.',
              'translation_status': 'reviewed',
              'author_key': 'marcus',
              'category_slug': 'wisdom',
              'source_key': 'meditations',
              'attribution_status': 'verified',
              'license_code': 'public_domain',
              'origin': 'editorial',
            },
            // Rejected: non-redistributable license
            {
              'original_text': 'Restricted quote.',
              'original_language': 'en',
              'arabic_translation': 'اقتباس مقيد.',
              'translation_status': 'reviewed',
              'author_key': 'marcus',
              'category_slug': 'wisdom',
              'source_key': 'meditations',
              'attribution_status': 'verified',
              'license_code': 'all_rights_reserved',
              'origin': 'editorial',
            },
            // Rejected: editorial quote missing source_key and missing reviewed translation
            {
              'original_text': 'Unsourced quote.',
              'original_language': 'en',
              'arabic_translation': '',
              'translation_status': 'reviewed',
              'author_key': 'marcus',
              'category_slug': 'wisdom',
              'attribution_status': 'verified',
              'license_code': 'public_domain',
              'origin': 'editorial',
            },
          ],
        };

        final report1 = await importer.importFromMap(payload);
        expect(report1.totalInputCount, 4);
        expect(report1.acceptedCount, 1);
        expect(report1.skippedDuplicateCount, 1);
        expect(report1.rejectedCount, 2);
        expect(
          report1.rejectedItems[0].reasons.join(' '),
          contains('redistribution'),
        );
        expect(
          report1.rejectedItems[1].reasons.join(' '),
          contains('source_key'),
        );

        // Re-importing the exact same payload must be idempotent (0 new accepted)
        final report2 = await importer.importFromMap(payload);
        expect(report2.acceptedCount, 0);
        expect(report2.skippedDuplicateCount, 2);
        expect(await db.countQuotes(), 1);
        expect(await db.countFtsRows(), 1);
      },
    );

    test(
      'imports real assets/data/quotes_seed.json cleanly and idempotently',
      () async {
        final seedFile = File('assets/data/quotes_seed.json');
        expect(seedFile.existsSync(), isTrue);

        final content = await seedFile.readAsString();
        final report1 = await importer.importFromJsonString(content);

        expect(report1.rejectedCount, 0);
        expect(report1.acceptedCount, greaterThanOrEqualTo(100));
        expect(await db.countQuotes(), report1.acceptedCount);
        expect(await db.countFtsRows(), report1.acceptedCount);

        // Idempotent second run
        final report2 = await importer.importFromJsonString(content);
        expect(report2.acceptedCount, 0);
        expect(report2.skippedDuplicateCount, report1.totalInputCount);
        expect(await db.countQuotes(), report1.acceptedCount);
      },
    );

    test(
      'pre-populated assets/db/quotely_seed.db opens cleanly in Drift with FTS5 working',
      () async {
        final dbFile = File('assets/db/quotely_seed.db');
        expect(dbFile.existsSync(), isTrue);

        final tempDir = await Directory.systemTemp.createTemp(
          'quotely_importer_seed_copy_',
        );
        addTearDown(() async {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        });
        final tempDbFile = File(
          '${tempDir.path}${Platform.pathSeparator}quotely_seed.db',
        );
        await dbFile.copy(tempDbFile.path);

        final seedDb = AppDatabase(NativeDatabase(tempDbFile));
        try {
          final total = await seedDb.countQuotes();
          final ftsTotal = await seedDb.countFtsRows();
          final arEligible = await seedDb.getEligibleQuotesForLanguage('ar');
          final enEligible = await seedDb.getEligibleQuotesForLanguage('en');
          final hiEligible = await seedDb.getEligibleQuotesForLanguage('hi');

          expect(total, greaterThanOrEqualTo(5580));
          expect(ftsTotal, total);
          expect(arEligible.length, 1194);
          expect(enEligible.length, greaterThanOrEqualTo(3660));
          expect(hiEligible.length, greaterThanOrEqualTo(845));

          // Verify separated legal rights, Arabic source names, and author references
          final allDetails = await seedDb.getAllQuoteDetails();
          for (final item in allDetails) {
            expect(item.quote.originalWorkRights.trim(), isNotEmpty);
            expect(item.quote.translationRights.trim(), isNotEmpty);
            expect(item.quote.licenseEvidence.trim(), isNotEmpty);
            expect(item.author.sourceReference?.trim(), isNotEmpty);
            expect(item.source?.sourceNameAr?.trim(), isNotEmpty);
          }

          // Real Arabic FTS5 query on pre-populated DB
          final arSearch = await seedDb.searchQuotesFts('الصبر');
          expect(arSearch, isNotEmpty);

          // Real English FTS5 query on pre-populated DB
          final enSearch = await seedDb.searchQuotesFts('imagination');
          expect(enSearch, isNotEmpty);
        } finally {
          await seedDb.close();
        }
      },
    );
  });
}
