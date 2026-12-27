import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';

void main() {
  group('Islamic Library Phase 2 — Bundled Database Verification', () {
    late IslamicDatabase db;

    setUp(() {
      final dbFile = File('assets/db/islamic_library.db');
      expect(
        dbFile.existsSync(),
        isTrue,
        reason: 'assets/db/islamic_library.db must exist',
      );
      db = IslamicDatabase(NativeDatabase(dbFile), enforceReadOnly: true);
    });

    tearDown(() async {
      await db.close();
    });

    test('opens bundled islamic_library.db in strict read-only mode', () async {
      final surahs = await db.getAllSurahs();
      expect(surahs, isNotEmpty);

      await expectLater(
        () => db.customStatement(
          "INSERT INTO islamic_licenses (id, code, name, allows_redistribution) "
          "VALUES (999, 'ILLEGAL', 'Illegal', 0)",
        ),
        throwsA(isA<Exception>()),
      );
    });

    test('contains all 114 Surahs in order summing to 6,236 Ayat', () async {
      final surahs = await db.getAllSurahs();
      expect(surahs.length, 114);

      var totalAyat = 0;
      for (var i = 0; i < surahs.length; i++) {
        final s = surahs[i];
        expect(s.id, i + 1);
        expect(s.surahNumber, i + 1);
        expect(s.ayahCount, greaterThan(0));
        totalAyat += s.ayahCount;
      }
      expect(totalAyat, 6236);

      expect(surahs.first.nameAr, 'الفاتحة');
      expect(surahs.first.ayahCount, 7);
      expect(surahs.first.revelationType, 'meccan');

      expect(surahs[1].nameAr, 'البقرة');
      expect(surahs[1].ayahCount, 286);
      expect(surahs[1].revelationType, 'medinan');

      expect(surahs.last.nameAr, 'الناس');
      expect(surahs.last.ayahCount, 6);
    });

    test(
      'preserves deterministic IDs and full 6,236 verbatim Quranic verses',
      () async {
        final allVerses = await db.select(db.quranVerses).get();
        expect(allVerses.length, 6236);

        final fatihah = await db.getVersesBySurah(1);
        expect(fatihah.length, 7);
        expect(fatihah.first.id, 1001);
        expect(fatihah.last.id, 1007);
        expect(fatihah.first.textUthmani, contains('بِسْمِ'));

        final baqarah = await db.getVersesBySurah(2);
        expect(baqarah.length, 286);
        final kursi = baqarah.firstWhere((v) => v.ayahNumber == 255);
        expect(kursi.id, 2255);
        expect(kursi.searchTextAr, contains('كرسيه'));

        final ikhlas = await db.getVersesBySurah(112);
        expect(ikhlas.length, 4);
        expect(ikhlas.map((v) => v.id).toList(), [
          112001,
          112002,
          112003,
          112004,
        ]);

        final transSources = await db.getAllTranslationSources();
        expect(transSources.length, 2);
        final kursiTrans = await db.getTranslationsForAyah(
          surahId: 2,
          ayahNumber: 255,
        );
        expect(kursiTrans.length, 2);
        expect(kursiTrans.first.translationText, isNotEmpty);
      },
    );

    test(
      'links full Al-Muyassar, Al-Mukhtasar & Ibn Kathir tafsir sources accurately',
      () async {
        final tafsirSources = await db.select(db.tafsirSources).get();
        expect(tafsirSources.length, 3);
        expect(
          tafsirSources.any((s) => s.slug == 'arabic_moyassar' && !s.isSummary),
          isTrue,
        );
        expect(
          tafsirSources.any(
            (s) => s.slug == 'arabic_mokhtasar' && !s.isSummary,
          ),
          isTrue,
        );
        expect(
          tafsirSources.any(
            (s) => s.slug == 'ibn_kathir_summary' && s.isSummary,
          ),
          isTrue,
        );

        final kursiTafsir = await db.getTafsirForAyah(
          surahId: 2,
          ayahNumber: 255,
        );
        expect(kursiTafsir.length, 3);
      },
    );

    test(
      'contains 7 Hadith books and 806 verified graded Hadiths (bilingual AR+EN)',
      () async {
        final books = await db.select(db.hadithBooks).get();
        expect(books.length, 7);

        final hadiths = await db.select(db.hadithEntries).get();
        expect(hadiths.length, 806);

        final bilingualCount = hadiths
            .where((h) => h.hadithTextEn != null && h.hadithTextEn!.isNotEmpty)
            .length;
        expect(bilingualCount, greaterThanOrEqualTo(750));

        final bukhari1 = hadiths.firstWhere((h) => h.id == 100001);
        expect(bukhari1.bookId, 1);
        expect(bukhari1.hadithNumber, '1');
        expect(bukhari1.hadithTextAr, contains('بِالنِّيَّاتِ'));

        final gradingsCount = (await db.select(db.hadithGradings).get()).length;
        expect(gradingsCount, 806);
      },
    );

    test(
      'contains 10 Wisdom categories, 15 verified sayings, 9 Adhkar categories, and 33+ Adhkar',
      () async {
        final wCats = await db.select(db.islamicWisdomCategories).get();
        expect(wCats.length, 10);

        final sayings = await db.select(db.islamicSayings).get();
        expect(sayings.length, 82);
        expect(
          sayings.where((s) => s.attributionStatus == 'verified').length,
          70,
        );
        for (final s in sayings) {
          expect(
            s.attributionStatus == 'verified' ||
                s.attributionStatus == 'attributed',
            isTrue,
          );
          expect(s.speakerAr, isNotNull);
          expect(s.speakerAr!.trim(), isNotEmpty);
          expect(s.bookTitleAr, isNotNull);
          expect(s.bookTitleAr!.trim(), isNotEmpty);
        }

        final aCats = await db.select(db.adhkarCategories).get();
        expect(aCats.length, 9);

        final adhkar = await db.select(db.adhkarEntries).get();
        expect(adhkar.length, greaterThanOrEqualTo(88));
        for (final a in adhkar) {
          expect(a.sourceAr.trim(), isNotEmpty);
        }
      },
    );

    test(
      'supports unified Arabic FTS5 search across all 5 content types (13,000+ rows)',
      () async {
        final totalFts = await db.countIslamicFtsRows();
        expect(totalFts, greaterThan(13000));

        final quranHits = await db.searchIslamicFts(
          rawQuery: 'الحمد لله',
          contentType: 'quran',
        );
        expect(quranHits.any((h) => h.contentId == 1002), isTrue);

        final tafsirHits = await db.searchIslamicFts(
          rawQuery: 'الكرسي',
          contentType: 'tafsir',
        );
        expect(tafsirHits, isNotEmpty);

        final hadithHits = await db.searchIslamicFts(
          rawQuery: 'بالنيات',
          contentType: 'hadith',
        );
        expect(hadithHits.any((h) => h.contentId == 100001), isTrue);

        final wisdomHits = await db.searchIslamicFts(
          rawQuery: 'حاسبوا انفسكم',
          contentType: 'wisdom',
        );
        expect(wisdomHits, isNotEmpty);

        final dhikrHits = await db.searchIslamicFts(
          rawQuery: 'سبحان الله',
          contentType: 'dhikr',
        );
        expect(dhikrHits, isNotEmpty);
      },
    );
  });

  group('Islamic Library Phase 2 — Ingestion Pipeline Quarantine Guardrails', () {
    test(
      'quarantines unlicensed, unattributed, or malformed items instead of inserting them',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'quotely_islamic_pipeline_test_',
        );
        addTearDown(() async {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        });

        final inputPath =
            '${tempDir.path}${Platform.pathSeparator}bad_seed.json';
        final outDbPath = '${tempDir.path}${Platform.pathSeparator}out.db';
        final reportPath =
            '${tempDir.path}${Platform.pathSeparator}report.json';
        final quarantinePath =
            '${tempDir.path}${Platform.pathSeparator}quarantine.json';

        final payload = {
          'licenses': [
            {
              'code': 'PD',
              'name': 'Public Domain',
              'allows_redistribution': true,
              'requires_attribution': false,
            },
            {
              'code': 'ALL_RIGHTS',
              'name': 'All Rights Reserved',
              'allows_redistribution': false,
              'requires_attribution': true,
            },
          ],
          'sources': [
            {
              'code': 'pd_source',
              'name_ar': 'مصدر عام',
              'name_en': 'Public Domain Source',
              'license_code': 'PD',
              'verification_status': 'verified',
            },
            {
              'code': 'restricted_source',
              'name_ar': 'مصدر محفوظ الحقوق',
              'name_en': 'Restricted Source',
              'license_code': 'ALL_RIGHTS',
              'verification_status': 'verified',
            },
          ],
          'quran_surahs': [],
          'quran_verses': [],
          'tafsir_sources': [],
          'quran_tafsir': [],
          'hadith_books': [
            {
              'id': 1,
              'slug': 'bukhari',
              'name_ar': 'صحيح البخاري',
              'name_en': 'Sahih al-Bukhari',
              'author_ar': 'البخاري',
              'author_en': 'Al-Bukhari',
              'source_code': 'pd_source',
            },
          ],
          'hadiths': [
            {
              'book_slug': 'bukhari',
              'hadith_number': '999',
              'hadith_text_ar': 'حديث بحكم دون ذكر المحقق',
              'gradings': [
                {'grade_ar': 'صحيح', 'graded_by_ar': ''},
              ],
            },
          ],
          'islamic_wisdom_categories': [
            {
              'id': 1,
              'slug': 'knowledge',
              'name_ar': 'العلم',
              'name_en': 'Knowledge',
              'icon': 'school',
              'sort_order': 1,
            },
          ],
          'islamic_sayings': [
            {
              'id': 500999,
              'category_slug': 'knowledge',
              'saying_text_ar': 'قول موثق بلا كتاب',
              'speaker_ar': 'شخصية تاريخية',
              'source_code': 'pd_source',
              'attribution_status': 'verified',
            },
          ],
          'adhkar_categories': [
            {
              'id': 1,
              'slug': 'general',
              'name_ar': 'عامة',
              'name_en': 'General',
              'icon': 'auto_awesome',
              'sort_order': 1,
            },
          ],
          'adhkar': [
            {
              'id': 609999,
              'category_slug': 'general',
              'text_ar': 'ذكر بلا مصدر موثق',
              'source_ar': '',
              'source_code': 'pd_source',
            },
          ],
        };

        await File(inputPath).writeAsString(jsonEncode(payload));

        final result = await Process.run('python', [
          'tool/build_islamic_db.py',
          '--input',
          inputPath,
          '--output',
          outDbPath,
          '--report',
          reportPath,
          '--quarantine',
          quarantinePath,
        ]);

        expect(result.exitCode, 0, reason: 'stderr: ${result.stderr}');

        final report =
            jsonDecode(await File(reportPath).readAsString())
                as Map<String, dynamic>;
        final quarantine =
            jsonDecode(await File(quarantinePath).readAsString())
                as Map<String, dynamic>;
        final quarantineItems = quarantine['items'] as List<dynamic>;

        // 4 items quarantined: restricted source, hadith w/o grading authority,
        // verified saying w/o book_title_ar, dhikr w/o source_ar.
        expect(report['quarantined_count'], 4);
        expect(quarantine['quarantined_count'], 4);
        expect(quarantineItems.length, 4);

        final totals = report['database_totals'] as Map<String, dynamic>;
        expect(totals['islamic_sources'], 1);
        expect(totals['hadith'], 0);
        expect(totals['islamic_sayings'], 0);
        expect(totals['adhkar'], 0);
        expect(totals['islamic_fts'], 0);
      },
    );
  });
}
