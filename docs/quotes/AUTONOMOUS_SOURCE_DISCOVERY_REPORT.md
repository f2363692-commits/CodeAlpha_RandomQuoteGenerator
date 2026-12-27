# Quotely — Autonomous Quote Sources & Flutter/Dart Libraries Discovery Report

**Date:** 2026-12-12  
**Architecture Target:** Flutter (Dart `^3.11.5`), Riverpod, Drift + SQLite + FTS5, Offline-First (`quotely.db` & `islamic_library.db` strictly separated).

---

## 1. Category A — Flutter/Dart Packages Evaluation (`pub.dev` + Source Inspection)

Every package was queried directly via `https://pub.dev/api/packages/<name>` and its GitHub repository source/license when available.

| Package | Latest | Published | SDK Constraint | Dependencies | Repo License | Category & Decision | Technical Reason |
|---|---|---|---|---|---|---|---|
| `quotable` | `0.0.1` | 2021-07-12 | `>=2.12.0 <3.0.0` | `http` | MIT | **REJECTED** (Online Client) | Incompatible with Dart 3 SDK; online HTTP client for `api.quotable.io` (violates Offline-First). |
| `quotable_flutter` | `0.0.1` | 2022-06-28 | `>=2.17.3 <3.0.0` | `http, equatable` | — | **REJECTED** (Online Client) | Incompatible with Dart 3 SDK; requires network API. |
| `quoter` | `0.0.1` | 2021-10-20 | `>=2.12.0 <3.0.0` | `equatable` | — | **REJECTED** | Unmaintained (2021), Dart 2 SDK constraint, hardcoded English-only strings without citations. |
| `quotesy` | `1.0.10` | 2023-06-07 | `>=2.19.2 <3.0.0` | None | **GPL-2.0** (`dwyl/quotes`) | **REJECTED** | **GPL-2.0 copyleft license**; Dart 2 SDK constraint; lacks primary bibliographic citations & Arabic/Hindi. |
| `quotes` | `0.0.2` | 2020-03-17 | `>=2.1.0 <3.0.0` | None | — | **REJECTED** | Abandoned (2020), incompatible with Dart 3, unverified bundled JSON. |
| `quotes_provider` | `1.0.2` | 2023-12-26 | `>=3.1.0 <4.0.0` | `http` | `NOASSERTION` | **REJECTED** (Online Client) | Unclear license (`NOASSERTION`) + online `http` dependency. |
| `simple_quotes_plus` | `1.0.1` | 2025-06-22 | `^3.6.1` | None | Repo 404 | **REJECTED** | Missing source repo & citation provenance; English-only; redundant with Quotely's Drift/FTS5 DB. |
| `daily_quotes` | `0.0.1` | 2025-04-24 | `>=3.0.0 <4.0.0` | None | — | **REJECTED** | Tiny unverified static quote list without provenance or AR/HI support. |
| `sayings` | `0.0.6` | 2025-04-27 | `^3.7.2` | None | Repo 404 | **REJECTED** | Source repo unavailable for audit; no bibliographic provenance. |
| `awesome_quotes` | `0.0.3` | 2025-03-12 | `^3.0.0` | None | **MIT** (`palves-ulht/awesome_quotes`) | **REJECTED** (inspected `lib/src/awesome_quotes_base.dart`) | Bundles a 62 KB static English string (`quotesTxt`) with **zero source citations, zero Arabic/Hindi, zero categories**. Adds no value over Drift + SQLite FTS5. |

