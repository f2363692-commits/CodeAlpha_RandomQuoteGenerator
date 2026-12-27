import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/app/app.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/core/database/islamic/islamic_database_providers.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _NoopShareService extends QuoteShareService {
  @override
  Future<void> copyText(String text) async {}

  @override
  Future<void> shareText(String text, {String? subject}) async {}
}

void main() {
  late Directory tempDir;
  late AppDatabase userDb;
  late IslamicDatabase islamicDb;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'quotely_language_code': 'ar',
      'quotely_theme_mode': 'dark',
    });
    prefs = await SharedPreferences.getInstance();

    tempDir = await Directory.systemTemp.createTemp('quotely_unified_ui_test_');
    final tempQuoteDb = File(
      '${tempDir.path}${Platform.pathSeparator}quotely_copy.db',
    );
    await File('assets/db/quotely_seed.db').copy(tempQuoteDb.path);

    userDb = AppDatabase(NativeDatabase(tempQuoteDb));
    islamicDb = IslamicDatabase(
      NativeDatabase(File('assets/db/islamic_library.db')),
      enforceReadOnly: true,
    );
  });

  tearDown(() async {
    await islamicDb.close();
    await userDb.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  Widget buildApp() {
    return ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        appDatabaseProvider.overrideWithValue(userDb),
        islamicDatabaseProvider.overrideWithValue(islamicDb),
        quoteShareServiceProvider.overrideWithValue(_NoopShareService()),
      ],
      child: const QuotelyApp(),
    );
  }

  group('Unified Discovery UI — All 7 Sections, 5 Modes & Independent Controls', () {
    testWidgets(
      'Home renders DynamicDiscoveryCard, switches sections manually, and cycles modes & independent actions in Arabic RTL Dark Mode',
      (tester) async {
        await tester.pumpWidget(buildApp());
        await tester.pumpAndSettle();

        // Scroll to Dynamic Discovery Card on Home
        await tester.scrollUntilVisible(
          find.byKey(const Key('section_chip_all_random')),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('section_chip_all_random')),
          findsOneWidget,
        );
        expect(
          find.byKey(const Key('discovery_another_content_button')),
          findsOneWidget,
        );

        // Select Quran + Tafsir + Linked Quote section manually
        await tester.ensureVisible(
          find.byKey(const Key('section_chip_quranTafsirRelatedQuote')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const Key('section_chip_quranTafsirRelatedQuote')),
        );
        await tester.pumpAndSettle();

        // Verify Ayah + Tafsir + Related Quote + Reason + Human Quote Disclaimer
        expect(find.text('التفسير'), findsOneWidget);
        expect(find.text('اقتباس موثق مرتبط بمعنى الآية'), findsOneWidget);
        expect(find.textContaining('سبب الارتباط'), findsOneWidget);
        expect(
          find.textContaining('قول موثق تحريرياً — ليس نصاً شرعياً'),
          findsOneWidget,
        );

        // Switch display mode to Ayah + Tafsir only -> hides related quote heading
        await tester.ensureVisible(
          find.byKey(const Key('reflection_mode_ayahAndTafsir')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const Key('reflection_mode_ayahAndTafsir')),
        );
        await tester.pumpAndSettle();
        expect(find.text('اقتباس موثق مرتبط بمعنى الآية'), findsNothing);
        expect(find.text('التفسير'), findsOneWidget);

        // Switch back to Ayah + Tafsir + Quote
        await tester.tap(
          find.byKey(const Key('reflection_mode_ayahTafsirAndQuote')),
        );
        await tester.pumpAndSettle();
        expect(find.text('اقتباس موثق مرتبط بمعنى الآية'), findsOneWidget);

        // Switch section to Hadith -> verifies Hadith grading shown
        await tester.ensureVisible(
          find.byKey(const Key('section_chip_hadith')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('section_chip_hadith')));
        await tester.pumpAndSettle();
        expect(find.textContaining('الدرجة:'), findsOneWidget);

        // Switch back to All (Random) & tap «محتوى آخر»
        await tester.ensureVisible(
          find.byKey(const Key('section_chip_all_random')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('section_chip_all_random')));
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(const Key('discovery_another_content_button')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const Key('discovery_another_content_button')),
        );
        await tester.pumpAndSettle();
      },
    );
  });
}
