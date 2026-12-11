# Quotely — User Quotes Implementation Report (Phase 3)

- **Date:** 2026-12-12
- **Core Files:**
  - `lib/core/database/app_database.dart` (`getUserQuotes`, `createUserQuote`, `updateUserQuote`, `deleteUserQuote`)
  - `lib/features/user_quotes/presentation/user_quotes_providers.dart`
  - `lib/features/user_quotes/presentation/user_quote_editor_sheet.dart`
  - `lib/features/user_quotes/presentation/user_quotes_view.dart`
  - `lib/features/library/presentation/library_screen.dart`

---

## 1. Strict Separation Between Editorial & Personal Quotes

Quotely stores both in the unified `quotes` table while enforcing strict governance boundaries:

| Attribute | Editorial Quotes | Personal User Quotes |
|---|---|---|
| `origin` | `'editorial'` | `'user'` (enforced unconditionally) |
| `license` | `'public_domain'` (verified redistribution) | `'personal_user'` (`allowsRedistribution = false`) |
| `attribution_status` | `'verified'` / `'traditional'` / `'attributed'` | `'personal'` (no author) or `'unverified'` (user-supplied author) |
| Visual Badge in UI | `Verified Editorial` / `Traditional Proverb` | `Personal Note` / `Personal · Unverified` |
| Edit / Delete via User Flow | **Blocked (`StateError`)** | **Full Edit & Delete supported** |
| Daily Quote Isolation | Eligible | Adding/editing/deleting personal quotes does **not** alter today's Daily Quote |

---

## 2. Validation & Author Attribution Rules

1. **Trim Validation:** Both UI form validation (`user_quote_editor_sheet.dart`) and database layer (`createUserQuote`, `updateUserQuote`) validate required quote text after `.trim()`, rejecting empty or whitespace-only inputs.
2. **Optional Author (No Historical Auto-Attribution):** Leaving the author field blank assigns a neutral personal author record (`Personal Note (Unspecified)` / `ملاحظة شخصية (غير محدد)`) and `attributionStatus = 'personal'`. It NEVER auto-assigns a historical personality.
3. **Unverified Notice for User-Entered Authors:** If the user enters an author name, it is stored under a user-scoped reference (`user_author::<name>`), assigned `attributionStatus = 'unverified'`, and clearly explained in the editor UI (`authorUnverifiedNotice`).
4. **FTS5 Synchronization:** Creating, updating, or deleting a personal quote automatically syncs `quotes_fts` so personal quotes are immediately searchable under the `Personal` or `All` filter and cleanly removed on deletion.
