# Quotely — Copy & Share Compatibility Report (Stage 4 Remediation)

- **Date:** 2026-12-11
- **Files Updated:**
  - `lib/core/database/tables.dart` (`sources.source_name_ar`)
  - `lib/features/quotes/domain/quote_text_resolver.dart`
  - `test/unit/quote_text_resolver_test.dart`

---

## 1. Improvements Implemented

1. **Localized Arabic Source Name (`source_name_ar`):**
   - Added `source_name_ar` to the `sources` table and populated all `20 / 20` sources with Arabic bibliographic titles (e.g., `ديوان أبي الطيب المتنبي`, `المقالات (فرانسيس بيكون)`).
   - When the active app language is Arabic (`ar`), `QuoteTextResolver` resolves `source_name_ar` (falling back to `source_name` only if absent), eliminating unintended English source titles inside Arabic cards and Arabic shares.
2. **Unicode BiDi Isolates & Language-Appropriate Quotation Marks:**
   - `ResolvedQuoteDisplay.formatForSharing()` now wraps each text segment with explicit Unicode Bidirectional Isolates:
     - Arabic segments: `\u2067` (RLI) + `«...»` + `\u2069` (PDI)
     - English segments: `\u2066` (LRI) + `“...”` + `\u2069` (PDI)
     - Attribution line (`— Author (Source)`): wrapped in RLI/LRI matching `primaryLanguage` + PDI.
   - Prevents punctuation and parenthesis reordering when mixed Arabic/English text (`originalAndTranslation` mode) is pasted into external plain-text apps (WhatsApp, SMS, Notes).
3. **Display Mode & Deduplication Compliance:**
   - `selectedLanguageOnly`: copies/shares only the active language text + author (+ localized source).
   - `translationOnly`: copies/shares the active language translation (or native text if already in selected language) + author (+ localized source).
   - `originalAndTranslation`: appends the original text ONLY when `originalLanguage != selectedLanguage` and the texts differ — never duplicating identical text.

---

## 2. Testing Scope & Explicit Device Distinction

- **Verified by Automated Unit & Widget Tests:**
  - `test/unit/quote_text_resolver_test.dart`: verified Arabic `source_name_ar`, Arabic guillemets `«...»`, English curly quotes `“...”`, Unicode BiDi isolates (`RLI`/`LRI`/`PDI`), display mode compliance, and non-duplication.
  - `test/widget_test.dart`: verified Copy SnackBar feedback and formatted Copy/Share payloads via `_RecordingShareService`.
- **NOT Yet Verified on Physical Android Device:**
  - Because no physical Android device or Android Emulator was connected in this environment, **Android's native Share Sheet (`share_plus`) and Android system clipboard have NOT been visually/interactively tested on a real Android OS instance**. Automated mock/recording tests do NOT substitute for real Android Share Sheet verification.
