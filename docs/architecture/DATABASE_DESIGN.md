# Quotely — Database Design

## 1. Schema Overview (`schemaVersion = 1`)

Quotely uses **SQLite** via **Drift** with `PRAGMA foreign_keys = ON` enforced in `beforeOpen`.

### Core Tables (7 Relational Tables)

1. **`licenses`**
   - `id` (PK, autoIncrement)
   - `code` (TEXT, UNIQUE) — e.g. `public_domain`, `cc_by_sa_4`, `personal_user`
   - `name` (TEXT)
   - `url` (TEXT, nullable)
   - `allows_redistribution` (BOOL, default `true`)
   - `requires_attribution` (BOOL, default `true`)

2. **`sources`**
   - `id` (PK, autoIncrement)
   - `source_name` (TEXT)
   - `source_url` (TEXT, nullable)
   - `bibliographic_reference` (TEXT, nullable)
   - `license_id` (FK -> `licenses.id`)

3. **`categories`**
   - `id` (PK, autoIncrement)
   - `slug` (TEXT, UNIQUE) — 15 SRS categories
   - `name_ar` (TEXT), `name_en` (TEXT)
   - `icon` (TEXT), `sort_order` (INT)

4. **`authors`**
   - `id` (PK, autoIncrement)
   - `name_ar` (TEXT), `name_en` (TEXT)
   - `biography_ar` (TEXT, nullable), `biography_en` (TEXT, nullable)
   - `source_reference` (TEXT, nullable)

5. **`quotes`** (Unified Editorial & User Table)
   - `id` (PK, autoIncrement)
   - `original_text` (TEXT — **immutable original text, never overwritten**)
   - `original_language` (TEXT: `'ar'` | `'en'`)
   - `arabic_translation` (TEXT, nullable)
   - `english_translation` (TEXT, nullable)
   - `translation_status` (TEXT: `'native'` | `'reviewed'` | `'untranslated'` | `'user_provided'`)
   - `translator_attribution` (TEXT, nullable)
   - `author_id` (FK -> `authors.id`)
   - `category_id` (FK -> `categories.id`)
   - `source_id` (FK -> `sources.id`, nullable for user quotes)
   - `attribution_status` (TEXT: `'verified'` | `'attributed'` | `'traditional'` | `'unverified'` | `'personal'`)
   - `license_id` (FK -> `licenses.id`)
   - `origin` (TEXT: `'editorial'` | `'user'`, default `'editorial'`)
   - `search_text_ar` (TEXT — normalized Arabic copy for search only)
   - `search_text_en` (TEXT — normalized English copy for search only)
   - `created_at` (DATETIME / Unix epoch seconds)

6. **`favorites`**
   - `id` (PK, autoIncrement)
   - `quote_id` (INT, UNIQUE, FK -> `quotes.id` `ON DELETE CASCADE`)
   - `created_at` (DATETIME)

7. **`quote_history`**
   - `id` (PK, autoIncrement)
   - `quote_id` (INT, FK -> `quotes.id` `ON DELETE CASCADE`)
   - `displayed_at` (DATETIME)

---

## 2. Indexes

- `idx_quotes_original_language` on `quotes(original_language)`
- `idx_quotes_category_id` on `quotes(category_id)`
- `idx_quotes_author_id` on `quotes(author_id)`
- `idx_quotes_origin` on `quotes(origin)`
- `idx_quotes_attribution_status` on `quotes(attribution_status)`
- `idx_favorites_created_at` on `favorites(created_at)`
- `idx_quote_history_quote_id` on `quote_history(quote_id)`
- `idx_quote_history_displayed_at` on `quote_history(displayed_at)`

---

## 3. FTS5 Full-Text Search & Automatic Triggers

Virtual table:
```sql
CREATE VIRTUAL TABLE IF NOT EXISTS quotes_fts USING fts5(
  quote_id UNINDEXED,
  search_text_ar,
  search_text_en,
  author_search_ar,
  author_search_en,
  category_search_ar,
  category_search_en,
  tokenize = 'unicode61 remove_diacritics 0'
);
```

Synchronization triggers prevent drift and duplicate indexing even on raw SQL or direct Drift mutations:
- `trg_quotes_after_insert_fts` (`AFTER INSERT ON quotes`): deletes any stale row for `NEW.id`, inserts the new indexed row.
- `trg_quotes_after_update_fts` (`AFTER UPDATE ON quotes`): deletes `OLD.id`, inserts the updated row.
- `trg_quotes_after_delete_fts` (`AFTER DELETE ON quotes`): deletes `OLD.id`.

### Arabic Normalization Rules (`SearchNormalizer`)
Applied exclusively to `search_text_ar`, `search_text_en`, and user search queries:
- Strips Arabic diacritics (tashkeel) and tatweel (`ـ`).
- Unifies Alef variants (`أ`, `إ`, `آ`, `ٱ` -> `ا`).
- Normalizes Alef Maksura (`ى` -> `ي`).
- Normalizes Hamza carrier variants (`ؤ` -> `و`, `ئ` -> `ي`, standalone `ء`).
- **Preserves Ta Marbuta (`ة`) distinct from Ha (`ه`)** — never blindly replaces `ة` with `ه`.
- Supports mixed Arabic and English queries.

---

## 4. Daily Quote Persistence

Stored in `SharedPreferences` via `SharedPreferencesDailyQuoteStorage`:
- `quotely_daily_quote_local_date`: `YYYY-MM-DD` (user's local calendar day)
- `quotely_daily_quote_id`: `int` (selected `quotes.id`)

This ensures the Daily Quote remains stable across restarts and database additions throughout the local calendar day, and updates cleanly on local date rollover.
