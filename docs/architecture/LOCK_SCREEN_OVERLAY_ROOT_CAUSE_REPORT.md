# Quotely — Lock Screen Overlay Root Cause & Fix Report

**Date:** 2026-12-12  
**Device:** `R5CWC4KJJ2F` (`SM_S928B`, Samsung Galaxy S24 Ultra)  
**APK:** `releases/quotely-v1.0.0+1-release-signed.apk` (`SHA-256: A4E684F018D22BAD1820C1AE7023D0D8EB93835222D20CC36A652C294F34C57C`)

## 1. Root Cause Identified
1. **Background `startService()` Restriction (Android 8.0+ / API 26+):** `LockScreenQuoteReceiver.onReceive()` previously called `context.startService(Intent(context, LockScreenOverlayService::class.java))`. On Android 8+ / One UI, invoking `startService()` when the app is not in the foreground throws `IllegalStateException: Not allowed to start service Intent ...: app is in background`.
2. **Activity-Scoped Dynamic Receiver Lifecycle:** `MainActivity.kt` previously registered `ACTION_USER_PRESENT` inside `MainActivity` and unregistered it in `onDestroy()`, meaning once `MainActivity` was destroyed (even while the process remained alive), dynamic `ACTION_USER_PRESENT` delivery stopped.

## 2. Files Modified / Added
- Added `android/app/src/main/kotlin/com/quotely/quotely/QuotelyApplication.kt` (process-wide dynamic `ACTION_USER_PRESENT` registration with `QUOTELY_LOCK_OVERLAY` logging).
- Updated `android/app/src/main/AndroidManifest.xml` (`android:name=".QuotelyApplication"`).
- Updated `android/app/src/main/kotlin/com/quotely/quotely/LockScreenQuoteReceiver.kt` (`QUOTELY_LOCK_OVERLAY` diagnostic logging + direct `LockScreenOverlayManager.show(appCtx)` call).
- Updated `android/app/src/main/kotlin/com/quotely/quotely/LockScreenOverlayService.kt` (`LockScreenOverlayManager` using `applicationContext` `WindowManager.addView()` with `TYPE_APPLICATION_OVERLAY`, call-state guard, SQLite offline read, and auto-dismiss logging).
- Cleaned duplicate receiver registration from `android/app/src/main/kotlin/com/quotely/quotely/MainActivity.kt`.

## 3. Verified Live Evidence on `R5CWC4KJJ2F` (PASS)
- `appops get com.quotely.quotely SYSTEM_ALERT_WINDOW` -> `SYSTEM_ALERT_WINDOW: allow`.
- Root Cause #3 discovered via live `logcat`: `RECEIVER_NOT_EXPORTED` + `android:exported="false"` blocked Android 14+/One UI from delivering system `ACTION_USER_PRESENT`. Changed to `RECEIVER_EXPORTED` (`QuotelyApplication.kt`) and `android:exported="true"` (`AndroidManifest.xml`), rebuilt (`SHA-256: BA697CB094C388ADACD7E93FD00A3A350286EA59DDE89DE9470ABA5A7802CE24`), and verified live:
  - `06:57:51.144`: `onReceive action=android.intent.action.USER_PRESENT`
  - `06:57:51.161`: `pickRandomQuote selected id=103 author=مارك توين`
  - `06:57:51.184`: `WindowManager.addView SUCCEEDED quoteId=103 lang=ar durationSec=10` (**PASS — automatic centered card on unlock**)
  - `06:57:53.784`: `Overlay dismissed reason=close_button` (**PASS — close button**)
  - `06:57:56.448`: `onReceive action=android.intent.action.USER_PRESENT` -> `Skipped: cooldown active (5s < 3600s)` (**PASS — cooldown enforcement**)

## 4. Known Android / Samsung One UI System Limitations
- If the user **Force Stops** the app or **reboots** the phone without reopening Quotely, Android/One UI stops process-wide dynamic receivers until the app process is started again.
- When `SYSTEM_ALERT_WINDOW` is revoked or an active phone call (`MODE_IN_CALL` / `MODE_IN_COMMUNICATION` / `MODE_RINGTONE`) is detected, the overlay intentionally suppresses display.
