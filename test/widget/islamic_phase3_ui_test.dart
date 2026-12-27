import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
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
import 'package:quotely/features/sharing/presentation/quote_image_generator_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _NoopShareService extends QuoteShareService {
  @override
  Future<void> copyText(String text) async {}

  @override
  Future<void> shareText(String text, {String? subject}) async {}
}

void main() {
  late AppDatabase userDb;
  late IslamicDatabase islamicDb;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'quotely_language_code': 'ar',
      'quotely_theme_mode': 'dark',
    });
    prefs = await SharedPreferences.getInstance();
    userDb = AppDatabase(NativeDatabase.memory());
    islamicDb = IslamicDatabase(
      NativeDatabase(File('assets/db/islamic_library.db')),
      enforceReadOnly: true,
    );

    final licId = await userDb
        .into(userDb.licenses)
        .insert(
          LicensesCompanion.insert(
            code: 'public_domain',
            name: 'Public Domain',
          ),
        );
    final catId = await userDb
        .into(userDb.categories)
        .insert(
          CategoriesCompanion.insert(
            slug: 'wisdom',
            nameAr: 'الحكمة',
            nameEn: 'Wisdom',
            icon: 'auto_awesome',
          ),
        );
    final authorId = await userDb
        .into(userDb.authors)
        .insert(
          AuthorsCompanion.insert(
            nameAr: 'أبو الطيب المتنبي',
            nameEn: 'Al-Mutanabbi',
          ),
        );
    await userDb.insertQuoteWithSearch(
      QuotesCompanion.insert(
        originalText: 'الصَّبْرُ مِفْتَاحُ الْفَرَجِ.',
        originalLanguage: 'ar',
        englishTranslation: const Value('Patience is the key to relief.'),
        authorId: authorId,
        categoryId: catId,
        attributionStatus: const Value('verified'),
        licenseId: licId,
      ),
    );
  });

  tearDown(() async {
    await islamicDb.close();
    await userDb.close();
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

  group('Islamic Library Phase 3 — Real DB & Full UI Flows', () {
    testWidgets(
      'Option A: preserves 5 tabs, opens Islamic Library from Home & Discover in Arabic RTL Dark Mode',
      (tester) async {
        await tester.pumpWidget(buildApp());
        await tester.pumpAndSettle();

        // Verify Arabic RTL and 5 bottom tabs preserved
        expect(find.byType(NavigationDestination), findsNWidgets(5));
        final dir = Directionality.of(
          tester.element(find.byKey(const Key('home_islamic_library_button'))),
        );
        expect(dir, TextDirection.rtl);

        // Open Islamic Library from Home quick-access button
        await tester.tap(find.byKey(const Key('home_islamic_library_button')));
        await tester.pumpAndSettle();

        expect(find.text('المكتبة الإسلامية'), findsOneWidget);
        expect(find.textContaining('114 سورة'), findsOneWidget);
        expect(find.textContaining('6236 / 6236'), findsOneWidget);

        // Pop back to Home, switch to Discover tab, open from Discover hero card
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();

        await tester.tap(find.text('استكشف'));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('discover_islamic_library_card')),
          findsOneWidget,
        );
        await tester.tap(
          find.byKey(const Key('discover_islamic_library_card')),
        );
        await tester.pumpAndSettle();
        expect(find.text('المكتبة الإسلامية'), findsOneWidget);
      },
    );

    testWidgets(
      'Quran Surahs -> Search FTS5 -> Reader -> Favorite (quotely.db) -> Honest Partial/Empty Notice',
      (tester) async {
        await tester.pumpWidget(buildApp());
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('home_islamic_library_button')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('open_quran_surahs_button')));
        await tester.pumpAndSettle();

        expect(find.text('سور القرآن الكريم'), findsOneWidget);
        expect(find.byKey(const Key('surah_card_1')), findsOneWidget);

        // Search Quranic text via real FTS5
        await tester.enterText(
          find.byKey(const Key('quran_search_field')),
          'الحمد لله',
        );
        await tester.pumpAndSettle();
        expect(find.text('نتائج البحث في القرآن الكريم'), findsOneWidget);

        // Clear search and open Surah Al-Fatihah
        await tester.enterText(find.byKey(const Key('quran_search_field')), '');
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('surah_card_1')));
        await tester.pumpAndSettle();

        expect(find.text('سورة الفاتحة'), findsWidgets);
        expect(find.byKey(const Key('ayah_card_1_1')), findsOneWidget);

        // Toggle Favorite on Ayah 1:1 and verify persisted in quotely.db
        await tester.tap(find.byKey(const Key('ayah_fav_1001')));
        await tester.pumpAndSettle();
        final isFav = await userDb.isContentFavorite(
          contentType: 'quran',
          contentId: 1001,
        );
        expect(isFav, isTrue);

        // Wait for favorite SnackBar to dismiss before tapping bottom nav button
        await tester.pump(const Duration(seconds: 3));
        await tester.pumpAndSettle();

        // Open Surah Al-Baqarah (full 286/286) via Next Surah button
        await tester.scrollUntilVisible(
          find.byKey(const Key('next_surah_button')),
          300,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('next_surah_button')));
        await tester.pumpAndSettle();
        expect(find.textContaining('286'), findsWidgets);
        expect(find.byKey(const Key('ayah_card_2_1')), findsOneWidget);
      },
    );

    testWidgets(
      'Ayah Details -> Share as Image -> Tafsir Selection -> Tafsir Details (with Summary Disclaimer)',
      (tester) async {
        await tester.pumpWidget(buildApp());
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('home_islamic_library_button')));
        await tester.pumpAndSettle();

        // Open Tafsir Selection directly from Hub
        await tester.tap(find.byKey(const Key('open_tafsir_sources_button')));
        await tester.pumpAndSettle();
        expect(find.text('اختيار مصدر التفسير'), findsOneWidget);
        expect(find.textContaining('ملخص تفسير موثق'), findsWidgets);

        // Tap Ibn Kathir summary source (id=3) -> opens Tafsir Details for Ayat al-Kursi (2:255)
        await tester.scrollUntilVisible(
          find.byKey(const Key('tafsir_source_card_3')),
          300,
        );
        await tester.ensureVisible(
          find.byKey(const Key('tafsir_source_card_3')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('tafsir_source_card_3')));
        await tester.pumpAndSettle();

        expect(find.text('تفسير الآية'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.textContaining('تنبيه توثيق'),
          300,
        );
        expect(find.textContaining('تنبيه توثيق'), findsOneWidget);
        await tester.scrollUntilVisible(find.textContaining('أعظم آية'), 300);
        expect(find.textContaining('أعظم آية'), findsOneWidget);

        // Toggle Tafsir favorite -> persisted in quotely.db
        await tester.ensureVisible(find.byKey(const Key('tafsir_fav_3002255')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('tafsir_fav_3002255')));
        await tester.pumpAndSettle();
        expect(
          await userDb.isContentFavorite(
            contentType: 'tafsir',
            contentId: 3002255,
          ),
          isTrue,
        );

        // Navigate back to Hub -> Quran Surahs -> Surah 1 -> Ayah 1:2 Details -> Share as Image
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('open_quran_surahs_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('surah_card_1')));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.byKey(const Key('ayah_card_1_2')),
          300,
        );
        await tester.ensureVisible(find.byKey(const Key('ayah_card_1_2')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('ayah_card_1_2')));
        await tester.pumpAndSettle();

        expect(find.text('تفاصيل الآية'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.byKey(const Key('ayah_share_image_button')),
          300,
        );
        await tester.ensureVisible(
          find.byKey(const Key('ayah_share_image_button')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('ayah_share_image_button')));
        await tester.pumpAndSettle();
        expect(find.byType(QuoteImageGeneratorScreen), findsOneWidget);
      },
    );
  });
}
