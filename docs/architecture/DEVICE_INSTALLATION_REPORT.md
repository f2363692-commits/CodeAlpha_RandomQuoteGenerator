# Quotely — Physical Device Installation & Verification Report

- **Date:** 2026-12-12
- **Device Detection History:**
  - Initial `flutter devices` detected: `SM S928B (mobile) • R5CWC4KJJ2F • android-arm64 • Android 17 (API 37)`.
  - Subsequent `flutter devices` and `integration_test` attempt: device `R5CWC4KJJ2F` was **disconnected** (only `Windows`, `Chrome`, and `Edge` remained visible).

---

## 1. Honest Installation & Runtime Status

- **Installed Signed Release APK on Phone:** **NOT COMPLETED**
- **Two Concrete External Blockers:**
  1. **Release Signing Keystore Not Yet Created:** Per strict security governance, no debug signing key was used and no keystore password was invented. Android Package Manager cannot install an unsigned APK (`app-release-unsigned.apk`).
  2. **Phone Disconnected:** `SM S928B` (`R5CWC4KJJ2F`) disconnected before device testing could begin.

---

## 2. Exact Steps to Complete Real-Device Verification

Once you are ready at your machine:
1. Reconnect your Samsung Galaxy S24 Ultra (`SM S928B`) via USB with USB Debugging unlocked and confirm `flutter devices` shows `R5CWC4KJJ2F`.
2. Run `.\tool\create_release_keystore.ps1` in PowerShell to privately enter your Release Keystore password (outside chat and outside Git).
3. Build, verify signature, and install the **signed Release APK**:
   ```powershell
   flutter build apk --release --no-pub
   & "E:\Android\Sdk\build-tools\36.1.0\apksigner.bat" verify --verbose build\app\outputs\flutter-apk\app-release.apk
   adb -s R5CWC4KJJ2F install -r build\app\outputs\flutter-apk\app-release.apk
   ```
4. Execute the live checklist on the phone (all 5 tabs, AR/EN RTL/LTR, Search, Favorites, History, Personal Quotes, Daily Quote restart persistence, Copy & Android Share Sheet, Quote Image Studio save/share, and Daily Notification permission & schedule).
