# Quotely — Downloaded & Integrated Datasets

**Date:** 2026-12-12  
**Storage Location:** `assets/raw_sources/external/`  
**Compiled Seed Database:** `assets/db/quotely_seed.db` (`kBundledQuotesSeedVersion = 7`)

## 1. Downloaded External Datasets

### A. `ar_sayd_al_khatir` (Arabic Classical Literature)
- **Source:** `https://ar.wikisource.org/wiki/صيد_الخاطر` (Ibn al-Jawzi, d. 597 AH / 1201 CE)
- **Local File:** `assets/raw_sources/external/ar_sayd_al_khatir/sayd_al_khatir_extract.json`
- **License:** Public Domain (`public_domain`)
- **Attribution Status:** `verified` (`VERIFIED_PRIMARY`, per-chapter Wikisource URL preserved)
- **Extracted Records:** `20`
- **Added After Deduplication:** `20` (`0` duplicates)

### B. `quotable-io/data` (English Quotations)
- **Repository:** `https://github.com/quotable-io/data`
- **Local Files:**
  - `assets/raw_sources/external/quotable_io_data/quotes.json` (`432,541` bytes)
  - `assets/raw_sources/external/quotable_io_data/authors.json` (`366,645` bytes)
  - `assets/raw_sources/external/quotable_io_data/tags.json` (`3,153` bytes)
  - `assets/raw_sources/external/quotable_io_data/README.md`
- **License:** MIT (`mit`)
- **Attribution Status:** `attributed` (`ATTRIBUTED` — author and tags preserved; no per-quote primary work citation in upstream dataset)
- **Input Records:** `2,127` quotes across `803` authors
- **Added After Deduplication:** `2,089` (`38` duplicates skipped)

### C. `nkilm/hindi-quotes` (Hindi Quotations)
- **Repository:** `https://github.com/nkilm/hindi-quotes`
- **Local Files:**
  - `assets/raw_sources/external/nkilm_hindi_quotes/LICENSE` (MIT)
  - `assets/raw_sources/external/nkilm_hindi_quotes/hindiQuotes.js`
  - `assets/raw_sources/external/nkilm_hindi_quotes/hindiQuotes.json`
- **License:** MIT (`mit`)
- **Attribution Status:** `unverified` (`UNVERIFIED` — upstream repository lacks per-quote author attribution; classified honestly as `Hindi Collection (nkilm/hindi-quotes)`)
- **Input Records:** `549` (`positive`: 81, `attitude`: 107, `love`: 93, `motivational`: 74, `sad`: 81, `success`: 113)
- **Added After Deduplication:** `535` (`14` duplicates skipped)

## 2. Database Totals After Integration

- **Before External Integration:** `1,758` quotes (`AR: 168`, `EN: 1,505`, `HI: 203`)
- **After External Integration:** `4,402` quotes (`AR: 188`, `EN: 3,594`, `HI: 738`, `IndianAuthors: 980`)
- **SQLite Integrity:** `PRAGMA integrity_check` = `['ok']`, `PRAGMA foreign_key_check` = `0` errors
- **FTS5 Index:** Synchronized for all `4,402` rows (`search_text_ar`, `search_text_en`, `search_text_hi`)
