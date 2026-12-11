# Quotely — Daily Local Notifications Report

- **Date:** 2026-12-12
- **Packages Resolved Offline:** `flutter_local_notifications: 19.5.0`, `timezone: 0.10.1`, `flutter_timezone: 5.0.0`
- **Files:**
  - `lib/features/notifications/domain/notification_settings.dart`
  - `lib/features/notifications/data/daily_notification_service.dart`
  - `lib/features/notifications/presentation/notification_providers.dart`
  - `android/app/src/main/AndroidManifest.xml` (`POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED`, `ScheduledNotificationReceiver`, `ScheduledNotificationBootReceiver`)
  - `android/app/build.gradle.kts` (`isCoreLibraryDesugaringEnabled = true`, `desugar_jdk_libs:2.1.4`)

---

## 1. Behavior & Safeguards

1. **Opt-In by Default:** Disabled (`enabled = false`) until explicitly toggled on by the user in Settings.
2. **Android 13+ Runtime Permission:** Requests `POST_NOTIFICATIONS` via `AndroidFlutterLocalNotificationsPlugin.requestNotificationsPermission()`. If denied, keeps notifications disabled and shows a clear localized SnackBar.
3. **Duplicate Prevention:** Uses a single constant ID (`kDailyQuoteNotificationId = 1001`) and explicitly cancels before scheduling (`zonedSchedule` with `DateTimeComponents.time` and `AndroidScheduleMode.inexactAllowWhileIdle`).
4. **Persistence Across Restarts:** Stores `enabled`, `hour`, `minute`, and `lastTimezone` in `SharedPreferences`.
5. **Timezone & Language Rescheduling:** On `AppLifecycleState.resumed` and on app language change (`ar` <-> `en`), `syncIfNeeded()` compares the device's current IANA timezone against `lastTimezone` and reschedules with localized Arabic/English title & body when needed.

---

## 2. Verification Status

- **Verified Automatically (`test/unit/phase4_notifications_and_image_test.dart` & `test/widget/phase4_screens_test.dart`):**
  - Enable, schedule, time update, restart persistence, timezone change reschedule, language change reschedule, cancel, and Android 13+ permission denial.
  - `nextScheduledInstance` boundary calculation (future today vs tomorrow).
- **NOT Yet Verified on Physical Android Device:** Real notification delivery and permission prompt on Android OS have **not** been executed on a physical phone yet and are not claimed as device-verified.
