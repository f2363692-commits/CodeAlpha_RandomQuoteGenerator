import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/notifications/data/daily_notification_service.dart';
import 'package:quotely/features/notifications/presentation/notification_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/settings/presentation/settings_screen.dart';
import 'package:quotely/features/sharing/data/quote_image_exporter.dart';
import 'package:quotely/features/sharing/presentation/quote_image_generator_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeImageExporter extends QuoteImageExporter {
  int captureCalls = 0;
  int saveCalls = 0;
  int shareCalls = 0;

  @override
  Future<Uint8List> capturePngBytes(
    GlobalKey boundaryKey, {
    double pixelRatio = 3.0,
  }) async {
    captureCalls++;
    return Uint8List.fromList([137, 80, 78, 71]);
  }

  @override
  Future<File> savePngLocally(
    Uint8List pngBytes, {
    required int quoteId,
  }) async {
    saveCalls++;
    return File('quotely_test_$quoteId.png');
  }

  @override
  Future<void> shareImageFile(
    File imageFile, {
    String? caption,
    String? subject,
  }) async {
    shareCalls++;
  }
}

class _StubScheduler implements DailyNotificationScheduler {
  bool granted = true;
  int scheduled = 0;
  int cancelled = 0;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermission() async => granted;

  @override
  Future<bool> areNotificationsEnabled() async => granted;

  @override
  Future<void> showTestNotification({required String languageCode}) async {}

  @override
  Future<String> getCurrentTimezone() async => 'UTC';

  @override
  Future<void> scheduleDaily({
    required int hour,
    required int minute,
    required String languageCode,
  }) async {
    scheduled++;
  }

  @override
  Future<void> cancelDaily() async {
    cancelled++;
  }
}

void main() {
  group('Phase 4 QuoteImageGeneratorScreen & SettingsScreen Widget Tests', () {
    testWidgets(
      'renders long mixed Arabic+English quote without overflow and exports image',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(430, 932);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final exporter = _FakeImageExporter();

        const longMixed = ResolvedQuoteDisplay(
          quoteId: 99,
          primaryText:
              'عَلَى قَدْرِ أَهْلِ الْعَزْمِ تَأْتِي الْعَزَائِمُ، وَتَأْتِي عَلَى قَدْرِ الْكِرَامِ الْمَكَارِمُ، '
              'وَتَعْظُمُ فِي عَيْنِ الصَّغِيرِ صِغَارُهَا وَتَصْغُرُ فِي عَيْنِ الْعَظِيمِ الْعَظَائِمُ.',
          primaryLanguage: 'ar',
          secondaryText:
              'Resolutions come in proportion to the stature of the resolute, and noble deeds in proportion to the noble.',
          secondaryLanguage: 'en',
          authorName: 'أبو الطيب المتنبي',
          categoryName: 'الحكمة',
          attributionStatus: 'verified',
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              quoteImageExporterProvider.overrideWithValue(exporter),
            ],
            child: const MaterialApp(
              locale: Locale('ar'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: QuoteImageGeneratorScreen(resolved: longMixed),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Switch template to Obsidian Gold
        await tester.tap(find.byKey(const Key('template_obsidian_gold')));
        await tester.pumpAndSettle();

        // Save image
        final saveBtn = find.byKey(const Key('save_quote_image_button'));
        await tester.ensureVisible(saveBtn);
        await tester.pumpAndSettle();
        await tester.tap(saveBtn);
        await tester.pumpAndSettle();

        expect(exporter.captureCalls, 1);
        expect(exporter.saveCalls, 1);
        expect(find.text('تم حفظ صورة الاقتباس محلياً'), findsOneWidget);

        // Share image
        final shareBtn = find.byKey(const Key('share_quote_image_button'));
        await tester.tap(shareBtn);
        await tester.pumpAndSettle();
        expect(exporter.shareCalls, 1);
      },
    );

    testWidgets(
      'SettingsScreen toggles daily notifications and displays About/Privacy',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(430, 932);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final scheduler = _StubScheduler();

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              dailyNotificationSchedulerProvider.overrideWithValue(scheduler),
            ],
            child: const MaterialApp(
              locale: Locale('en'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: SettingsScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final toggle = find.byKey(const Key('daily_notification_switch'));
        await tester.ensureVisible(toggle);
        await tester.pumpAndSettle();
        await tester.tap(toggle);
        await tester.pumpAndSettle();
        expect(scheduler.scheduled, 1);

        await tester.tap(toggle);
        await tester.pumpAndSettle();
        expect(scheduler.cancelled, 1);
      },
    );

    testWidgets(
      'QuoteImageExporter.capturePngBytes renders real PNG bytes from RepaintBoundary',
      (WidgetTester tester) async {
        final key = GlobalKey();
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Center(
                child: RepaintBoundary(
                  key: key,
                  child: Container(
                    width: 240,
                    height: 240,
                    color: const Color(0xFF1F3A3D),
                    alignment: Alignment.center,
                    child: const Text(
                      'الصبر مفتاح الفرج',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        const exporter = QuoteImageExporter();
        final bytes = await tester.runAsync(
          () => exporter.capturePngBytes(key, pixelRatio: 1.0),
        );
        expect(bytes, isNotNull);
        expect(bytes!.length, greaterThan(100));
        // Verify PNG magic signature: 89 50 4E 47
        expect(bytes.sublist(0, 4), [137, 80, 78, 71]);
      },
    );
  });
}
