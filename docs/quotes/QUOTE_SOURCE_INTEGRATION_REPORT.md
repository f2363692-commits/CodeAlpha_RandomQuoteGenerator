# Quotely — Final Audit & Arabic Expansion Report

**Date:** 2026-12-12  
**Project:** `E:\CodeAlpha_RandomQuoteGenerator`  
**Seed DB Version:** `kBundledQuotesSeedVersion = 8` (`assets/db/quotely_seed.db`)

## 1. Phase 1 Audit Findings (4,402 vs 4,520 Explanation)

Before the Arabic expansion (`v7`):
- **Unique quotes (`COUNT(*)`):** `4,402` (`ar=111`, `en=3,553`, `hi=738`)
- **Language-eligible counts:** `AR=188`, `EN=3,594`, `HI=738` (sum = `4,520`)
- **Exact mathematical reason:** `4,520 - 4,402 = 118` — **118 records are bilingual (`AR + EN`)** (`77` EN originals with reviewed AR translations + `41` AR originals with reviewed EN translations). There was no counting bug.

## 2. Final Database Totals (After Arabic Expansion — `v8`)

- **Total Unique Quotes:** **`5,013`**
- **By `original_language`:** `ar = 722`, `en = 3,553`, `hi = 738` (`722 + 3,553 + 738 = 5,013`)
- **Eligible per Language (including reviewed translations):** `AR = 799`, `EN = 3,594`, `HI = 738` (sum = `5,131`; `118` bilingual records)
- **Unique Authors (`COUNT(DISTINCT author_id)`):** **`855`**
- **Attribution Status Distribution:**
  - `verified`: **`1,962`**
  - `attributed`: **`2,503`**
  - `unverified`: **`535`**
  - `traditional`: **`13`**
- **FTS5 & Integrity:** `quotes_fts = 5,013`, `PRAGMA integrity_check = ['ok']`, `PRAGMA foreign_key_check = 0`, missing `source_id = 0`, missing `license_evidence = 0`, exact/normalized duplicates = `0`.

## 3. Newly Discovered, Downloaded & Integrated Arabic Sources

| Source | Origin | License | Attribution | Added |
|---|---|---|---|---|
| **صيد الخاطر (كامل الفصول المتاحة)** — Ibn al-Jawzi | `ar.wikisource.org` | Public Domain | `verified` (`VERIFIED_PRIMARY`) | **`+198`** (218 extracted, 20 already in DB) |
| **الأدب الصغير** — Ibn al-Muqaffa' | `ar.wikisource.org` | Public Domain | `verified` (`VERIFIED_PRIMARY`) | **`+40`** |
| **10 أعلام عرب** (المتنبي، شوقي، أبو ماضي، ابن خلدون، الجاحظ، الشافعي، جبران، طه حسين، العقاد، المنفلوطي) | `ar.wikiquote.org` | CC BY-SA 4.0 | `54` `verified` + `319` `attributed` | **`+373`** (377 extracted, 4 duplicates skipped) |

## 4. Online APIs Re-Tested & Expanded (`6` Live Adapters)

- **Retained & Hardened:**
  1. `DummyJsonQuoteAdapter` (`https://dummyjson.com/quotes/random`) — HTTP 200 (`en`, 1,454 quotes)
  2. `StoicQuoteAdapter` (`https://stoic.tekloon.net/stoic-quote`) — HTTP 200 (`en`; hardened to skip dirty 1-char `"author": "n"` responses observed during live re-test)
  3. `FavQsQotdAdapter` (`https://favqs.com/api/qotd`) — HTTP 200 (`en` QOTD)
  4. `HindiQuotesApiAdapter` (`https://hindi-quotes.vercel.app/random`) — HTTP 200 (`hi`, UTF-8 `bodyBytes` decoded)
- **Newly Added:**
  5. `ReciteBookQuoteAdapter` (`https://recite.onrender.com/api/v1/random`) — HTTP 200 (`en`, includes `book` & `author`)
  6. `PoetryDbQuoteAdapter` (`https://poetrydb.org/random/1`) — HTTP 200 (`en`, public-domain poetry excerpts, `verified`)
- **Failed / Rejected APIs:** `LuciferQuotes` (`502` DNS), `GameOfThrones` (`502` DNS), `Quotable API` (`502` expired TLS cert), `Quote Garden` (`503` suspended), `TheySaidSo` (`401`), `API Ninjas` (`400`), `Quoterism` (`401`), `ZenQuotes` / `Forismatic` (`ReadTimeout`).

## 5. Prioritized Remaining Gaps

- **P2 (Medium):** Local CSV/JSON file picker UI in `SettingsScreen` to let users import custom files directly through `CsvQuoteDatasetParser` + `QuoteSyncService`.
- **P2 (Medium):** Enrich `nkilm/hindi-quotes` (`535` `unverified` items) with primary author citations where verifiable.
- **P3 (Low):** Add optional Arabic Wikiquote live adapter (`ar.wikiquote.org` random/section parser) for runtime Arabic online sync.
