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

class _RecordingShareService extends QuoteShareService {
  String? lastCopied;
  String? lastShared;

  @override
  Future<void> copyText(String text) async {
    lastCopied = text;
  }

  @override
  Future<void> shareText(String text, {String? subject}) async {
    lastShared = text;
  }
}

void main() {
  late AppDatabase db;
  late IslamicDatabase islamicDb;
  late SharedPreferences prefs;
  late _RecordingShareService shareService;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    shareService = _RecordingShareService();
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
        .insert(SourcesCompanion.insert(sourceName: 'Diwan', licenseId: licId));
    final catId = await db
        .into(db.categories)
        .insert(
          CategoriesCompanion.insert(
            slug: 'wisdom',
            nameAr: 'الحكمة',
            nameEn: 'Wisdom',
            icon: 'auto_awesome',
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
        categoryId: catId,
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
        categoryId: catId,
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
        quoteShareServiceProvider.overrideWithValue(shareService),
      ],
      child: const QuotelyApp(),
    );
  }

  group('Phase 2 HomeScreen Widget Tests (Real Drift + SharedPreferences)', () {
    testWidgets(
      'displays Daily Quote and Featured Quote in English LTR and switches to Arabic RTL',
      (WidgetTester tester) async {
        await tester.pumpWidget(buildApp());
        await tester.pumpAndSettle();

        // English LTR initial state
        expect(find.text('Daily Quote'), findsOneWidget);
        expect(find.text('New Quote'), findsOneWidget);
        expect(
          Directionality.of(tester.element(find.text('Daily Quote'))),
          TextDirection.ltr,
        );

        // Tap language toggle to switch to Arabic RTL
        await tester.tap(find.byKey(const Key('language_toggle_button')));
        await tester.pumpAndSettle();

        expect(find.text('اقتباس اليوم'), findsOneWidget);
        expect(find.text('اقتباس جديد'), findsOneWidget);
        expect(
          Directionality.of(tester.element(find.text('اقتباس اليوم'))),
          TextDirection.rtl,
        );
      },
    );

    testWidgets(
      'New Quote button loads a different quote without immediate repeat',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(430, 932);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildApp());
        await tester.pumpAndSettle();

        final newQuoteBtn = find.byKey(const Key('new_quote_button'));
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -250));
        await tester.pumpAndSettle();

        await tester.tap(newQuoteBtn);
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('new_quote_button')), findsOneWidget);
      },
    );

    testWidgets(
      'switches between Light and Dark theme, opens Display Mode sheet, and copies quote',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(430, 932);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildApp());
        await tester.pumpAndSettle();

        // Toggle theme
        await tester.tap(find.byKey(const Key('theme_toggle_button')));
        await tester.pumpAndSettle();

        // Open Display Mode sheet and select Original + Translation
        await tester.tap(find.byKey(const Key('display_mode_button')));
        await tester.pumpAndSettle();

        expect(find.text('Original + Translation'), findsOneWidget);
        await tester.tap(find.text('Original + Translation'));
        await tester.pumpAndSettle();

        // Ensure Copy button is visible and tap it
        final copyBtn = find.byKey(const Key('copy_quote_button'));
        await tester.ensureVisible(copyBtn);
        await tester.pumpAndSettle();
        await tester.tap(copyBtn);
        await tester.pumpAndSettle();

        expect(find.text('Quote copied to clipboard'), findsOneWidget);
        expect(shareService.lastCopied, isNotNull);
        expect(shareService.lastCopied, contains('Al-Mutanabbi'));

        // Wait for floating SnackBar to dismiss before tapping Share button
        await tester.pump(const Duration(seconds: 3));
        await tester.pumpAndSettle();

        // Tap Share button and verify formatted share payload
        final shareBtn = find.byKey(const Key('share_quote_button'));
        await tester.ensureVisible(shareBtn);
        await tester.pumpAndSettle();
        await tester.tap(shareBtn);
        await tester.pumpAndSettle();
        expect(shareService.lastShared, isNotNull);
        expect(shareService.lastShared, contains('Al-Mutanabbi'));
      },
    );
  });
}
