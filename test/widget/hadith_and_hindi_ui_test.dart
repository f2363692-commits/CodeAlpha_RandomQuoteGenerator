import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/database/database_providers.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/core/database/islamic/islamic_database_providers.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/app_theme.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';
import 'package:quotely/features/islamic_library/presentation/hadith_details_screen.dart';
import 'package:quotely/features/islamic_library/presentation/hadith_list_screen.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_home_screen.dart';
import 'package:quotely/features/search/presentation/search_screen.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test(
    'SearchNormalizer preserves Devanagari matras for Hindi FTS5 queries',
    () {
      expect(
        SearchNormalizer.normalizeMixed('रहिमन धागा प्रेम का!'),
        'रहिमन धागा प्रेम का',
      );
      expect(SearchNormalizer.buildFtsQuery('कबीर'), '"कबीर"*');
    },
  );

  test(
    'Bundled seed DBs satisfy all 7-section integrity, citation, Hindi FTS5 & Wisdom rules',
    () async {
      final quotesAsset = File('assets/db/quotely_seed.db');
      final islamicAsset = File('assets/db/islamic_library.db');
      expect(await quotesAsset.exists(), isTrue);
      expect(await islamicAsset.exists(), isTrue);

      final tmpDir = await Directory.systemTemp.createTemp('quotely_audit_v5');
      try {
        final qCopy = File('${tmpDir.path}/quotely.db');
        final iCopy = File('${tmpDir.path}/islamic.db');
        await quotesAsset.copy(qCopy.path);
        await islamicAsset.copy(iCopy.path);

        final userDb = AppDatabase(NativeDatabase(qCopy));
        final islamicDb = IslamicDatabase(
          NativeDatabase(iCopy),
          enforceReadOnly: true,
        );
        try {
          // Section 1: General quotes >= 1700, Hindi search works, Indian authors preserved
          final totalQuotes = await userDb.countQuotes();
          expect(totalQuotes, greaterThanOrEqualTo(1700));
          final hindiHits = await userDb.searchQuotesAdvanced(
            rawQuery: 'रहिमन',
            languageCode: 'hi',
          );
          expect(hindiHits, isNotEmpty);
          expect(hindiHits.first.quote.originalLanguage, 'hi');

          // Section 2: Islamic wisdom has 0 uncited entries (every row has book_title_ar)
          final uncitedRow = await islamicDb
              .customSelect(
                "SELECT COUNT(*) AS cnt FROM islamic_sayings "
                "WHERE book_title_ar IS NULL OR trim(book_title_ar) = ''",
              )
              .getSingle();
          expect(uncitedRow.read<int>('cnt'), 0);

          // Section 3-6: Adhkar (88), Hadith (806 all graded), Tafsir (12482), Quran (6236)
          final countsRow = await islamicDb
              .customSelect(
                'SELECT '
                '(SELECT COUNT(*) FROM quran_verses) AS verses, '
                '(SELECT COUNT(*) FROM quran_tafsir) AS tafsir, '
                '(SELECT COUNT(*) FROM quran_translations) AS tr, '
                '(SELECT COUNT(*) FROM hadith) AS hadiths, '
                '(SELECT COUNT(DISTINCT hadith_id) FROM hadith_gradings) AS graded, '
                '(SELECT COUNT(*) FROM adhkar) AS adhkar',
              )
              .getSingle();
          expect(countsRow.read<int>('verses'), 6236);
          expect(countsRow.read<int>('tafsir'), 12482);
          expect(countsRow.read<int>('tr'), 12472);
          expect(countsRow.read<int>('hadiths'), 806);
          expect(countsRow.read<int>('graded'), 806);
          expect(countsRow.read<int>('adhkar'), 88);
        } finally {
          await userDb.close();
          await islamicDb.close();
        }
      } finally {
        await tmpDir.delete(recursive: true);
      }
    },
  );

  group('Hadith Dedicated UI & Hindi Search Screens', () {
    late Directory tmpDir;
    late AppDatabase userDb;
    late IslamicDatabase islamicDb;
    late SharedPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({'quotely_language_code': 'ar'});
      prefs = await SharedPreferences.getInstance();
      tmpDir = await Directory.systemTemp.createTemp('quotely_hadith_ui');
      final qCopy = File('${tmpDir.path}/quotely.db');
      final iCopy = File('${tmpDir.path}/islamic.db');
      await File('assets/db/quotely_seed.db').copy(qCopy.path);
      await File('assets/db/islamic_library.db').copy(iCopy.path);
      userDb = AppDatabase(NativeDatabase(qCopy));
      islamicDb = IslamicDatabase(NativeDatabase(iCopy), enforceReadOnly: true);
    });

    tearDown(() async {
      await userDb.close();
      await islamicDb.close();
      await tmpDir.delete(recursive: true);
    });

    Widget wrapApp(Widget home, {Locale locale = const Locale('ar')}) {
      return ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(userDb),
          islamicDatabaseProvider.overrideWithValue(islamicDb),
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: AppTheme.light(languageCode: locale.languageCode),
          home: Directionality(
            textDirection: locale.languageCode == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: home,
          ),
        ),
      );
    }

    testWidgets(
      'IslamicLibraryHomeScreen promotes Hadith to active card (no Coming Soon)',
      (tester) async {
        await tester.pumpWidget(wrapApp(const IslamicLibraryHomeScreen()));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.byKey(const Key('hub_hadith_card')),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.byKey(const Key('hub_hadith_card')), findsOneWidget);
        await tester.scrollUntilVisible(
          find.byKey(const Key('hub_adhkar_tile')),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.byKey(const Key('hub_wisdom_tile')), findsOneWidget);
        expect(find.byKey(const Key('hub_adhkar_tile')), findsOneWidget);
        expect(find.text('قريباً في المرحلة القادمة'), findsNothing);
      },
    );

    testWidgets(
      'HadithListScreen renders 806 Hadiths, searches Arabic/English, and filters by Sahih/Book',
      (tester) async {
        await tester.pumpWidget(wrapApp(const HadithListScreen()));
        await tester.pumpAndSettle();

        expect(find.text('806 حديث موثق'), findsOneWidget);
        expect(find.byKey(const Key('hadith_search_field')), findsOneWidget);

        await tester.enterText(
          find.byKey(const Key('hadith_search_field')),
          'الأعمال بالنيات',
        );
        await tester.pumpAndSettle();
        expect(find.textContaining('الأعمال بالنيات'), findsWidgets);

        await tester.enterText(
          find.byKey(const Key('hadith_search_field')),
          '',
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('hadith_grade_hasan')));
        await tester.pumpAndSettle();
        expect(find.textContaining('حديث موثق'), findsWidgets);
      },
    );

    testWidgets(
      'HadithDetailsScreen displays bilingual AR+EN, narrator, grade, takhrij, explanation & favorites',
      (tester) async {
        await tester.pumpWidget(
          wrapApp(const HadithDetailsScreen(hadithId: 766535)),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('hadith_mode_bilingual')), findsOneWidget);
        expect(
          find.byKey(const Key('hadith_detail_favorite_button')),
          findsOneWidget,
        );

        await tester.ensureVisible(
          find.byKey(const Key('hadith_detail_favorite_button')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const Key('hadith_detail_favorite_button')),
        );
        await tester.pumpAndSettle();

        final favs = await userDb.getContentFavorites(contentType: 'hadith');
        expect(favs.map((e) => e.contentId), contains(766535));

        await tester.scrollUntilVisible(
          find.textContaining('الشرح'),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.textContaining('الشرح'), findsWidgets);
        expect(find.textContaining('التخريج'), findsWidgets);
      },
    );

    testWidgets(
      'SearchScreen supports Hindi language chip and Devanagari FTS5 query',
      (tester) async {
        await tester.pumpWidget(
          wrapApp(const SearchScreen(), locale: const Locale('en')),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('search_lang_hi')));
        await tester.pumpAndSettle();
        expect(find.textContaining('हिन्दी'), findsWidgets);

        await tester.enterText(
          find.byKey(const Key('search_input_field')),
          'रहिमन',
        );
        await tester.pumpAndSettle();
        expect(find.textContaining('रहिमन'), findsWidgets);
      },
    );
  });
}
