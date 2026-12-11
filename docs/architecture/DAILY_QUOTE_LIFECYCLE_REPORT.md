# Quotely — Daily Quote Lifecycle Report (Stage 3 Remediation)

- **Date:** 2026-12-11
- **Files Updated:**
  - `lib/features/home/presentation/home_controller.dart`
  - `lib/features/home/presentation/home_screen.dart`
- **Tests Added:**
  - `test/unit/home_controller_lifecycle_test.dart` (real SQLite + `SharedPreferences`)

---

## 1. Lifecycle Enhancement Implemented

`HomeScreen` was upgraded to a `ConsumerStatefulWidget` implementing `WidgetsBindingObserver`:
- Registers observer in `initState()` and removes it in `dispose()`.
- On `AppLifecycleState.resumed`, invokes `homeControllerProvider.notifier.refreshDailyQuoteIfNeeded()`.

In `HomeController`:
- Tracks `_lastDailyLocalDate` (`YYYY-MM-DD`, computed from local time via `QuoteSelectionService.formatLocalDate`).
- On `refreshDailyQuoteIfNeeded({DateTime? now})`:
  - **Same local calendar day:** returns immediately without re-selecting or altering the Daily Quote — even if new quotations were inserted into SQLite mid-day.
  - **New local calendar day (midnight rollover or timezone crossing calendar date):** calls `QuoteSelectionService.getDailyQuote(...)` for the new local date, updates persisted `(localDate, quoteId)` in `SharedPreferences`, and refreshes UI state cleanly.

---

## 2. Verified Scenarios vs. Known Offline Limitations

| Scenario | Behavior | Verification |
|---|---|---|
| Same-day app resume | Daily Quote remains identical | **Verified** (`home_controller_lifecycle_test.dart`) |
| Same-day resume after mid-day DB insert | Daily Quote remains identical (lookup by persisted `quoteId`) | **Verified** (`home_controller_lifecycle_test.dart`) |
| App restart on same local day | Daily Quote remains identical | **Verified** (`quote_selection_service_test.dart`) |
| Midnight rollover while app is backgrounded & resumed | `AppLifecycleState.resumed` detects new `YYYY-MM-DD` and updates Daily Quote | **Verified** (`home_controller_lifecycle_test.dart`) |
| Timezone change crossing local calendar date | `DateTime.now().toLocal()` reflects new local `YYYY-MM-DD`; on resume or restart, Daily Quote updates to match the user's new local calendar day | **Verified by design & date-rollover test** |
| **Manual OS clock tampering (offline)** | **Not tamper-proof.** Because Quotely is strictly Offline-First without a trusted remote NTP/server clock, manually moving the device clock backward or forward changes `DateTime.now().toLocal()`, which updates `quotely_daily_quote_local_date`. We explicitly do NOT claim protection against manual OS clock manipulation offline. | **Documented limitation** |
