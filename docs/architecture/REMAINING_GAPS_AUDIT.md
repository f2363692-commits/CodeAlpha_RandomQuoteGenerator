# Quotely — Remaining Gaps Audit (Phase 1)

**Audit Scope:** Full inspection of all Flutter screens, GoRouter routes, Riverpod providers, repositories/services, `quotely.db` + `islamic_library.db`, FTS5 search, sharing, local notifications, localization, tests (`80/80`), Android manifest/signing, and live Samsung Galaxy A16 5G (`R5GL65H519X`) behavior.

---

## P0 — Critical

### Gap P0-1: `_mergeUpdatedSeedSafely` multiplies editorial quotes on upgraded installs
1. **Function:** Editorial seed database upgrade sync (`openQuotelyDatabase` / `_mergeUpdatedSeedSafely`)
2. **File:** `lib/core/database/database_connection.dart`
3. **Current State:** Copies `quotely_seed.db` to staging and runs `INSERT INTO main.quotes ... SELECT ... FROM seed.quotes JOIN main.authors ... LEFT JOIN main.sources ...`
4. **Proven Issue:** On live Galaxy A16 5G (`R5GL65H519X`, upgraded from earlier install), filtering Hindi in `SearchScreen` returned **4,205 results** instead of **203**.
5. **Root Cause:** Non-unique `main.authors.name_en` or `main.sources.source_name` rows in older `quotely.db` files caused the `JOIN` in `_mergeUpdatedSeedSafely` to produce Cartesian-multiplied rows inside the single `INSERT` statement.
6. **Proposed Fix:** Replace `JOIN`s with scalar correlated subqueries (`LIMIT 1`), bump `kBundledQuotesSeedVersion = 5`, deduplicate existing `origin = 'editorial'` rows in `main.quotes` (`MIN(id)` preserved, favorites/history preserved), and rebuild `quotes_fts`.
7. **Verification Test:** Add `database_upgrade_merge_test.dart` simulating duplicate `authors`/`sources` in an old `quotely.db` and asserting exact `1,708` editorial quotes (`203` Hindi), zero duplicates, and zero loss of user quotes, favorites, and history.

---

## P1 — High

### Gap P1-1: Sharing services ignore cancellation/unavailable result and lack error boundaries
1. **Function:** Native text & PNG image sharing (`QuoteShareService`, `QuoteImageExporter`)
2. **Files:** `lib/features/sharing/data/quote_share_service.dart`, `lib/features/sharing/data/quote_image_exporter.dart`, and callers (`home_screen.dart`, `dynamic_discovery_card.dart`, `hadith_details_screen.dart`, `quote_list_card.dart`, `search_screen.dart`, `favorites_screen.dart`, `category_quotes_screen.dart`)
3. **Current State:** `SharePlus.instance.share(...)` is awaited as `Future<void>` with no `try/catch` and no inspection of `ShareResult.status` (`success`, `dismissed`, `unavailable`).
4. **Proven Issue:** Platform share sheet unavailability throws an unhandled async exception in callers without `try/catch`, and callers cannot distinguish dismissed cancellation from failure.
5. **Root Cause:** `QuoteShareService.shareText` and `QuoteImageExporter.shareImageFile` discard `ShareResult` and do not guard platform exceptions.
6. **Proposed Fix:** Return `Future<bool>` (or `ShareResultStatus`) safely from `shareText` / `shareImageFile`, catching `PlatformException`/errors cleanly, treating `dismissed` as harmless cancellation (`false`/no error), and surfacing localized error feedback only on actual platform failure.
7. **Verification Test:** Unit tests verifying `QuoteShareService` & `QuoteImageExporter` behavior on success, cancelled/dismissed, and error paths.

