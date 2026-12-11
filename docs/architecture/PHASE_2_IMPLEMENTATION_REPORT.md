# Quotely — Phase 2 Implementation Report (Core Application)

## 1. Completed Scope

All Phase 2 functional and UX requirements have been implemented and verified:

1. **Random Quote on Launch (`FR-01`):** `HomeController.loadInitial()` loads an eligible random quotation matching the selected app language from the offline SQLite database.
2. **New Quote with Non-Repetition (`FR-02`):** `QuoteSelectionService.pickRandomQuote()` excludes the immediately preceding `quoteId` whenever at least one alternative exists, and gracefully handles single-item collections.
3. **Stable Daily Quote (`FR-03`):** `QuoteSelectionService.getDailyQuote()` persists `(localDate, quoteId)` in `SharedPreferences` via `SharedPreferencesDailyQuoteStorage`. Verified to stay stable across app restarts, mid-day database additions, and AR/EN language switches, while rotating cleanly on local calendar date changes.
4. **Author, Category & Source Attribution:** Both `DailyQuoteCard` and `FeaturedQuoteCard` clearly display localized author name, localized category label, attribution status badge, and bibliographic source when available.
5. **Bilingual AR/EN Switching & RTL/LTR:** Instant toggle in the editorial header switches locale, `Directionality` (`RTL`/`LTR`), localized strings, and quotation text. Mixed-language secondary blocks apply explicit `Directionality` matching their own language.
6. **Missing Translation Policy (SRS 2.5):** Enforced at both SQL query level (`getEligibleQuotesForLanguage`) and domain level (`QuoteTextResolver.resolve`) — quotes without valid text in the selected language are excluded rather than silently shown in another language.
7. **Light & Dark Editorial Themes:** Warm parchment/deep-ink light theme and deep-obsidian/warm-gold dark theme, persisted across restarts via `SettingsRepository`.
8. **Quotation Display Modes (SRS Section 4):**
   - `selectedLanguageOnly` (default)
   - `translationOnly`
   - `originalAndTranslation` (displays original text as a secondary card only when `originalLanguage != selectedLanguage`, never duplicating identical text)
9. **Copy & Native Share (`FR-08`, `FR-09`):** `QuoteShareService` copies formatted quote + optional original + author + source to clipboard with SnackBar confirmation and invokes Android/platform native sharing via `SharePlus.instance.share`.
10. **Editorial UI & States:** Responsive centered layout (`maxWidth: 720`), smooth `AnimatedSwitcher` fade/slide transitions, `Wrap`-based overflow-safe metadata strips, and polished Loading, Empty, and Error states with retry.

---

## 2. Scope Control Verification

Confirmed NOT implemented in Phase 2 (deferred to Phase 3+):
- Discover screen UI
- Favorites screen UI
- Search screen UI
- History screen UI
- Local Notifications
- Quote Image Generator
- Any Backend / Firebase / external APIs
