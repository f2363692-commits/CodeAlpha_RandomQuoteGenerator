import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/features/islamic_library/data/islamic_library_repository.dart';
import 'package:quotely/features/islamic_library/domain/ayah_tafsir_selection_service.dart';
import 'package:quotely/features/islamic_library/domain/discovery_models.dart';
import 'package:quotely/features/islamic_library/domain/unified_discovery_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('Unified Discovery Service — Real 7-Section Verification', () {
    late Directory tempDir;
    late AppDatabase userDb;
    late IslamicDatabase islamicDb;
    late IslamicLibraryRepository islamicRepo;
    late UnifiedDiscoveryService discoveryService;
    late SharedPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();

      tempDir = await Directory.systemTemp.createTemp(
        'quotely_unified_discovery_test_',
      );
      final tempQuoteDb = File(
        '${tempDir.path}${Platform.pathSeparator}quotely_copy.db',
      );
      await File('assets/db/quotely_seed.db').copy(tempQuoteDb.path);

      userDb = AppDatabase(NativeDatabase(tempQuoteDb));
      islamicDb = IslamicDatabase(
        NativeDatabase(File('assets/db/islamic_library.db')),
        enforceReadOnly: true,
      );
      islamicRepo = IslamicLibraryRepository(
        islamicDb: islamicDb,
        userDb: userDb,
      );
      discoveryService = UnifiedDiscoveryService(
        islamicRepo: islamicRepo,
        userDb: userDb,
        random: Random(42),
      );
    });

    tearDown(() async {
      await islamicDb.close();
      await userDb.close();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('all 7 verified sections are available and non-empty', () async {
      final sections = await discoveryService.getAvailableSections(
        languageCode: 'ar',
      );
      expect(sections.length, 7);
      expect(sections.toSet(), DiscoverySection.values.toSet());

      // General quotes pool must include 168 AR + 203 HI + 1505 EN (1758 total, 0 quarantined)
      final generalPoolAr = await discoveryService.getPoolForSection(
        DiscoverySection.generalQuote,
        languageCode: 'ar',
      );
      final generalPoolEn = await discoveryService.getPoolForSection(
        DiscoverySection.generalQuote,
        languageCode: 'en',
      );
      expect(generalPoolAr.length, 2039); // 1194 AR + 845 HI
      expect(generalPoolEn.length, 4506); // 3661 EN + 845 HI
      for (final item in generalPoolEn) {
        expect(item.generalQuote!.quote.origin, 'editorial');
      }
      final hiCount = generalPoolEn
          .where((i) => i.generalQuote!.quote.originalLanguage == 'hi')
          .length;
      final indianAuthorsCount = generalPoolEn
          .where((i) => i.generalQuote!.author.nationality == 'Indian')
          .length;
      expect(hiCount, 845);
      expect(indianAuthorsCount, 1087);
    });

    test(
      'fair random rotation spans multiple sections, never restricted to Quran, and avoids consecutive section/item repeats',
      () async {
        final seenSections = <DiscoverySection>{};
        DiscoverySection? prevSection;
        String? prevKey;

        for (var i = 0; i < 40; i++) {
          final item = await discoveryService.pickNextItem(
            languageCode: 'ar',
            previousSection: prevSection,
            previousItemKey: prevKey,
          );
          expect(item, isNotNull);
          seenSections.add(item!.section);

          if (prevSection != null) {
            expect(
              item.section,
              isNot(prevSection),
              reason:
                  'Random discovery should not repeat the same section consecutively',
            );
          }
          if (prevKey != null) {
            expect(
              item.uniqueKey,
              isNot(prevKey),
              reason:
                  'Random discovery should not repeat the exact same item consecutively',
            );
          }

          prevSection = item.section;
          prevKey = item.uniqueKey;
        }

        // Across 40 fair picks, all 7 sections must appear
        expect(seenSections.length, 7);
      },
    );

    test(
      'every Tafsir belongs strictly to its exact Ayah, and unlinked Ayat show Ayah + Tafsir only',
      () async {
        final bundles = await islamicRepo.getLinkedReflectionBundles(
          requireRelatedQuote: true,
        );
        expect(bundles.length, greaterThanOrEqualTo(5));

        for (final b in bundles) {
          expect(b.pair.hasTafsir, isTrue);
          for (final t in b.pair.tafsirEntries) {
            expect(t.entry.surahId, b.pair.verse.surahId);
            expect(t.entry.ayahNumber, b.pair.verse.ayahNumber);
          }
          for (final rq in b.relatedQuotes) {
            expect(rq.attributionStatus, 'verified');
            expect(rq.relationReasonAr.trim(), isNotEmpty);
            expect(rq.relationReasonEn.trim(), isNotEmpty);
            expect(rq.speakerAr.trim(), isNotEmpty);
          }
        }

        // Ayat al-Kursi (2:255) has 3 verified Tafsirs + 2 EN Translations and intentionally NO human quote
        final kursi = await islamicRepo.getLinkedReflectionForVerse(2255);
        expect(kursi, isNotNull);
        expect(kursi!.pair.tafsirEntries.length, 3);
        expect(kursi.pair.translations.length, 2);
        expect(kursi.hasRelatedQuotes, isFalse);

        // Ash-Sharh 94:5 has verified Tafsirs AND multiple reviewed related quotes
        final sharh = await islamicRepo.getLinkedReflectionForVerse(94005);
        expect(sharh, isNotNull);
        expect(sharh!.pair.hasTafsir, isTrue);
        expect(sharh.relatedQuotes.length, greaterThanOrEqualTo(2));
      },
    );

    test(
      'Daily Ayah + Tafsir stays stable on the same local day and changes on a new day',
      () async {
        var now = DateTime(2026, 12, 12, 9, 0);
        final selector = AyahTafsirSelectionService(
          repository: islamicRepo,
          prefs: prefs,
          random: Random(7),
          clock: () => now,
        );

        final first = await selector.getDailyAyahWithTafsir();
        final second = await selector.getDailyAyahWithTafsir();
        expect(first, isNotNull);
        expect(second, isNotNull);
        expect(second!.verse.id, first!.verse.id);
        expect(
          second.tafsirEntries.first.entry.id,
          first.tafsirEntries.first.entry.id,
        );

        // Next calendar day
        now = DateTime(2026, 12, 13, 9, 0);
        final nextDay = await selector.getDailyAyahWithTafsir();
        expect(nextDay, isNotNull);
        expect(nextDay!.verse.id, isNot(first.verse.id));
      },
    );

    test(
      'pipeline quarantines thematic links missing relation_reason or non-verified status',
      () async {
        final inputPath =
            '${tempDir.path}${Platform.pathSeparator}bad_links.json';
        final outDbPath = '${tempDir.path}${Platform.pathSeparator}out.db';
        final reportPath =
            '${tempDir.path}${Platform.pathSeparator}report.json';
        final quarantinePath =
            '${tempDir.path}${Platform.pathSeparator}quarantine.json';

        final seed =
            jsonDecode(
                  await File('assets/data/islamic_seed.json').readAsString(),
                )
                as Map<String, dynamic>;
        final badLinks = List<dynamic>.from(seed['thematic_links'] as List);
        badLinks.add({
          'id': 799001,
          'topic_slug': 'patience',
          'verse_id': 94005,
          'target_type': 'wisdom',
          'target_id': 500001,
          'relation_reason_ar': '',
          'relation_reason_en': 'Missing Arabic reason',
          'review_status': 'verified',
        });
        badLinks.add({
          'id': 799002,
          'topic_slug': 'patience',
          'verse_id': 94005,
          'target_type': 'wisdom',
          'target_id': 500003,
          'relation_reason_ar': 'علاقة غير مراجعة',
          'relation_reason_en': 'Unverified link',
          'review_status': 'unverified',
        });
        seed['thematic_links'] = badLinks;
        await File(inputPath).writeAsString(jsonEncode(seed));

        final res = await Process.run('python', [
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
        expect(res.exitCode, 0, reason: 'stderr: ${res.stderr}');

        final report =
            jsonDecode(await File(reportPath).readAsString())
                as Map<String, dynamic>;
        expect(report['quarantined_count'], 2);
        expect(
          (report['database_totals'] as Map<String, dynamic>)['thematic_links'],
          15,
        );
      },
    );
  });
}
