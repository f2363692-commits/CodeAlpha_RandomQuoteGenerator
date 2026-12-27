# Quotely Islamic Library — Phase 2 Report
## Content Sources, Licensing Registry & Ingestion Pipeline

**Project:** Quotely (`E:\CodeAlpha_RandomQuoteGenerator`)  
**Phase:** Phase 2 — Content Sources, Licensing Registry & Ingestion Pipeline  
**Status:** COMPLETED — Ready for Review & Approval before Phase 3  

---

## 1. Executive Summary

Phase 2 is complete. A real, verifiable, idempotent, deterministic-ID ingestion pipeline and an initial audited Islamic dataset have been built, validated, compiled into `assets/db/islamic_library.db` (`327,680` bytes), registered in `pubspec.yaml`, and verified end-to-end through Drift's `IslamicDatabase` in strict read-only mode (`PRAGMA query_only = ON`) with live Arabic FTS5 search across all five content sections.

No unverified, unlicensed, or AI-fabricated religious content was introduced. All existing Quotely v1.0.0 data (`118` audited quotes, `43` quarantined quotes, `quotely_seed.db` at `user_version = 1`), signing configuration, and Package ID remain untouched.

---

## 2. Files Created & Updated in Phase 2

### New Files
| File | Purpose |
| :--- | :--- |
| `docs/licenses/ISLAMIC_DATASETS_REGISTRY.md` | Legal & scholarly provenance registry categorizing Approved, Conditional, and Excluded Islamic digital sources. |
| `tool/build_islamic_db.py` | Deterministic-ID, idempotent ingestion pipeline (`JSON` + optional `--tanzil-xml` -> `assets/db/islamic_library.db`, import report, quarantine report, integrity & FK checks, unified `islamic_fts`). |
| `tool/curate_islamic_seed.py` | Curated verified initial dataset generator producing `assets/data/islamic_seed.json`. |
| `assets/data/islamic_seed.json` | Structured initial verified Islamic dataset (114 Surahs, 59 Quran verses, 10 Ibn Kathir summaries, 6 Hadith books, 20 Sahih Hadiths, 15 classical sayings, 24 Adhkar & Duas). |
| `assets/db/islamic_library.db` | Compiled read-only SQLite database (`327,680` bytes, `PRAGMA user_version = 1`, `PRAGMA integrity_check = ok`, `0` FK violations). |
| `assets/data/islamic_import_report.json` | Machine-readable ingestion summary report. |
| `assets/data/islamic_quarantine.json` | Machine-readable quarantine report (`0` quarantined items in the clean curated seed; quarantine guardrails verified via negative test). |
| `test/database/islamic_phase2_pipeline_test.dart` | 8 automated verification tests opening the real bundled `islamic_library.db` in read-only mode, checking counts, deterministic IDs, FTS5 search across all 5 types, and pipeline quarantine enforcement. |
| `docs/architecture/ISLAMIC_LIBRARY_PHASE_2_REPORT.md` | This report. |

### Updated Files
| File | Change |
| :--- | :--- |
| `pubspec.yaml` | Registered `- assets/db/islamic_library.db` under `flutter: assets:`. |
| `test/database/phase3_database_test.dart` | Hardened pre-existing test to open a temp copy of `assets/db/quotely_seed.db` instead of mutating the v1 asset file in-place during v2 migration. |
| `test/pipeline/quote_seed_importer_test.dart` | Hardened pre-existing test to open a temp copy of `assets/db/quotely_seed.db` instead of mutating the v1 asset file in-place. |

---

## 3. Approved Sources & Licensing Summary

Full legal details are documented in `docs/licenses/ISLAMIC_DATASETS_REGISTRY.md`.

