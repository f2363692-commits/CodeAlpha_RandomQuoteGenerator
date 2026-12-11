# Quotely — JSON Content Ingestion Pipeline

## 1. Pipeline Overview

The Quotely content pipeline transforms structured JSON (`assets/data/quotes_seed.json`) into a Drift-compatible pre-populated SQLite database (`assets/db/quotely_seed.db`) and a structured audit report (`assets/data/import_report.json`):

```text
JSON -> Schema & Field Validation -> Attribution & License Checks -> Deduplication -> SQLite + FTS5 -> Import Report
```

Two mirrored implementations exist:
1. **Build-time CLI Pipeline:** `tool/build_quotes_db.py` (Python 3, generates `assets/db/quotely_seed.db` and `assets/data/import_report.json`).
2. **Runtime / Test Importer:** `lib/core/database/quote_seed_importer.dart` (`QuoteSeedImporter` in Dart, tested directly in `flutter test`).

---

## 2. Validation & Governance Rules

Every quotation record in JSON must pass all checks before insertion:
1. **Required Fields:** Non-empty `original_text`, valid `original_language` (`ar` | `en`), valid `origin` (`editorial` | `user`), valid `translation_status`, valid `attribution_status`.
2. **Entity Referential Integrity:** `author_key`, `category_slug`, and `license_code` must resolve to valid entries.
3. **Redistribution License Check:** `license.allows_redistribution` MUST be `true`. Restricted or non-redistributable licenses are rejected and logged.
4. **Source & Attribution Integrity:** Editorial quotes require a valid `source_key`. Quotes marked `verified` must have a linked source. Unverified quotes are never elevated to `verified`.
5. **Translation Consistency:** Quotes marked `translation_status: "reviewed"` must contain non-empty translation text in the complementary language.
6. **Original Text Immutability:** `original_text` is stored verbatim; normalization applies only to `search_text_ar`, `search_text_en`, and `quotes_fts`.
7. **Idempotent Deduplication:** Fingerprints (`original_language::normalized_original_text`) prevent duplicates both inside a single JSON batch and across repeated `--append` runs.

---

## 3. Initial Curated Dataset Summary (`v1.0.0`)

Generated from `assets/data/quotes_seed.json` (verified in `assets/data/import_report.json`):

- **Total Input Quotes:** `161`
- **Accepted:** `161`
- **Skipped Duplicates:** `0` (`161` skipped on idempotent `--append` re-run, `0` new rows added)
- **Rejected:** `0`
- **SQLite `quotes` rows:** `161` | **FTS5 `quotes_fts` rows:** `161`
- **Categories Covered:** All `15` SRS categories (`10`–`12` quotes per category)
- **Authors:** `36` classical Arabic and international historical authors + traditional Arabic proverbs
- **Sources:** `20` public-domain bibliographic/archival sources (Project Gutenberg, Wikiquote, classical diwans)
- **Original Languages:** `46` Arabic (`ar`), `115` English (`en`) — all with reviewed bilingual translations
- **Attribution Breakdown:** `107` `verified`, `39` `attributed`, `15` `traditional` (`0` fabricated or unverified)

> **Content Quality Principle:** Following the SRS and authorization mandate, the initial library prioritizes authentic, verifiable public-domain content (161 curated bilingual quotes) rather than padding to 200 with unverified or fabricated quotations. Adding future quotes requires only appending entries to `assets/data/quotes_seed.json` and re-running `python tool/build_quotes_db.py` without modifying application code.

---

## 4. Usage Commands

```bash
# Clean rebuild of pre-populated database + import report
python tool/build_quotes_db.py

# Idempotent incremental append into existing database
python tool/build_quotes_db.py --append
```
