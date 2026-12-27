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
import 'package:shared_preferences/shared_preferences.dart';

class _NoopShareService extends QuoteShareService {
  @override
  Future<void> copyText(String text) async {}

  @override
  Future<void> shareText(String text, {String? subject}) async {}
}

void main() {
  late AppDatabase db;
  late IslamicDatabase islamicDb;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    db = AppDatabase(NativeDatabase.memory());
    islamicDb = IslamicDatabase(NativeDatabase.memory());

    final licId = await db
        .into(db.licenses)
        .insert(
          LicensesCompanion.insert(
            code: 'public_domain',
            name: 'Public Domain',
          ),
        );
    final srcId = await db
        .into(db.sources)
        .insert(
          SourcesCompanion.insert(
            sourceName: 'Diwan al-Mutanabbi',
            sourceNameAr: const Value('ديوان أبي الطيب المتنبي'),
            licenseId: licId,
          ),
        );
    final wisdomId = await db
        .into(db.categories)
        .insert(
          CategoriesCompanion.insert(
            slug: 'wisdom',
            nameAr: 'الحكمة',
            nameEn: 'Wisdom',
            icon: 'auto_awesome',
            sortOrder: const Value(4),
          ),
        );
    final authorId = await db
        .into(db.authors)
        .insert(
          AuthorsCompanion.insert(
            nameAr: 'أبو الطيب المتنبي',
            nameEn: 'Al-Mutanabbi',
          ),
        );

    await db.insertQuoteWithSearch(
      QuotesCompanion.insert(
        originalText: 'الصَّبْرُ مِفْتَاحُ الْفَرَجِ.',
        originalLanguage: 'ar',
        englishTranslation: const Value('Patience is the key to relief.'),
        authorId: authorId,
        categoryId: wisdomId,
        sourceId: Value(srcId),
        attributionStatus: const Value('verified'),
        licenseId: licId,
      ),
    );
    await db.insertQuoteWithSearch(
      QuotesCompanion.insert(
        originalText: 'Knowledge itself is power.',
        originalLanguage: 'en',
        arabicTranslation: const Value('المعرفة بحد ذاتها قوة.'),
        authorId: authorId,
        categoryId: wisdomId,
        sourceId: Value(srcId),
        attributionStatus: const Value('verified'),
        licenseId: licId,
      ),
    );
  });

  tearDown(() async {
    await islamicDb.close();
    await db.close();
  });

  Widget buildApp() {
    return ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        appDatabaseProvider.overrideWithValue(db),
        islamicDatabaseProvider.overrideWithValue(islamicDb),
        quoteShareServiceProvider.overrideWithValue(_NoopShareService()),
      ],
      child: const QuotelyApp(),
    );
  }

  group('Phase 3 Full Navigation & Feature Flows (Widget Tests)', () {
    testWidgets('Discover -> Category browsing & FTS5 Search flow', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(buildApp());
      await tester.pumpAndSettle();

      // 1) Navigate to Discover tab
      await tester.tap(find.text('Discover'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('category_card_wisdom')), findsOneWidget);

      // Tap Wisdom category card
      await tester.tap(find.byKey(const Key('category_card_wisdom')));
      await tester.pumpAndSettle();

      expect(find.text('Knowledge itself is power.'), findsOneWidget);

      // Go back from category screen
      await tester.pageBack();
      await tester.pumpAndSettle();

      // 2) Navigate to Search tab and search using FTS5
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('search_input_field')),
        'Knowledge',
      );
      await tester.pumpAndSettle();

      expect(find.text('Knowledge itself is power.'), findsOneWidget);
      expect(find.text('1 results'), findsOneWidget);
    });

    testWidgets(
      'Favorites toggle from Home & Library (Add Personal Quote + History clear)',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(430, 932);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildApp());
        await tester.pumpAndSettle();

        // 1) Favorite current quote from Home
        final favBtn = find.byKey(const Key('favorite_quote_button'));
        await tester.ensureVisible(favBtn);
        await tester.pumpAndSettle();
        await tester.tap(favBtn);
        await tester.pumpAndSettle();

        // 2) Navigate to Favorites tab and confirm it is persisted
        await tester.tap(find.text('Favorites'));
        await tester.pumpAndSettle();
        expect(find.text('No saved quotations yet'), findsNothing);

        // 3) Navigate to Library tab -> My Quotes -> Add Personal Quote
        await tester.tap(find.text('Library'));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('fab_add_user_quote')));
        await tester.pumpAndSettle();

        // Try saving blank text -> validation error shown
        await tester.tap(find.byKey(const Key('user_quote_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Please enter the quotation text.'), findsOneWidget);

        // Enter valid personal quote and save
        await tester.enterText(
          find.byKey(const Key('user_quote_text_field')),
          'Discipline turns vision into reality.',
        );
        await tester.tap(find.byKey(const Key('user_quote_save_button')));
        await tester.pumpAndSettle();

        expect(
          find.text('Discipline turns vision into reality.'),
          findsOneWidget,
        );
        expect(find.text('Personal Note'), findsOneWidget);

        // 4) Switch to History segment and clear history
        await tester.tap(find.text('History'));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('clear_history_button')), findsOneWidget);

        await tester.tap(find.byKey(const Key('clear_history_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Clear History').last);
        await tester.pumpAndSettle();

        expect(find.text('No reading history yet'), findsOneWidget);
      },
    );
  });
}
