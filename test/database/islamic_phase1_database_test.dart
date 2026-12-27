import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

void main() {
  group('quotely.db v1 -> v2 Migration (Zero Data Loss)', () {
    test(
      'migrates real v1 quotely_seed.db copy with user favorites, history, and personal quote intact',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'quotely_v1_v2_migration_',
        );
        addTearDown(() => tempDir.delete(recursive: true));

        final tempDbFile = File(p.join(tempDir.path, 'quotely_user.db'));
        await File('assets/db/quotely_seed.db').copy(tempDbFile.path);

        // Populate v1-compatible user state directly using raw sqlite3 before opening Drift v3
        final rawDb = raw_sqlite.sqlite3.open(tempDbFile.path);
        try {
          expect(
            rawDb.select('PRAGMA user_version').first.columnAt(0),
            greaterThanOrEqualTo(1),
          );
          rawDb.execute('PRAGMA foreign_keys = ON;');
          rawDb.execute('INSERT INTO favorites (quote_id) VALUES (1);');
          rawDb.execute('INSERT INTO quote_history (quote_id) VALUES (1);');
          rawDb.execute('INSERT INTO quote_history (quote_id) VALUES (2);');

          final personalLicId =
              rawDb
                      .select(
                        "SELECT id FROM licenses WHERE code = 'personal_user'",
                      )
                      .first
                      .columnAt(0)
                  as int;
          rawDb.execute(
            '''
            INSERT INTO quotes (
              original_text, original_language, translation_status,
              author_id, category_id, attribution_status, license_id,
              origin, search_text_ar, search_text_en
            ) VALUES (
              'Pre-migration personal quote', 'en', 'untranslated',
              1, 1, 'personal', ?, 'user', '', 'pre migration personal quote'
            )
            ''',
            [personalLicId],
          );
        } finally {
          rawDb.dispose();
        }

        // Open with Drift AppDatabase (schemaVersion = 2) -> triggers onUpgrade(1 -> 2)
        final migratedDb = AppDatabase(NativeDatabase(tempDbFile));
        try {
          // 1) Verify schema upgraded cleanly to v2 with full integrity
          final versionRow = await migratedDb
              .customSelect('PRAGMA user_version')
              .getSingle();
          expect(versionRow.read<int>('user_version'), 4);

          final integrity = await migratedDb
              .customSelect('PRAGMA integrity_check')
              .getSingle();
          expect(integrity.read<String>('integrity_check'), 'ok');

          final fkViolations = await migratedDb
              .customSelect('PRAGMA foreign_key_check')
              .get();
          expect(fkViolations, isEmpty);

          // 2) Verify ZERO data loss on existing data
          final totalAfter = await migratedDb.countQuotes();
          expect(totalAfter, greaterThanOrEqualTo(1709));
          expect(await migratedDb.countFtsRows(), totalAfter);
          expect(
            await migratedDb.getFavoriteQuotes(languageCode: 'en'),
            hasLength(1),
          );
          expect(
            await migratedDb.getQuoteHistory(languageCode: 'en'),
            hasLength(2),
          );
          expect(await migratedDb.getUserQuotes(), hasLength(1));

          // 3) Verify new polymorphic Islamic user state tables work cleanly
          expect(
            await migratedDb.toggleContentFavorite(
              contentType: 'quran',
              contentId: 255,
            ),
            isTrue,
          );
          expect(
            await migratedDb.isContentFavorite(
              contentType: 'quran',
              contentId: 255,
            ),
            isTrue,
          );
          expect(
            await migratedDb.getContentFavorites(contentType: 'quran'),
            hasLength(1),
          );

          // Consecutive duplicate reading history prevented
          await migratedDb.recordContentReadingHistory(
            contentType: 'hadith',
            contentId: 42,
            titleSnapshot: 'Hadith 42',
          );
          await migratedDb.recordContentReadingHistory(
            contentType: 'hadith',
            contentId: 42,
            titleSnapshot: 'Hadith 42',
          );
          expect(
            await migratedDb.getContentReadingHistory(contentType: 'hadith'),
            hasLength(1),
          );

          // Invalid contentType rejected
          await expectLater(
            () => migratedDb.toggleContentFavorite(
              contentType: 'invalid_type',
              contentId: 1,
            ),
            throwsA(isA<ArgumentError>()),
          );

          // Clear reading history leaves quote_history and favorites intact
          await migratedDb.clearContentReadingHistory();
          expect(await migratedDb.getContentReadingHistory(), isEmpty);
          expect(
            await migratedDb.getQuoteHistory(languageCode: 'en'),
            hasLength(2),
          );
        } finally {
          await migratedDb.close();
        }
      },
    );
  });

  group('IslamicDatabase Schema, Constraints, FTS5 & Read-Only Mode', () {
    test(
      'creates all 14 tables + islamic_fts, enforces FKs & UNIQUE constraints, and searches cleanly',
      () async {
        final db = IslamicDatabase(NativeDatabase.memory());
        addTearDown(db.close);

        final licId = await db
            .into(db.islamicLicenses)
            .insert(
              IslamicLicensesCompanion.insert(
                code: 'cc_by_3',
                name: 'CC BY 3.0',
              ),
            );
        final srcId = await db
            .into(db.islamicSources)
            .insert(
              IslamicSourcesCompanion.insert(
                code: 'test_quran_src',
                nameAr: 'مصدر اختباري',
                nameEn: 'Test Source',
                licenseId: licId,
              ),
            );
        final surahId = await db
            .into(db.quranSurahs)
            .insert(
              QuranSurahsCompanion.insert(
                surahNumber: 1,
                nameAr: 'الفاتحة',
                nameEn: 'Al-Fatihah',
                transliterationEn: 'Al-Fatihah',
                ayahCount: 7,
                revelationType: 'meccan',
                sourceId: srcId,
              ),
            );

        // Synthetic test entry verifying schema separation (not production dataset)
        const sampleOriginal = 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ';
        final verseId = await db
            .into(db.quranVerses)
            .insert(
              QuranVersesCompanion.insert(
                surahId: surahId,
                ayahNumber: 2,
                textUthmani: sampleOriginal,
                searchTextAr: Value(
                  SearchNormalizer.normalizeQuranSearch(sampleOriginal),
                ),
                sourceId: srcId,
              ),
            );

        // UNIQUE(surah_id, ayah_number) must reject duplicate ayah in same surah
        await expectLater(
          () => db
              .into(db.quranVerses)
              .insert(
                QuranVersesCompanion.insert(
                  surahId: surahId,
                  ayahNumber: 2,
                  textUthmani: sampleOriginal,
                  sourceId: srcId,
                ),
              ),
          throwsA(isA<SqliteException>()),
        );

        // FK must reject invalid surahId
        await expectLater(
          () => db
              .into(db.quranVerses)
              .insert(
                QuranVersesCompanion.insert(
                  surahId: 999,
                  ayahNumber: 1,
                  textUthmani: sampleOriginal,
                  sourceId: srcId,
                ),
              ),
          throwsA(isA<SqliteException>()),
        );

        // Index in islamic_fts and query with unvoweled Arabic
        await db.indexIslamicFtsEntry(
          contentType: 'quran',
          contentId: verseId,
          categoryOrSurahId: surahId,
          sourceId: srcId,
          searchTextAr: SearchNormalizer.normalizeQuranSearch(sampleOriginal),
          metaSearchAr: SearchNormalizer.normalizeArabic('الفاتحة'),
        );

        final hits = await db.searchIslamicFts(
          rawQuery: 'الحمد لله رب العالمين',
          contentType: 'quran',
        );
        expect(hits, hasLength(1));
        expect(hits.first.contentId, verseId);

        // Original text_uthmani remained untouched
        final verses = await db.getVersesBySurah(surahId);
        expect(verses.single.textUthmani, sampleOriginal);

        final integrity = await db
            .customSelect('PRAGMA integrity_check')
            .getSingle();
        expect(integrity.read<String>('integrity_check'), 'ok');
      },
    );

    test(
      'enforceReadOnly sets PRAGMA query_only = ON and blocks accidental runtime mutations',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'islamic_readonly_test_',
        );
        addTearDown(() => tempDir.delete(recursive: true));
        final dbFile = File(p.join(tempDir.path, 'islamic_library.db'));

        // Step 1: Create schema writable (simulating build pipeline)
        final builderDb = IslamicDatabase(NativeDatabase(dbFile));
        await builderDb.countIslamicFtsRows();
        await builderDb.close();

        // Step 2: Reopen in production read-only mode
        final readOnlyDb = IslamicDatabase(
          NativeDatabase(dbFile),
          enforceReadOnly: true,
        );
        addTearDown(readOnlyDb.close);

        expect(await readOnlyDb.getAllSurahs(), isEmpty);
        await expectLater(
          () => readOnlyDb
              .into(readOnlyDb.islamicLicenses)
              .insert(
                IslamicLicensesCompanion.insert(
                  code: 'illegal_write',
                  name: 'Should Fail',
                ),
              ),
          throwsA(isA<SqliteException>()),
        );
      },
    );

    test(
      'SearchNormalizer.normalizeQuranSearch handles Uthmani marks without replacing ة with ه',
      () {
        const uthmani = 'ٱلرَّحْمَٰنِ ٱلرَّحِيمِ ۖ رَحْمَةٌ';
        final normalized = SearchNormalizer.normalizeQuranSearch(uthmani);
        expect(uthmani, 'ٱلرَّحْمَٰنِ ٱلرَّحِيمِ ۖ رَحْمَةٌ');
        expect(normalized, contains('الرحمن'));
        expect(normalized, contains('الرحيم'));
        expect(normalized, contains('رحمة'));
        expect(normalized, isNot(contains('رحمه')));
      },
    );
  });
}