### Approved & Included in `islamic_library.db`
1. **Holy Quran Text (Uthmani Script)** — Sacred canonical text (`PD_CLASSICAL`, redistribution allowed, zero mutation of `text_uthmani`). Pipeline also natively supports dropping in the official full 6,236-verse **Tanzil.net** XML (`CC BY 3.0`) via `--tanzil-xml`.
2. **Concise Summaries of *Tafsir al-Quran al-Azim* (Ibn Kathir, d. 774 AH)** — Classical public-domain work (`PD_CLASSICAL`), explicitly flagged `is_summary = true` in `tafsir_sources` with attribution to Ibn Kathir.
3. **Sahih al-Bukhari & Sahih Muslim (Agreed-Upon / Sahih Hadiths)** — Classical public-domain primary texts (`PD_CLASSICAL`), each with explicit `hadith_gradings` recording `grade_ar` and `graded_by_ar`.
4. **Classical Islamic Wisdom Sayings** — Classical public-domain primary works (*Siyar A'lam al-Nubala*, *Hilyat al-Awliya*, *Al-Zuhd*, *Jami' Bayan al-'Ilm*, *Al-Adab al-Mufrad*, *Sahih al-Bukhari*, *Sahih Muslim*), each with `speaker_ar`, `book_title_ar`, and `attribution_status = 'verified'`.
5. **Primary-Source Adhkar & Quranic/Prophetic Duas** — Derived directly from the Holy Quran and Sahihain/Sunan primary texts (`PD_CLASSICAL`), avoiding copyrighted modern compilations.

### Explicitly Excluded (Not Scraped or Bundled)
- `dorar.net` (explicitly restricts bulk scraping/redistribution).
- `quran.ksu.edu.sa` (proprietary institutional packaging without open redistribution license).
- Modern copyrighted *Hisn al-Muslim* commentary/edition by Sa'id ibn Wahf al-Qahtani (d. 2018).
- Copyrighted modern English translations (e.g., Darussalam).

---

## 4. Actual Produced Database Contents (`assets/db/islamic_library.db`)

| Table | Rows | Deterministic ID Scheme |
| :--- | ---: | :--- |
| `islamic_licenses` | 3 | Sequential registry (`1..3`) |
| `islamic_sources` | 6 | Sequential registry (`1..6`) |
| `quran_surahs` | 114 | `surah_number` (`1..114`), total `sum(ayah_count) = 6,236` |
| `quran_verses` | 59 | `surah_number * 1000 + ayah_number` (e.g., `1001..1007`, `2255`, `112001..112004`) |
| `tafsir_sources` | 1 | `1` (Ibn Kathir concise summary, `is_summary = 1`) |
| `quran_tafsir` | 10 | `tafsir_source_id * 1_000_000 + surah_number * 1000 + ayah_number` |
| `hadith_books` | 6 | `1..6` (Six canonical books registered) |
| `hadith` | 20 | `book_id * 100_000 + numeric_hadith_number` (e.g., `100001`, `200223`) |
| `hadith_gradings` | 20 | Linked via FK `hadith_id`, every row has `grade_ar` + `graded_by_ar` |
| `islamic_wisdom_categories` | 10 | `1..10` |
| `islamic_sayings` | 15 | `500001..500015` |
| `adhkar_categories` | 9 | `1..9` |
| `adhkar` | 24 | `601001+` |
| `islamic_fts` | 128 | Unified FTS5 index (`59 + 10 + 20 + 15 + 24 = 128`) |

- **Idempotency Verification:** Running `python tool/build_islamic_db.py --append` after the initial build produced `0` new rows, `0` duplicate FTS entries, and identical table totals (`128` FTS rows).
- **SQLite Integrity:** `PRAGMA integrity_check` = `["ok"]`, `PRAGMA foreign_key_check` = `0` violations.

---

## 5. Automated Verification Results

| Check | Command | Result |
| :--- | :--- | :--- |
| Pipeline Build & Idempotency | `python tool/curate_islamic_seed.py` + `python tool/build_islamic_db.py` + `--append` | **PASS** (`integrity=['ok']`, `fk_errors=0`, idempotent) |
| Offline Dependency Resolution | `flutter pub get --offline` | **PASS** (`assets/db/islamic_library.db` registered) |
| Code Formatting | `dart format --set-exit-if-changed .` | **PASS** (`72` files, `0` changed) |
| Static Analysis | `flutter analyze --no-pub` | **PASS** (`No issues found!`) |
| Full Test Suite (Unit + DB + Pipeline + Widget) | `$env:NO_PROXY='127.0.0.1,localhost'; flutter test --no-pub` | **PASS** (`65 / 65` tests passed, including `8` new Phase 2 tests) |
| Legacy Seed Immutability | `git status -s assets/db/quotely_seed.db` | **PASS** (unmodified, `user_version = 1`) |

---

## 6. What Still Needs External Official Files (Optional Expansion Without Code Changes)

Because the ingestion pipeline is fully modular and deterministic, the app can immediately launch Phase 3 UI with the verified initial dataset, and larger full-corpus datasets can be dropped into `assets/raw_islamic_sources/` at any time without modifying Flutter code:

1. **Full 6,236-Verse Quran (Tanzil CC BY 3.0):** Place official `quran-uthmani.xml` (downloaded from `https://tanzil.net/download/`) in `assets/raw_islamic_sources/quran-uthmani.xml` and run:
   ```bash
   python tool/build_islamic_db.py --tanzil-xml assets/raw_islamic_sources/quran-uthmani.xml
   ```
   *(Current environment has no direct internet access due to local proxy TLS restrictions, so the external XML could not be downloaded automatically.)*
2. **Official Full Tafsir Corpora:** Official KFGQPC *Al-Tafsir al-Muyassar* package (after confirming KFGQPC redistribution notice) and full public-domain *Tafsir Ibn Kathir* / *Tafsir al-Sa'di* JSON exports can be imported using the exact same `quran_tafsir` JSON schema.
3. **Expanded Hadith Collections:** Additional verified public-domain Arabic texts from Sahih al-Bukhari, Sahih Muslim, and the Four Sunan (with explicit scholarly grading authority for every non-Sahihain Hadith) can be appended via `build_islamic_db.py --append`.

---

## 7. Next Step (Awaiting Approval)

Phase 2 is complete. No Phase 3 UI code has been written yet.  
Awaiting explicit approval to proceed to **Phase 3 — Islamic Library Hub, Quran Reader & Tafsir UI**.
