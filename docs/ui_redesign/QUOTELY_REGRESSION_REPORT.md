# Quotely — Functional Regression Report

**Date:** 2026-12-12  
**Commands Executed:**
1. `dart format lib test` — Exit code `0` (all 110 files formatted cleanly).
2. `flutter analyze --no-pub` — Exit code `0` (`No issues found!`).
3. `flutter test --no-pub` — Exit code `0` (**98 / 98 tests passed**, up from 97/97 baseline).
4. `flutter build apk --release --no-pub` — Exit code `0` (`73.5MB`).
5. `apksigner verify --verbose releases/quotely-v1.0.0+1-release-signed.apk` — Exit code `0` (`Verified using v2 scheme: true`, `Number of signers: 1`).
6. `adb -s R5CWC4KJJ2F install -r releases/quotely-v1.0.0+1-release-signed.apk` — `Success` (user data preserved).

## Regression Caught & Resolved During Implementation
- **Caught:** `test/widget/islamic_phase3_ui_test.dart` failed when `tabletBreakpoint` was initially set to `760dp` because Flutter's default `WidgetTester` viewport (`800x600`) switched to `NavigationRail` instead of `NavigationBar`.
- **Fixed:** Aligned `QuotelySpacing.tabletBreakpoint = 840` to Material 3's official Expanded Window Size Class (`>= 840dp`). Re-running the full suite confirmed **98 / 98 passing**.

## Verified Functional Coverage
- Random & Daily Quote generation, 7-section Unified Discovery, FTS5 AR/EN/HI search, 19 hierarchical categories, Favorites, History, Personal User Quotes CRUD, Local JSON/CSV import, Quran/Tafsir/Hadith read-only DB, Theme & Language switching, Lock Screen Overlay settings persistence, and Reduced-Motion compliance.
