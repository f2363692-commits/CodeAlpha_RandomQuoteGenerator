# Quotely — Autonomous Content Expansion v2 Report

**Date:** 2026-12-12  
**Project:** `E:\CodeAlpha_RandomQuoteGenerator`  
**Seed DB Version:** `kBundledQuotesSeedVersion = 9` (`assets/db/quotely_seed.db`)

## 1. Newly Discovered, Downloaded & Integrated Sources (`+437` Quotes)

| Language | Source / Work | Origin | License | Attribution | Added |
|---|---|---|---|---|---|
| `ar` | **مقدمة ابن خلدون** (Ibn Khaldun, d. 1406 CE) | `ar.wikisource.org` | Public Domain | `verified` (`VERIFIED_PRIMARY`) | **`+60`** |
| `ar` | **طوق الحمامة** (Ibn Hazm, d. 1064 CE) | `ar.wikisource.org` | Public Domain | `verified` (`VERIFIED_PRIMARY`) | **`+50`** |
| `ar` | **كليلة ودمنة** (Ibn al-Muqaffa', 1937 Bulaq ed.) | `ar.wikisource.org` | Public Domain | `verified` (`VERIFIED_PRIMARY`) | **`+20`** |
| `ar` | **10 أعلام عرب** (ابن سينا، ابن رشد، الغزالي، المعري، الرافعي، ميخائيل نعيمة، نجيب محفوظ، محمود درويش، عمر الخيام، عنترة بن شداد) | `ar.wikiquote.org` | CC BY-SA 4.0 | `attributed` | **`+204`** (206 extracted, 2 dupes skipped) |
| `hi` | **कबीर ग्रंथावली** (Kabir Granthavali, 15th c.) | `hi.wikisource.org` | Public Domain | `verified` (`VERIFIED_PRIMARY`) | **`+40`** |
| `hi` | **6 أعلام هنود** (तुलसीदास، प्रेमचंद، भारतेंदु، रामकृष्ण، चाणक्य، दयानंद) | `hi.wikiquote.org` | CC BY-SA 4.0 | `attributed` | **`+22`** |
| `en` | **Essays: First Series** (Emerson) & **The Art of War** (Sun Tzu / Giles) | `en.wikisource.org` | Public Domain | `verified` (`VERIFIED_PRIMARY`) | **`+41`** |

## 2. Final Database Counts (`quotely_seed.db` v9)

- **Total Unique Quotes:** **`5,450`** (`+437` over v8's `5,013`)
- **By `original_language`:** `ar = 1,056`, `en = 3,594`, `hi = 800`
- **Eligible per Language (with reviewed translations):** `AR = 1,133`, `EN = 3,635`, `HI = 800` (`IndianAuthors = 1,042`)
- **Unique Authors:** **`869`**
- **Attribution Status Distribution:** `verified = 2,173`, `attributed = 2,729`, `unverified = 535`, `traditional = 13`
- **License Distribution:** `mit = 2,624`, `cc_by_sa_4_0 = 2,037`, `public_domain = 789`
- **Integrity:** `quotes_fts = 5,450`, `PRAGMA integrity_check = ['ok']`, `PRAGMA foreign_key_check = 0`

## 3. Software Enhancements Implemented

- **Multilingual Topic-Aware Classification:** `tool/integrate_expansion_v2.py` classifies Arabic, Hindi, and English quotes across all 15 domain categories (`science`, `education`, `leadership`, `patience`, `courage`, `love`, `friendship`, `happiness`, `success`, `literature`, `philosophy`, `life`, `wisdom`) while preserving exact chapter & work references in `sources.bibliographic_reference`.
- **Upgraded Seed Versioning:** `kBundledQuotesSeedVersion = 9` in `lib/core/database/database_connection.dart` with indexed `BEGIN IMMEDIATE ... COMMIT` upgrade merge.

## 4. Remaining Opportunities

- **P2 (Medium):** Local CSV/JSON file import UI in `SettingsScreen` wired to `CsvQuoteDatasetParser` and `QuoteSyncService`.
- **P2 (Medium):** Enrich `nkilm/hindi-quotes` (`535` `unverified` entries) with primary author citations where available.
- **P3 (Low):** Transclusion-based (`action=parse`) extractor for `The Essays of Francis Bacon` and `The Art of War` on `en.wikisource.org` to add further verified English chapters.