### Gap P1-2: Notification permission fallback & inability to verify live delivery from Settings
1. **Function:** Daily local notifications (`FlutterLocalDailyNotificationService`, `NotificationSettingsNotifier`, `SettingsScreen`)
2. **Files:** `lib/features/notifications/data/daily_notification_service.dart`, `lib/features/notifications/presentation/notification_providers.dart`, `lib/features/settings/presentation/settings_screen.dart`
3. **Current State:** `requestPermission()` falls back to `granted ?? true`; `syncIfNeeded()` does not re-check Android permission (`areNotificationsEnabled()`) if revoked in OS settings; no UI action exists to send a test notification or see active schedule status.
4. **Proven Issue:** If OS notification permission is revoked after enabling, `syncIfNeeded` silently assumes scheduling succeeded; no in-app test notification exists for device verification.
5. **Root Cause:** Missing `areNotificationsEnabled()` check in `DailyNotificationScheduler` and missing test-notification trigger on `SettingsScreen`.
6. **Proposed Fix:** Add `areNotificationsEnabled()` and `showTestNotification()` to `DailyNotificationScheduler` / `FlutterLocalDailyNotificationService`, check permission in `syncIfNeeded()`, disable/clarify time tile state when off, and add a "Send Test Notification" action in `SettingsScreen`.
7. **Verification Test:** Unit tests for permission denied/revoked/reschedule/no-duplicate behavior + live test notification trigger on Samsung Galaxy A16 5G.

### Gap P1-3: Mixed-language Grade & Narrator labels on Sahihain Hadith cards in English UI
1. **Function:** Hadith List & Hadith Details bilingual metadata display
2. **Files:** `lib/features/islamic_library/presentation/hadith_list_screen.dart`, `lib/features/islamic_library/presentation/hadith_details_screen.dart`
3. **Current State:** On `03_hadith_list.png`, Sahih al-Bukhari (1) displays `Grade: صحيح (متفق عليه) — الإمام البخاري والإمام مسلم` in English UI because `showEnglish` depends on `hadithTextEn != null` rather than `!isArabic && gradeEn != null`.
4. **Proven Issue:** English grade/book metadata (`gradeEn`, `gradedByEn`, `book.nameEn`) already exist in SQLite for all 20 Sahihain Hadiths, yet Arabic strings were shown behind English `Grade:` label.
5. **Root Cause:** `_HadithListCard` gated `gradeText`/`gradeSource`/`book` on `showEnglish` instead of `!isArabic`.
6. **Proposed Fix:** Gate localized `book`, `gradeText`, and `gradeSource` on `!isArabic` when non-empty English fields exist, and render Arabic Narrator label cleanly beside RTL narrator text.
7. **Verification Test:** Widget test verifying English UI displays `Sahih al-Bukhari (1)` and `Sahih (Agreed Upon)` cleanly.

---

## P2 — Medium

### Gap P2-1: `SearchScreen` Hindi filter chip clipped at screen edge
1. **Function:** Search language filter strip
2. **File:** `lib/features/search/presentation/search_screen.dart`
3. **Current State:** `हिन्दी (Hindi)` / `हिन्दी (الهندية)` in a horizontal `ListView`/`SingleChildScrollView` overflows past the right edge of 1080px phone screens (`05_search_hindi.png`).
4. **Proven Issue:** Users cannot immediately see the Hindi chip label without scrolling horizontally.
5. **Root Cause:** Long parenthetical label inside single-line `Row`.
6. **Proposed Fix:** Use compact `Wrap` (matching the origin chips above) or concise `हिन्दी` label so all 4 language chips fit cleanly on mobile widths.
7. **Verification Test:** Widget test & live screenshot on Galaxy A16 5G.

### Gap P2-2: Hardcoded `0` Hindi translations — Content Gap (Do Not Fabricate)
1. **Function:** Hindi translations of Arabic/English quotations
2. **Current State:** `quotely_seed.db` has `203` native Hindi quotes (`original_language = 'hi'`), `0` Hindi translations of Arabic/English quotes.
3. **Cause:** No reviewed, licensed Hindi translations were available in the verified datasets.
4. **Policy:** Per SRS 2.4–2.5 & Governance Rules, **do NOT fabricate or machine-translate** unreviewed translations. Document explicitly as a content gap.

---

## P3 — Low

### Gap P3-1: Standalone browse screens for Islamic Wisdom (`82`) and Adhkar (`88`)
1. **Function:** Dedicated list/detail screens for Wisdom & Adhkar (currently accessed via `DynamicDiscoveryCard` in Home and Islamic Library Hub).
2. **Status:** Non-blocking — both sections are live, searchable via `islamic_fts`, favoritable, and shareable via `DynamicDiscoveryCard`. Out of scope for remaining-gaps stabilization unless needed.
