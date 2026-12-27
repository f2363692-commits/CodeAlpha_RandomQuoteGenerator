# Quotely v13 — Physical Device Validation Report

**Date:** 2026-12-12  
**Project:** `E:\CodeAlpha_RandomQuoteGenerator`  
**Connected Device:** `R5CWC4KJJ2F` (`model:SM_S928B`, Samsung Galaxy S24 Ultra, Android API 35)  
**APK Path:** `releases/quotely-v1.0.0+1-release-signed.apk` (`73.3MB`)  
**SHA-256:** `445D486242FBAB1D02A5D03499752EC25966A14DEB0A393D13777586681669FA`

## 1. Device Connection & Installation (Preserving Data)
- `adb devices -l`: detected `R5CWC4KJJ2F` (`device`, `SM_S928B`).
- `apksigner verify --verbose`: `Verifies` / `Verified using v2 scheme (APK Signature Scheme v2): true`.
- `aapt2 dump badging`: `package: name='com.quotely.quotely' versionCode='1' versionName='1.0.0'`.
- `adb -s R5CWC4KJJ2F install -r releases\quotely-v1.0.0+1-release-signed.apk`: `Performing Streamed Install` -> `Success` (no uninstall, all user data preserved).

## 2. Live Functional & Visual Verification
- **Launch & Logcat:** App launched cleanly (`Events injected: 1`) with `0` `Unhandled Exception` or `FATAL` errors.
- **Database Upgrade (`v13`):** Home header confirmed `Offline Library • 3661 Curated Quotes` (exact v13 English eligible count).
- **Home (`01_home.png`):** Verified Dark Mode rendering, *Sayd al-Khatir* Arabic text, `Verified Primary Source` badge, Favorite / Copy / Image / Share buttons, `More Content`, and 5-tab navigation.
- **Discover Categories (`02b_discover_categories.png`):** Verified dynamic counts across hierarchical categories (`Love & Relationships 545`, `Patience 56`, `Ethics & Virtue 177`, `Happiness 172`, `Science 231`, `Poetry 81`, `History 40`, `Motivation 426`, `Leadership 254`).
  - **Visual Issue Caught & Fixed:** Category titles `"Love & Relatio..."` and `"Reflection & S..."` truncated at `maxLines: 1`. Updated `lib/features/discover/presentation/discover_screen.dart` to `maxLines: 2` and `childAspectRatio: 1.22`, rebuilt APK, re-ran `97/97` tests + `flutter analyze` (`No issues found!`), and re-installed on `R5CWC4KJJ2F`.
- **Search (`04_search.png`):** Verified Arabic + `Friendship` filter (`19 results`), `Verified Editorial` badge, and clean Arabic RTL rendering.

## 3. Lock Screen Quote Receiver Verification & System Constraints
- **ADB Broadcast Test:** `adb shell am broadcast -a android.intent.action.USER_PRESENT` returned `SecurityException: Permission Denial: not allowed to send broadcast android.intent.action.USER_PRESENT from pid=5490, uid=2000` because `USER_PRESENT` is an Android protected system broadcast that cannot be injected via ADB shell.
- **What Is Verified:**
  - `LockScreenQuoteNotifier` unit tests (`design_system_and_lock_screen_test.dart`) pass (`enabled = false` by default, cooldown/language/content-type persistence).
  - `LockScreenQuoteReceiver.kt` + `MainActivity.kt` compile and register cleanly in `assembleRelease` without crashes.
- **What Requires Manual Physical Interaction:** Manual physical lock/unlock cycles across app open, background, swiped from Recents, force-stopped, post-reboot, and notifications disabled/re-enabled states cannot be simulated via ADB `am broadcast` due to Android's protected broadcast security boundary.
