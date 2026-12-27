import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Scheduler contract for optional local Daily Quote notifications.
abstract class DailyNotificationScheduler {
  Future<void> initialize();
  Future<bool> requestPermission();
  Future<bool> areNotificationsEnabled() async => true;
  Future<String> getCurrentTimezone();
  Future<void> scheduleDaily({
    required int hour,
    required int minute,
    required String languageCode,
  });
  Future<void> showTestNotification({required String languageCode}) async {}
  Future<void> cancelDaily();
}

/// Offline `flutter_local_notifications` implementation for Android (including
/// Android 13+ runtime permission) with timezone-aware scheduling and a single
/// fixed notification ID to prevent duplicate reminders.
class FlutterLocalDailyNotificationService
    implements DailyNotificationScheduler {
  FlutterLocalDailyNotificationService({
    FlutterLocalNotificationsPlugin? plugin,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const int kDailyQuoteNotificationId = 1001;
  static const String kChannelId = 'quotely_daily_quote';

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    if (_initialized) return;
    tz_data.initializeTimeZones();
    await _syncLocalTimezone();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    if (Platform.isAndroid) {
      await _plugin.initialize(initSettings);
    }
    _initialized = true;
  }

  @override
  Future<String> getCurrentTimezone() async {
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      return info.identifier;
    } catch (_) {
      return 'UTC';
    }
  }

  Future<void> _syncLocalTimezone() async {
    final tzName = await getCurrentTimezone();
    try {
      tz.setLocalLocation(tz.getLocation(tzName));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }
  }

  @override
  Future<bool> areNotificationsEnabled() async {
    await initialize();
    if (!Platform.isAndroid) return true;
    final androidImpl = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidImpl == null) return true;
    return (await androidImpl.areNotificationsEnabled()) ?? true;
  }

  @override
  Future<bool> requestPermission() async {
    await initialize();
    if (!Platform.isAndroid) return true;
    final androidImpl = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidImpl == null) return true;
    final granted = await androidImpl.requestNotificationsPermission();
    if (granted != null) return granted;
    return (await androidImpl.areNotificationsEnabled()) ?? false;
  }

  /// Computes the next local [tz.TZDateTime] occurrence of [hour]:[minute].
  static tz.TZDateTime nextScheduledInstance({
    required int hour,
    required int minute,
    required tz.TZDateTime now,
  }) {
    var scheduled = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  @override
  Future<void> scheduleDaily({
    required int hour,
    required int minute,
    required String languageCode,
  }) async {
    await initialize();
    await _syncLocalTimezone();
    if (!Platform.isAndroid) return;

    // Cancel any previous daily schedule first to prevent duplicates.
    await _plugin.cancel(kDailyQuoteNotificationId);

    final isArabic = languageCode == 'ar';
    final title = isArabic
        ? 'اقتباس اليوم — Quotely'
        : 'Your Daily Quote — Quotely';
    final body = isArabic
        ? 'افتح Quotely لقراءة حكمة اليوم المختارة.'
        : 'Open Quotely to read today’s curated quotation.';

    final androidDetails = AndroidNotificationDetails(
      kChannelId,
      isArabic ? 'اقتباس اليوم' : 'Daily Quote',
      channelDescription: isArabic
          ? 'تذكير يومي اختياري لقراءة اقتباس اليوم'
          : 'Optional daily reminder to read your Daily Quote',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );

    final nextTime = nextScheduledInstance(
      hour: hour,
      minute: minute,
      now: tz.TZDateTime.now(tz.local),
    );

    await _plugin.zonedSchedule(
      kDailyQuoteNotificationId,
      title,
      body,
      nextTime,
      NotificationDetails(android: androidDetails),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  @override
  Future<void> showTestNotification({required String languageCode}) async {
    await initialize();
    if (!Platform.isAndroid) return;
    final isArabic = languageCode == 'ar';
    final androidDetails = AndroidNotificationDetails(
      kChannelId,
      isArabic ? 'اقتباس اليوم' : 'Daily Quote',
      channelDescription: isArabic
          ? 'تذكير يومي اختياري لقراءة اقتباس اليوم'
          : 'Optional daily reminder to read your Daily Quote',
      importance: Importance.high,
      priority: Priority.high,
    );
    await _plugin.show(
      kDailyQuoteNotificationId + 1,
      isArabic ? 'إشعار تجريبي — Quotely' : 'Test Notification — Quotely',
      isArabic
          ? 'تم التحقق من عمل الإشعارات المحلية بنجاح.'
          : 'Local daily quote notifications are working.',
      NotificationDetails(android: androidDetails),
    );
  }

  @override
  Future<void> cancelDaily() async {
    await initialize();
    if (!Platform.isAndroid) return;
    await _plugin.cancel(kDailyQuoteNotificationId);
  }
}
