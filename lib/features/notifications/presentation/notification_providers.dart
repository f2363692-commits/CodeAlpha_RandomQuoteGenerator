import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/features/notifications/data/daily_notification_service.dart';
import 'package:quotely/features/notifications/domain/notification_settings.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

final dailyNotificationSchedulerProvider = Provider<DailyNotificationScheduler>(
  (ref) => FlutterLocalDailyNotificationService(),
);

class NotificationSettingsNotifier extends StateNotifier<NotificationSettings> {
  NotificationSettingsNotifier({
    required SharedPreferences prefs,
    required DailyNotificationScheduler scheduler,
  }) : _prefs = prefs,
       _scheduler = scheduler,
       super(_load(prefs));

  final SharedPreferences _prefs;
  final DailyNotificationScheduler _scheduler;

  static const String _keyEnabled = 'quotely_notif_enabled';
  static const String _keyHour = 'quotely_notif_hour';
  static const String _keyMinute = 'quotely_notif_minute';
  static const String _keyTimezone = 'quotely_notif_timezone';

  static NotificationSettings _load(SharedPreferences prefs) {
    return NotificationSettings(
      enabled: prefs.getBool(_keyEnabled) ?? false,
      hour: prefs.getInt(_keyHour) ?? 9,
      minute: prefs.getInt(_keyMinute) ?? 0,
      lastTimezone: prefs.getString(_keyTimezone),
    );
  }

  /// Enables or disables daily notifications, requesting Android 13+ permission
  /// when enabling. Returns `false` if permission was denied.
  Future<bool> setEnabled(bool enabled, {required String languageCode}) async {
    if (enabled) {
      final granted = await _scheduler.requestPermission();
      if (!granted) {
        state = state.copyWith(enabled: false);
        await _prefs.setBool(_keyEnabled, false);
        return false;
      }

      final tzName = await _scheduler.getCurrentTimezone();
      await _scheduler.scheduleDaily(
        hour: state.hour,
        minute: state.minute,
        languageCode: languageCode,
      );
      state = state.copyWith(enabled: true, lastTimezone: tzName);
      await _prefs.setBool(_keyEnabled, true);
      await _prefs.setString(_keyTimezone, tzName);
      return true;
    } else {
      await _scheduler.cancelDaily();
      state = state.copyWith(enabled: false);
      await _prefs.setBool(_keyEnabled, false);
      return true;
    }
  }

  /// Updates the reminder time and reschedules if currently enabled.
  Future<void> setTime({
    required int hour,
    required int minute,
    required String languageCode,
  }) async {
    final tzName = await _scheduler.getCurrentTimezone();
    state = state.copyWith(hour: hour, minute: minute, lastTimezone: tzName);
    await _prefs.setInt(_keyHour, hour);
    await _prefs.setInt(_keyMinute, minute);
    await _prefs.setString(_keyTimezone, tzName);

    if (state.enabled) {
      await _scheduler.scheduleDaily(
        hour: hour,
        minute: minute,
        languageCode: languageCode,
      );
    }
  }

  /// Reschedules the daily notification if enabled and either timezone or
  /// language changed, or disables cleanly if OS permission was revoked.
  Future<void> syncIfNeeded({
    required String languageCode,
    bool forceLanguageRefresh = false,
  }) async {
    if (!state.enabled) return;
    final allowed = await _scheduler.areNotificationsEnabled();
    if (!allowed) {
      await _scheduler.cancelDaily();
      state = state.copyWith(enabled: false);
      await _prefs.setBool(_keyEnabled, false);
      return;
    }
    final currentTz = await _scheduler.getCurrentTimezone();
    if (forceLanguageRefresh || currentTz != state.lastTimezone) {
      await _scheduler.scheduleDaily(
        hour: state.hour,
        minute: state.minute,
        languageCode: languageCode,
      );
      state = state.copyWith(lastTimezone: currentTz);
      await _prefs.setString(_keyTimezone, currentTz);
    }
  }

  /// Sends an immediate local test notification if permission is granted.
  Future<bool> sendTestNotification({required String languageCode}) async {
    final granted = await _scheduler.requestPermission();
    if (!granted) return false;
    await _scheduler.showTestNotification(languageCode: languageCode);
    return true;
  }
}

final notificationSettingsProvider =
    StateNotifierProvider<NotificationSettingsNotifier, NotificationSettings>((
      ref,
    ) {
      final notifier = NotificationSettingsNotifier(
        prefs: ref.watch(sharedPreferencesProvider),
        scheduler: ref.watch(dailyNotificationSchedulerProvider),
      );

      ref.listen<String>(appSettingsProvider.select((s) => s.languageCode), (
        previous,
        next,
      ) {
        if (previous != next) {
          notifier.syncIfNeeded(languageCode: next, forceLanguageRefresh: true);
        }
      });

      return notifier;
    });