**Conclusion (Category A):** **0 new `pub.dev` packages installed** (Rule #13: *"If no suitable package exists, do not force an installation"*). Quotely's existing `drift` + `sqlite3_flutter_libs` + `flutter_riverpod` + `share_plus` + `flutter_local_notifications` stack is superior, Dart 3.11 native, and strictly offline-first.

---

## 2. Category B — Content Sources & Repositories Evaluation

Attribution classifications used: `VERIFIED_PRIMARY` (direct primary work), `VERIFIED_SECONDARY` (cited secondary anthology/encyclopedia), `ATTRIBUTED` (traditional attribution without primary edition check), `DISPUTED`, `MISATTRIBUTED`, `UNVERIFIED`.

| Source / Dataset | Inspected Size | Languages | License & Redistribution | Attribution Quality | Decision | Evidence & Notes |
|---|---|---|---|---|---|---|
| **Arabic Wikisource (`ar.wikisource.org`) — *Al-Adab al-Kabir* (Ibn al-Muqaffa', d. 759 CE)** | 318 parsed lines in *Fi Mu'amalat al-Asdiqa'* + *Suhbat al-Sultan* | `ar` | **Public Domain** (Classical work, 8th c. CE) | **`VERIFIED_PRIMARY`** | **ACCEPTED & INTEGRATED (+50 AR)** | Boosted original Arabic general quotes from `41` to `91` (`168` total eligible AR with translations). Every record cites exact chapter + URL. |
| **Arabic Wikisource (`ar.wikisource.org`) — *Sayd al-Khatir* (Ibn al-Jawzi)** | 60+ chapters | `ar` | **Public Domain** | **`VERIFIED_PRIMARY`** | **ACCEPTED & INTEGRATED (55)** | Integrated into `islamic_library.db` `islamic_sayings` with exact chapter in `volume_page`. |
| **Hindi Wikisource (`hi.wikisource.org`) — *Rahim Kavitavali* (1926) & *Kavita Kaumudi: Kabir* (1918)** | 420 couplets (191 Rahim + 229 Kabir) | `hi` (Devanagari) | **Public Domain** (pre-1927 Hindi editions) | **`VERIFIED_PRIMARY`** | **ACCEPTED & INTEGRATED (67+)** | Real Devanagari couplets with exact book/year/number. |
| **English Wikisource (`en.wikisource.org`) — Tagore *Stray Birds* (1916) & Vivekananda *Inspired Talks* (1895)** | 323 + 105 aphorisms | `en` | **Public Domain** | **`VERIFIED_PRIMARY`** | **ACCEPTED & INTEGRATED (85)** | Original English works by Indian philosophers/poets (`nationality = 'Indian'`). |
| **Wikiquote (`en`, `hi`, `ar.wikiquote.org`)** | 100+ author pages | `en`, `hi`, `ar` | **CC BY-SA 4.0** | **`VERIFIED_SECONDARY` / `ATTRIBUTED`** | **ACCEPTED WITH STRICT FILTER** | Accepted only entries with explicit `**`/`<ref>` citations (`VERIFIED_SECONDARY`) or classical Hindi couplets (`ATTRIBUTED`); rejected 8,841 uncited/wrong-script/third-person items + 503 uncited Arabic wisdom items into quarantine. |
| **Tanzil.net (`quran-uthmani.xml`)** | 6,236 verses (114 Surahs) | `ar` | **CC BY 3.0** | **`VERIFIED_PRIMARY`** | **ACCEPTED & INTEGRATED** | Verbatim Medina Mushaf text in `islamic_library.db`. |
| **QuranEnc.com (`arabic_moyassar`, `arabic_mokhtasar`, `english_rwwad`, `english_saheeh`)** | 12,472 Tafsir + 12,472 EN Tr | `ar`, `en` | **QuranEnc Free Offline Terms** | **`VERIFIED_PRIMARY`** | **ACCEPTED & INTEGRATED** | Complete 6,236-verse coverage per edition with version attribution. |
| **HadeethEnc.com Bilingual API v1** | 786 Hadiths (+ Duas) | `ar`, `en` | **HadeethEnc Free Offline Terms** | **`VERIFIED_PRIMARY`** | **ACCEPTED & INTEGRATED** | Bilingual Matn, narrators, scholarly grades, takhrij, and explanations. |
| **`quotable-io/data` (`lukePeavey/quotable`)** | 2,127 quotes, 803 authors | `en` | **MIT** | **`ATTRIBUTED`** (author + Wikipedia link, no per-quote work citation) | **DEFERRED (Secondary Author Ref Only)** | No per-quote book/speech citation; not promoted over `VERIFIED_PRIMARY` sources. |
| **Quotebank (Stanford/EPFL via Zenodo)** | 178M+ quotes | `en` | **CC BY 4.0** | **`VERIFIED_SECONDARY`** (news extraction) | **REJECTED FOR MOBILE BUNDLE** | Multi-GB corpus unsuitable for offline Android APK; noisy news-extracted fragments. |
| **Project Gutenberg (`gutendex.com`) & Internet Archive** | Millions of books | Multilingual | **Public Domain** (varies by work) | **`VERIFIED_PRIMARY`** | **MONITORED (API timeout)** | `gutendex.com` timed out during probe; Wikisource provided faster, structured chapter-level PD texts. |
| **`AhmedBou/Arabic_Quotes` (HF)** | 5,964 rows | `ar` | Apache-2.0 | **`UNVERIFIED`** | **REJECTED** | Inspected rows (`quote`, `tags` only) contain **no author column and no source citations**. |
| **`HeshamHaroon/arabic-quotes` (HF)** | 3,778 rows | `ar` | **No License** | **`MISATTRIBUTED` / `UNVERIFIED`** | **REJECTED** | No redistribution license; contains unverified Goodreads translations (e.g. modern slogans attributed to Shakespeare). |
| **`Abirate/english_quotes` (HF)** | 2,508 rows | `en` | **No License** | **`MISATTRIBUTED` / `UNVERIFIED`** | **REJECTED** | Goodreads scrape without license; first row explicitly tagged `misattributed-oscar-wilde`. |
| **`JamesFT/Database-Quotes-JSON`** | 5,000+ rows | `en` | **No License** | **`UNVERIFIED`** | **REJECTED** | No license (`lic: None`), no source citations. |
| **`prem-k-r/multilingual-quotes-api`** | — | `en`, `hi`, `ur` | **No License** | **`UNVERIFIED`** | **REJECTED** | No license (`lic: None`), unverified attribution. |
| **`dwyl/quotes`** | ~1,600+ rows | `en` | **GPL-2.0** | **`UNVERIFIED`** | **REJECTED** | Copyleft GPL-2.0 license + lacks bibliographic work citations. |

---

## 3. Ranked Shortlist (Evidence-Based)

1. **Wikisource (`ar`, `hi`, `en.wikisource.org`)** — Public Domain primary works with chapter/number citations (`VERIFIED_PRIMARY`).
2. **Official Islamic Primary Repositories (`Tanzil.net`, `QuranEnc.com`, `HadeethEnc.com`)** — Complete, graded, offline-permitted bilingual religious corpora.
3. **Wikiquote (`en`, `hi`, `ar.wikiquote.org`)** — CC BY-SA 4.0 secondary encyclopedia, strictly filtered to cited entries only (`VERIFIED_SECONDARY`).
4. **`quotable-io/data`** — MIT-licensed English author/bio metadata (deferred for quote text due to missing per-quote book citations).

---

## 4. Pipeline & Integration Summary

- **Repeatable Pipeline:** `tool/wikiquote_fetch.py` -> `tool/ingest_arabic_wikisource_adab.py` + `tool/ingest_wikisource_quotes.py` + `tool/ingest_quotes_v2.py` -> `tool/build_quotely_seed_db.py` (`DISCOVER -> RETRIEVE -> PARSE -> VALIDATE -> VERIFY ATTRIBUTION -> CHECK LICENSE -> NORMALIZE -> DEDUPLICATE -> REVIEW -> IMPORT -> TEST`).
- **Updated Production `quotely_seed.db`:** **1,758** unique quotes (**168** AR eligible [**91** original AR + **77** reviewed AR translations], **1,505** EN eligible, **203** HI native Devanagari), **98** unique authors (**34** Indian authors), `integrity = ['ok']`, `fk_errors = 0`, `kBundledQuotesSeedVersion = 6` for zero-data-loss upgrade sync.
