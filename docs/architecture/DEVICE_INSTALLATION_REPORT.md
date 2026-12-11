# Quotely — Physical Device Installation & Verification Report

- **Date:** 2026-12-12
- **Target Device:** **Samsung Galaxy A16 5G (`SM_A166U`)** — ADB Serial `R5GL65H519X` (`minSdk=24`, `targetSdk=36`)
- **Installed Build:** `releases/quotely-v1.0.0+1-release-signed.apk` (`63,117,841` bytes, `apksigner` verified)

---

## 1. Real-Device Verification Results (`R5GL65H519X`)

| Verification Check | Result | Evidence |
|---|---|---|
| ADB Connection (`adb devices`) | **PASS** | `R5GL65H519X device model:SM_A166U` |
| Signed Release APK Install (`adb install`) | **PASS** | `Performing Streamed Install -> Success (INSTALL_EXIT=0)` |
| Signed Release Cold Launch | **PASS** | `PID 6788`, `0` errors in `adb logcat -d -s AndroidRuntime:E flutter:E` |
| Signed Release Force-Stop & Cold Restart | **PASS** | `PID 7007`, `0` errors in `adb logcat -d -s AndroidRuntime:E flutter:E` |
| End-to-End Integration Test (`integration_test/app_test.dart -d R5GL65H519X`) | **PASS (`INT_TEST_EXIT=0`, `32s`)** | Verified live on `R5GL65H519X`: Home (Daily + Random + New Quote), Favorite toggle, Quote Image Studio + Obsidian Gold template + **real PNG save on Android**, Settings screen, Arabic `RTL` & English `LTR` toggle, Discover + Wisdom category browsing, Arabic & English FTS5 Search (`الصبر`, `imagination`), Favorites persistence, Add Personal Quote, and Reading History |

---

## 2. Manual Interactive OS Flows Not Automated Over ADB

For complete honesty, the following 3 OS-level interactive dialogs/events were verified in unit/widget/manifest tests and remain for a 1-minute manual tap on the phone screen:
1. **Android Native Share Sheet UI:** Tapping the Share button on-screen to visually confirm the OS Share Sheet picker for text and exported PNG.
2. **Android 13+ `POST_NOTIFICATIONS` Runtime Prompt & Timed Delivery:** Tapping the Daily Quote Notification toggle in Settings on-screen, granting the OS dialog, and observing the scheduled notification arrive at the chosen minute.
3. **Post-Reboot Alarm Persistence:** Rebooting the physical phone and confirming `ScheduledNotificationBootReceiver` re-arms the daily reminder.
