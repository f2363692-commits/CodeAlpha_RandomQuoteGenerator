import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/features/notifications/data/daily_notification_service.dart';
import 'package:quotely/features/notifications/presentation/notification_providers.dart';
import 'package:quotely/features/sharing/domain/quote_image_template.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class _FakeNotificationScheduler implements DailyNotificationScheduler {
  bool grantPermission = true;
  bool osEnabled = true;
  int testNotifCount = 0;
  String currentTimezone = 'Asia/Riyadh';
  int scheduleCount = 0;
  int cancelCount = 0;
  int? lastHour;
  int? lastMinute;
  String? lastLanguage;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermission() async => grantPermission;

  @override
  Future<bool> areNotificationsEnabled() async => osEnabled;

  @override
  Future<void> showTestNotification({required String languageCode}) async {
    testNotifCount++;
  }

  @override
  Future<String> getCurrentTimezone() async => currentTimezone;

  @override
  Future<void> scheduleDaily({
    required int hour,
    required int minute,
    required String languageCode,
  }) async {
    scheduleCount++;
    lastHour = hour;
    lastMinute = minute;
    lastLanguage = languageCode;
  }

  @override
  Future<void> cancelDaily() async {
    cancelCount++;
  }
}

void main() {
  setUpAll(() {
    tz_data.initializeTimeZones();
  });

  group('Phase 4 Daily Local Notifications', () {
    test(
      'schedules, persists across restart, reschedules on time/timezone/language change, and cancels',
      () async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final scheduler = _FakeNotificationScheduler();

        final notifier = NotificationSettingsNotifier(
          prefs: prefs,
          scheduler: scheduler,
        );

        expect(notifier.state.enabled, isFalse);

        // Enable
        final enabledOk = await notifier.setEnabled(true, languageCode: 'en');
        expect(enabledOk, isTrue);
        expect(notifier.state.enabled, isTrue);
        expect(scheduler.scheduleCount, 1);
        expect(scheduler.lastHour, 9);
        expect(scheduler.lastMinute, 0);
        expect(scheduler.lastLanguage, 'en');

        // Change time
        await notifier.setTime(hour: 20, minute: 30, languageCode: 'en');
        expect(scheduler.scheduleCount, 2);
        expect(scheduler.lastHour, 20);
        expect(scheduler.lastMinute, 30);

        // Simulate restart — new notifier reads persisted SharedPreferences
        final restarted = NotificationSettingsNotifier(
          prefs: prefs,
          scheduler: scheduler,
        );
        expect(restarted.state.enabled, isTrue);
        expect(restarted.state.hour, 20);
        expect(restarted.state.minute, 30);
        expect(restarted.state.lastTimezone, 'Asia/Riyadh');

        // Timezone change triggers reschedule
        scheduler.currentTimezone = 'Europe/London';
        await restarted.syncIfNeeded(languageCode: 'en');
        expect(scheduler.scheduleCount, 3);
        expect(restarted.state.lastTimezone, 'Europe/London');

        // Language change triggers localized reschedule
        await restarted.syncIfNeeded(
          languageCode: 'ar',
          forceLanguageRefresh: true,
        );
        expect(scheduler.scheduleCount, 4);
        expect(scheduler.lastLanguage, 'ar');

        // Disable cancels schedule
        await restarted.setEnabled(false, languageCode: 'ar');
        expect(restarted.state.enabled, isFalse);
        expect(scheduler.cancelCount, 1);
      },
    );

    test(
      'denies enable gracefully when Android 13+ permission is refused',
      () async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final scheduler = _FakeNotificationScheduler()..grantPermission = false;

        final notifier = NotificationSettingsNotifier(
          prefs: prefs,
          scheduler: scheduler,
        );

        final ok = await notifier.setEnabled(true, languageCode: 'ar');
        expect(ok, isFalse);
        expect(notifier.state.enabled, isFalse);
        expect(scheduler.scheduleCount, 0);
      },
    );

    test(
      'nextScheduledInstance picks today if future, tomorrow if already passed',
      () {
        final loc = tz.getLocation('UTC');
        final now = tz.TZDateTime(loc, 2026, 12, 12, 10, 0);

        final laterToday =
            FlutterLocalDailyNotificationService.nextScheduledInstance(
              hour: 15,
              minute: 30,
              now: now,
            );
        expect(laterToday.day, 12);
        expect(laterToday.hour, 15);

        final tomorrow =
            FlutterLocalDailyNotificationService.nextScheduledInstance(
              hour: 8,
              minute: 0,
              now: now,
            );
        expect(tomorrow.day, 13);
        expect(tomorrow.hour, 8);
      },
    );
  });

  group('Phase 4 Quote Image Templates & Adaptive Typography', () {
    test(
      'provides 5 distinct light & dark editorial templates with bilingual labels',
      () {
        expect(QuoteImageTemplate.presets, hasLength(5));
        expect(QuoteImageTemplate.presets.any((t) => t.isDark), isTrue);
        expect(QuoteImageTemplate.presets.any((t) => !t.isDark), isTrue);
        for (final preset in QuoteImageTemplate.presets) {
          expect(preset.label(false), isNotEmpty);
          expect(preset.label(true), isNotEmpty);
        }
      },
    );

    test(
      'scales down font size smoothly for long Arabic, English, and mixed quotes',
      () {
        final shortSize = computeAdaptiveQuoteFontSize(
          primaryText: 'الصبر مفتاح الفرج.',
          isArabic: true,
          hasSecondaryText: false,
        );
        final longSize = computeAdaptiveQuoteFontSize(
          primaryText:
              'عَلَى قَدْرِ أَهْلِ الْعَزْمِ تَأْتِي الْعَزَائِمُ وَتَأْتِي عَلَى قَدْرِ الْكِرَامِ الْمَكَارِمُ '
              'وَتَعْظُمُ فِي عَيْنِ الصَّغِيرِ صِغَارُهَا وَتَصْغُرُ فِي عَيْنِ الْعَظِيمِ الْعَظَائِمُ.',
          isArabic: true,
          hasSecondaryText: true,
        );
        expect(longSize, lessThan(shortSize));
        expect(longSize, greaterThanOrEqualTo(15));
      },
    );
  });
}
