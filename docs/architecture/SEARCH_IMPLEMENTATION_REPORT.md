# Quotely — Search Implementation Report (Phase 3)

- **Date:** 2026-12-12
- **Core Files:**
  - `lib/core/utilities/search_normalizer.dart`
  - `lib/core/database/app_database.dart` (`searchQuotesAdvanced`)
  - `lib/features/search/presentation/search_providers.dart`
  - `lib/features/search/presentation/search_screen.dart`

---

## 1. Architecture & FTS5 Execution

Search operates 100% locally against the SQLite **FTS5** virtual table `quotes_fts` (`tokenize = 'unicode61 remove_diacritics 0'`) ranked via `bm25(quotes_fts)`:

1. **Normalization Isolation:** `SearchNormalizer.buildFtsQuery()` normalizes only the user query and dedicated search columns (`search_text_ar`, `search_text_en`, `author_search_*`, `category_search_*`). Original stored quotation texts (`original_text`, `arabic_translation`, `english_translation`) are NEVER modified.
2. **Arabic Normalization Rules Enforced:**
   - Strips diacritics (tashkeel) and tatweel.
   - Unifies Alef variants (`أ`, `إ`, `آ`, `ٱ` -> `ا`).
   - Supports Alef Maksura (`ى` -> `ي`) and Hamza carrier normalization (`ؤ` -> `و`, `ئ` -> `ي`, standalone `ء`).
   - Preserves Ta Marbuta (`ة`) distinct from Ha (`ه`).
3. **Bilingual & Mixed Support:** Supports pure Arabic, pure English, and mixed Arabic+English queries in one pass across quote text, author names, and category names.
4. **Language Eligibility & Filters:** Joins FTS5 results with `quotes`, enforcing `_languageEligibilityPredicate(languageCode)` (SRS 2.5 — never silently displays untranslated quotes) plus optional `categoryId`, `authorId`, and `origin` (`editorial` | `user`) filters.
5. **Quarantined Content Exclusion:** Because quarantined entries live exclusively in `assets/data/quarantined_quotes.json` and are never inserted into `quotely_seed.db`, they cannot appear in FTS5 search results (verified in `phase3_database_test.dart`).
6. **UX States:** Dedicated initial prompt state, live result count, no-results state with one-tap `Clear filters`, and error state.
