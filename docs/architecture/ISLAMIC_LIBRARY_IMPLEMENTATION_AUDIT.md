# Quotely — Islamic Library Implementation Audit & Master Plan

- **Audit Date:** 2026-12-12
- **Project Path:** `E:\CodeAlpha_RandomQuoteGenerator`
- **Audit Mode:** Strictly Read-Only Audit & Planning (Zero existing code, database, or asset files modified)
- **Current Baseline:** Quotely v1.0.0+1 (`com.quotely.quotely`), Git commit `9836a96` (`v1.0.0`), `53/53` automated tests passing, `1/1` real-device integration test passing on Samsung Galaxy A16 5G (`R5GL65H519X`), signed Release APK `60.2 MB` (`apksigner` verified), `118` audited quotes (`43` quarantined, `0` overlap).

---

## 1. Current Architecture Assessment

### 1.1 Existing Systems Audited
| Layer | Current Implementation | Readiness for Islamic Library |
|---|---|---|
| **Framework & State** | Flutter `3.41.7` / Dart `3.11.5`, `flutter_riverpod 2.6.1`, Feature-First (`51` Dart files under `lib/`) | **High** — clean feature isolation allows adding `lib/features/islamic_library/` without coupling to existing quote features. |
| **Routing** | `go_router 17.3.0` (`StatefulShellRoute.indexedStack` with 5 tabs: Home, Discover, Search, Favorites, Library + `/settings`) | **High** — supports nested sub-routes (`/islamic/...`) and optional tab integration cleanly. |
| **Database** | `drift 2.28.2` + `sqlite3_flutter_libs`, `quotely.db` (`schemaVersion = 1`, `335 KB`), 7 tables + `quotes_fts` + 3 triggers | **Requires Dual-DB Strategy** — `database_connection.dart` copies `quotely_seed.db` ONLY on first launch (`if (!await file.exists())`). Existing installs already have `quotely.db` on device. |
| **Arabic Search** | `SearchNormalizer` (`lib/core/utilities/search_normalizer.dart`) + SQLite FTS5 (`unicode61 remove_diacritics 0`) | **High** — already strips tashkeel/tatweel, unifies Alef, supports Alef Maksura & Hamza, preserves `ة` vs `ه`, and never mutates original stored text. Needs minor extension for Uthmani-specific Quranic marks (e.g., dagger Alef `ٰ`, small high signs `\u06D6-\u06ED`, Alif Wasla `ٱ`) in search copy only. |
| **Favorites & History** | `favorites` and `quote_history` in `quotely.db` with FK to `quotes.id` | **Tightly coupled to `quotes.id`** — cannot directly store Quran/Tafsir/Hadith/Wisdom/Dhikr IDs without polymorphic `content_favorites` & `content_reading_history` tables. |
| **Image Studio & Sharing** | `QuoteImageGeneratorScreen` (`RepaintBoundary` `3.0x` PNG, 5 templates, adaptive font sizing) + `QuoteShareService` (`share_plus`, BiDi isolates) | **High** — reusable with a dedicated Quran-safe rendering mode (verbatim Ayah text, zero truncation, Surah + Ayah header, no overlay text on top of verses). |
| **Localization & Theming** | ARB (`app_en.arb`, `app_ar.arb`), full `RTL`/`LTR`, Light/Dark/System editorial palettes (`AppTheme`) | **High** — warm parchment & deep obsidian palettes naturally complement Quranic & classical Islamic reading ergonomics. |
| **Release & Signing** | Signed Release APK (`60.2 MB`), CSPRNG PKCS12 keystore (`android/keystore/quotely-release.jks`), JVM 17 unified, `POST_NOTIFICATIONS` + `RECEIVE_BOOT_COMPLETED` | **Preserve Unchanged** — Package ID, keystore, signing config, and existing permissions require zero changes. |

---

## 2. Answers to the 8 Core Audit Questions

1. **How can we integrate the Islamic Library without harming the existing library?**
   Use a **Dual-Database Architecture**: keep `quotely.db` for existing quotes + user state, and introduce a separate, versioned, read-only **`islamic_library.db`** for all Islamic content. Existing quotes (`118`), `43` quarantined exclusions, `favorites`, `quote_history`, `user` quotes, `Daily Quote`, and all 53 existing tests remain 100% intact.
2. **Does the current architecture support multiple content types?**
   Yes at the Flutter/Riverpod/GoRouter layer. At the persistence layer, `favorites` and `quote_history` currently reference `quotes.id` directly, so adding polymorphic `content_favorites` and `content_reading_history` in `quotely.db` (`schemaVersion: 1 -> 2`) cleanly enables multi-content user state.
3. **Do we need new tables or should we extend existing tables?**
   **New dedicated tables in `islamic_library.db` + 2 additive user-state tables in `quotely.db`.** Cramming Quranic verses (Uthmani script, Surah/Ayah/Juz/Page), multi-source Tafsir, Hadith (narrator, takhrij, multiple gradings per scholar, explanations), Islamic Wisdom, and Adhkar (repetition counts, occasions) into `quotes` would violate data integrity and risk mutating or mixing religious texts with personal user quotes.
4. **How will sources, takhrij, tafsir, and licenses be managed?**
   Through dedicated relational tables (`islamic_licenses`, `islamic_sources`, `tafsir_sources`, `hadith_books`, `hadith_gradings`, `hadith_explanations`) enforcing foreign keys and separating: (a) Quranic text vs. Tafsir, (b) Hadith text vs. Takhrij vs. Scholar Grading vs. Explanation, and (c) Original Work Rights vs. Digital Edition / Translation Rights.
5. **How will Arabic search work across all content types?**
   Via a unified FTS5 virtual table **`islamic_fts`** inside `islamic_library.db` indexing derived normalized Arabic text (`search_text_ar`) and metadata (`surah/narrator/speaker/book/category`), supporting multi-word Arabic queries, diacritic-insensitive matching (while preserving `ة` vs `ه` and NEVER modifying original stored Quran/Hadith texts), and filtering by `content_type`, `source_id`, and `category_id`.
6. **How will verses, tafsir, and hadith be displayed separately and clearly?**
   Dedicated typography & visual containers: Quranic verses rendered in distinct Uthmani/Naskh editorial styling with ornamental Ayah number markers (`﴿١﴾`), Surah/Ayah header, and collapsible/separate Tafsir panels clearly citing scholar + book + volume/page; Hadith cards visually separating Matn (text), Narrator, Book + Number, Takhrij, Scholar Grading badge (or `«لم يتم التحقق من الدرجة»`), and Explanation.
7. **How will favorites, reading history, and sharing be managed?**
   `content_favorites` and `content_reading_history` in `quotely.db` store `(content_type, content_id, created_at)` and integrate with a unified **Islamic Favorites** view + existing `QuoteShareService` (BiDi-isolated text) and `QuoteImageGeneratorScreen` (with Quran-safe verbatim mode).
8. **What tests and upgrades are required?**
   Drift migration test (`v1 -> v2` on `quotely.db` with existing user data), dual-DB integrity tests, Quran verbatim & order tests (114 surahs, 6,236 verses), Tafsir linkage tests, Hadith grading attribution tests, real Arabic FTS5 query tests across all 5 content types, UI RTL/LTR & Light/Dark tests, and full regression suite ensuring all 53 existing tests continue passing.

---

## 3. Database Architecture Proposal (Dual-DB Design)

### 3.1 Why Dual-DB (`quotely.db` + `islamic_library.db`)?
| Criterion | Single DB (`quotely.db` only) | Dual DB (`quotely.db` + `islamic_library.db`) — **Recommended** |
|---|---|---|
| Safety for existing user installs | Risky: upgrading pre-populated DB overwrites or requires complex runtime JSON import | **100% Safe:** `islamic_library.db` is read-only and version-stamped (`islamic_db_version`); updating it NEVER touches user data in `quotely.db` |
| Data isolation | Mixes Quranic text with user-editable quotes DB | **Strict separation:** immutable religious texts isolated from mutable user tables |
| Startup performance | Large single DB opened on every quote operation | `quotely.db` stays `~336 KB`; `islamic_library.db` opens lazily on demand |
| Future dataset expansion | Requires complex SQL migrations | Simply replace `assets/db/islamic_library.db` and bump bundled asset version |

### 3.2 `islamic_library.db` Schema (Read-Only Bundled Content DB — 14 Tables + 1 FTS5)
1. **`islamic_licenses`**: `id`, `code` (UNIQUE), `name`, `url`, `allows_redistribution`, `requires_attribution`, `notes`
2. **`islamic_sources`**: `id`, `code` (UNIQUE), `name_ar`, `name_en`, `author_ar`, `author_en`, `source_url`, `bibliographic_reference`, `license_id` (FK), `dataset_version`, `download_date`, `verification_status`
3. **`quran_surahs`**: `id` (`1..114`), `surah_number` (UNIQUE), `name_ar`, `name_en`, `transliteration_en`, `ayah_count`, `revelation_type` (`meccan` | `medinan` | `disputed`), `revelation_order`, `source_id` (FK)
4. **`quran_verses`**: `id`, `surah_id` (FK), `ayah_number`, `text_uthmani` (**IMMUTABLE**), `text_imlaei`, `search_text_ar` (derived only), `juz_number`, `hizb_number`, `page_number`, `source_id` (FK), `UNIQUE(surah_id, ayah_number)`
5. **`tafsir_sources`**: `id`, `slug` (UNIQUE), `name_ar`, `name_en`, `scholar_ar`, `scholar_en`, `book_title_ar`, `is_summary` (BOOL), `source_id` (FK)
6. **`quran_tafsir`**: `id`, `tafsir_source_id` (FK), `surah_id` (FK), `ayah_number`, `tafsir_text`, `volume`, `page_number`, `search_text_ar`, `UNIQUE(tafsir_source_id, surah_id, ayah_number)`
7. **`hadith_books`**: `id`, `slug` (UNIQUE), `name_ar`, `name_en`, `author_ar`, `author_en`, `source_id` (FK)
8. **`hadith`**: `id`, `book_id` (FK), `hadith_number`, `chapter_ar`, `chapter_en`, `narrator_ar`, `narrator_en`, `hadith_text_ar`, `takhrij_ar`, `search_text_ar`, `UNIQUE(book_id, hadith_number)`
9. **`hadith_gradings`**: `id`, `hadith_id` (FK), `grade_ar`, `grade_en`, `graded_by_ar`, `graded_by_en`, `grading_source_ref`, `is_verified` (BOOL)
10. **`hadith_explanations`**: `id`, `hadith_id` (FK), `explanation_text_ar`, `scholar_ar`, `book_title_ar`, `volume_page`, `source_id` (FK)
11. **`islamic_wisdom_categories`**: `id`, `slug` (UNIQUE), `name_ar`, `name_en`, `icon`, `sort_order`
12. **`islamic_sayings`**: `id`, `category_id` (FK), `saying_text_ar`, `speaker_ar`, `speaker_en`, `book_title_ar`, `volume_page`, `attribution_status` (`verified` | `attributed` | `unverified`), `source_id` (FK), `search_text_ar`
13. **`adhkar_categories`**: `id`, `slug` (UNIQUE), `name_ar`, `name_en`, `icon`, `sort_order` (9 categories: Morning, Evening, Sleep, Waking, Prayer, Post-Prayer, Quranic Duas, Prophetic Duas, General Adhkar)
14. **`adhkar`**: `id`, `category_id` (FK), `text_ar`, `source_ar`, `takhrij_ar`, `hadith_grade_ar`, `repeat_count` (nullable — never fabricated), `occasion_ar`, `brief_note_ar`, `source_id` (FK), `search_text_ar`
15. **`islamic_fts` (FTS5 Virtual Table)**:
    ```sql
    CREATE VIRTUAL TABLE islamic_fts USING fts5(
      content_type UNINDEXED,
      content_id UNINDEXED,
      category_or_surah_id UNINDEXED,
      source_id UNINDEXED,
      search_text_ar,
      meta_search_ar,
      tokenize = 'unicode61 remove_diacritics 0'
    );
    ```

### 3.3 `quotely.db` Additive Migration (`schemaVersion: 1 -> 2`)
- **Unchanged:** All 7 existing tables (`licenses`, `sources`, `categories`, `authors`, `quotes`, `favorites`, `quote_history`), `quotes_fts`, and all 3 triggers remain **100% untouched**.
- **Added in `onUpgrade(from: 1, to: 2)`:**
  - `content_favorites` (`id`, `content_type`, `content_id`, `created_at`, `UNIQUE(content_type, content_id)`)
  - `content_reading_history` (`id`, `content_type`, `content_id`, `title_snapshot`, `displayed_at`)

---

## 4. Data Sources & Licensing Assessment (Strict Legal Governance)

**Core Rule:** Religious or freely viewable online content is **NOT** automatically licensed for Android APK redistribution. Every dataset must have an explicit, verifiable redistribution basis.

### 4.1 Evaluated Sources Matrix

| Source / Dataset | Content Type | Authenticity | License / Redistribution Basis | Audit Decision |
|---|---|---|---|---|
| **Tanzil Project (`tanzil.net`)** | Complete Uthmani Quran (6,236 verses, based on Medina Mushaf / KFGQPC) + clean text | **Verified Gold Standard** | **CC BY 3.0** — explicitly permits offline app redistribution with attribution and strict non-modification. | **RECOMMENDED — APPROVE** |
| **King Fahd Glorious Quran Printing Complex (`qurancomplex.gov.sa`)** | Official Medina Mushaf Uthmani text, Uthmanic HAFS font, *Al-Tafsir Al-Muyassar* | **Official Gold Standard** | Free non-commercial / attribution / strict non-modification terms. Exact license text from the official KFGQPC download package must be archived in `docs/licenses/`. | **APPROVE (with official KFGQPC package & attribution)** |
| **Tafsir Ibn Kathir (d. 774 AH / 1373 CE)** | Classical Arabic Tafsir | **Authoritative Classical Work** | **Public Domain** (classical Arabic text >650 years old). Must exclude modern copyrighted editor footnotes (*tahqiq*). | **APPROVE (Classical PD Text Only)** |
| **Tafsir al-Sa'di (d. 1376 AH / 1956 CE)** | Clear Arabic Tafsir (*Taysir al-Karim al-Rahman*) | **High Scholarly Acceptance** | Author died 1956 (PD in 50-year KSA law; enters 70-year PD globally Jan 1, 2027). Must confirm open-licensed digital transcription without modern publisher rights. | **CONDITIONAL (Verify digital edition rights before bundling)** |
| **Classical Six Hadith Books (Arabic Texts)** (*Bukhari, Muslim, Abu Dawud, Tirmidhi, Nasa'i, Ibn Majah*) | Primary Arabic Hadith texts + Kitab/Bab + classical numbering | **Primary Authoritative Books** | **Public Domain** (authors died >1,100 years ago). **Rule:** Only Bukhari & Muslim are agreed-upon *Sahih*; Sunan hadiths must carry explicit scholar grading or `«لم يتم التحقق من الدرجة»`. | **APPROVE (Classical Arabic PD Text + Explicit Grading Attribution)** |
| **Classical Islamic Wisdom Books** (*Al-Zuhd*, *Hilyat al-Awliya*, *Siyar A'lam al-Nubala*, *Madarij al-Salikin*, *Al-Adab al-Mufrad*, *Jami' Bayan al-'Ilm*) | Sayings of Companions, Imams, and classical scholars | **Verified Primary Books** | **Public Domain** (authors died >600 years ago). Every saying must include exact book + volume/page/number. | **APPROVE (Primary-Book Verified Entries Only)** |
| **Adhkar & Duas from Primary Quran & Sunnah** | Morning/Evening/Sleep/Prayer Adhkar + Quranic & Prophetic Duas | **Verified Primary Sources** | **Public Domain** when sourced directly from Quran & Six Books with exact takhrij and verified repetition counts from the Hadith texts. | **APPROVE (Via Primary Quran & Hadith Sources)** |

### 4.2 Sources / Content That CANNOT Be Included (Copyright or Verification Blockers)

1. **Dorar.net (`dorar.net`):** Proprietary encyclopedia that explicitly restricts scraping and bulk redistribution without written permission -> **EXCLUDED** unless written license is obtained.
2. **King Saud University Quran (`quran.ksu.edu.sa`):** No explicit open redistribution license for third-party APK bundling -> **EXCLUDED** as a scraped source; use Tanzil / official KFGQPC directly instead.
3. **Copyrighted Compilation/Commentary of *Hisn al-Muslim* (Shaykh Sa'id al-Qahtani, d. 2018) & Darussalam English Translations:** Author died in 2018; Darussalam English translations of Hadith and *Hisn al-Muslim* are copyrighted -> **EXCLUDED** (use primary Quran & Hadith PD texts directly instead).
4. **Copyrighted Modern English Translations of Quran & Hadith** (e.g., Darussalam Muhsin Khan / Hilali, Saheeh International without license, modern copyrighted Sunnah.com English texts) -> **EXCLUDED** unless a verified Public Domain / CC-licensed English translation is explicitly documented.
5. **Social-Media / Unverified Islamic Quotes & Unverified Hadith Gradings** -> **QUARANTINED / EXCLUDED** (never displayed as verified).

---

## 5. UI/UX Integration Proposal

### 5.1 Navigation Entry (Decision Point for User Approval)
Two clean options preserving Quotely's calm editorial identity:
- **Option A (Recommended — Zero Disruption to Existing 5 Tabs):** Keep existing 5 bottom tabs (`Home`, `Discover`, `Search`, `Favorites`, `Library`) untouched, add a prominent **Islamic Library (المكتبة الإسلامية)** editorial hero banner at the top of `Discover` + a dedicated crescent/book icon in `Home`'s header linking to `/islamic`.
- **Option B (Primary Bottom Tab):** Move `Search` to a top-bar icon and place **Islamic Library** directly as Tab 2 in the bottom `NavigationBar` (`Home`, `Islamic`, `Discover`, `Favorites`, `Library`).

### 5.2 The 13 New Screens (`lib/features/islamic_library/presentation/`)
1. `IslamicLibraryHomeScreen` (`/islamic`) — Editorial hub with quick cards for Quran, Tafsir, Hadith, Islamic Wisdom, Adhkar, Unified Islamic Search, and Islamic Favorites + Continue Reading card.
2. `QuranSurahsScreen` (`/islamic/quran`) — All 114 Surahs with number, Arabic/English name, ayah count, Meccan/Medinan badge, and quick Surah filter.
3. `QuranReaderScreen` (`/islamic/quran/:surahId`) — Clean Mushaf-inspired reader (distinct Uthmani/Naskh typography, verse markers, Bismillah header, tap Ayah for Details/Tafsir/Favorite/Image).
4. `AyahDetailsScreen` (`/islamic/quran/:surahId/:ayahNumber`) — Isolated Ayah view + Surah/Ayah metadata + Tafsir preview + Favorite + Copy + Quran-Safe Image Studio.
5. `TafsirSelectionScreen` (`/islamic/tafsir/sources`) — Choose active Tafsir source(s) showing scholar, book title, and whether full text or attributed summary.
6. `TafsirDetailsScreen` (`/islamic/tafsir/:sourceId/:surahId/:ayahNumber`) — Visually separated Ayah header + Tafsir body + scholar/book/volume/page + switch between multiple Tafsirs for the same Ayah.
7. `HadithLibraryScreen` (`/islamic/hadith`) — Browse by Hadith Book & Chapter with grading badges.
8. `HadithDetailsScreen` (`/islamic/hadith/:hadithId`) — Visually separated sections: Matn (Hadith text), Narrator, Book + Number + Chapter, Takhrij, Scholar Grading (or `«لم يتم التحقق من الدرجة»`), and Explanation (if available).
9. `IslamicWisdomScreen` (`/islamic/wisdom`) — Browse by 10+ ethical/scholarly themes (Patience, Tawakkul, Knowledge, Sincerity, Mercy, Honoring Parents, Good Character, Zuhd, Righteous Deeds) with speaker, book, volume/page, and attribution status.
10. `AdhkarCategoriesScreen` (`/islamic/adhkar`) — 9 categories (Morning, Evening, Sleep, Waking, Prayer, Post-Prayer, Quranic Duas, Prophetic Duas, General).
11. `DhikrDetailsScreen` (`/islamic/adhkar/:categoryId`) — Interactive tap counter ONLY when `repeat_count` is authentically established, with source, takhrij, occasion, favorite, and image share.
12. `UnifiedIslamicSearchScreen` (`/islamic/search`) — Real-time FTS5 search across all 5 content types with type/source/category filter chips and source attribution on every result.
13. `IslamicFavoritesScreen` (`/islamic/favorites`) — Unified saved Ayat, Tafsir, Hadith, Wisdom, and Adhkar with filter by content type, Undo removal, and Share.

---

## 6. Content Pipeline, Quarantine & Risks

### 6.1 Ingestion Pipeline (`tool/build_islamic_db.py`)
`Source Acquisition -> License Verification -> Schema Validation -> Text Integrity Check (SHA-256 / Ayah Count = 6,236) -> Attribution & Grading Validation -> Deduplication -> SQLite + islamic_fts Build -> PRAGMA integrity_check & foreign_key_check -> Import Report + Quarantine JSON`

### 6.2 Key Risks & Mitigations
| Risk | Severity | Mitigation |
|---|---|---|
| **1. APK Size Bloat** (Full Ibn Kathir + 35,000 Hadiths could add 60–90 MB) | **High** | Start with verified complete Quran (`~2 MB`) + 1 concise Tafsir (`~4 MB`) + verified core Hadith corpus (e.g., *Sahih* core chapters / *Al-Arba'in al-Nawawiyyah* + *Bukhari/Muslim* curated books) + verified Wisdom & Adhkar; keep total `islamic_library.db` lean (`~8–15 MB`) and expandable via pipeline without code changes. |
| **2. Quranic Text Corruption** | **Critical** | Never run normalization on `text_uthmani`; enforce checksum/ayah-count validation (`114` surahs, `6,236` verses) in pipeline & unit tests; never truncate Ayat in Image Studio. |
| **3. Misattributed Sayings / Unverified Hadith Gradings** | **Critical** | Pipeline rejects any Hadith grading without `graded_by_ar`, and rejects any Wisdom entry marked `verified` without `book_title_ar`. Unverified items go to `assets/data/islamic_quarantine.json`. |
| **4. Offline Proxy / Dataset Acquisition** | **Medium** | Current environment's local proxy (`127.0.0.1:13966`) blocks HTTPS downloads from Dart/Python. Official licensed source files (e.g., Tanzil XML/JSON, KFGQPC packages) must be placed locally in `assets/raw_islamic_sources/` (or downloaded outside the proxy) before running `tool/build_islamic_db.py`. |
| **5. Existing User Data Loss on Upgrade** | **High** | Dual-DB architecture + additive `quotely.db` `v1 -> v2` migration tested with pre-populated v1 user data (`favorites`, `quote_history`, `user` quotes). |

---

## 7. Phased Implementation Plan (10 Phases — After Approval)

1. **Phase 1 — Architecture & Database:** `islamic_library.db` Drift schema + `islamic_fts` + `quotely.db` `v1 -> v2` migration (`content_favorites`, `content_reading_history`) + migration & integrity tests.
2. **Phase 2 — Content Sources, Licensing & Pipeline:** `docs/licenses/ISLAMIC_DATASETS_REGISTRY.md`, `tool/build_islamic_db.py`, quarantine mechanism, and verified source acquisition.
3. **Phase 3 — Quran & Tafsir:** Complete 114 Surahs / 6,236 Verses + verified Tafsir source(s) + `QuranSurahsScreen`, `QuranReaderScreen`, `AyahDetailsScreen`, `TafsirSelectionScreen`, `TafsirDetailsScreen` + Quran/Tafsir tests.
4. **Phase 4 — Hadith:** Verified Hadith dataset + `HadithLibraryScreen` & `HadithDetailsScreen` + grading/narrator/takhrij tests.
5. **Phase 5 — Islamic Wisdom:** Primary-book verified sayings + `IslamicWisdomScreen` + attribution tests.
6. **Phase 6 — Adhkar & Duas:** Primary-source verified 9-category Adhkar/Duas + `AdhkarCategoriesScreen` & `DhikrDetailsScreen` + tests.
7. **Phase 7 — Unified Search, Favorites & Reading History:** `UnifiedIslamicSearchScreen` (FTS5), `IslamicFavoritesScreen`, reading history tracking + real Arabic search tests.
8. **Phase 8 — UI Polish & Quran-Safe Image Sharing:** Extend `QuoteImageGeneratorScreen` with Quran-safe verbatim mode + RTL/LTR & Light/Dark polish.
9. **Phase 9 — Full Testing & Regression:** All new Islamic Library tests + all `53` existing Quotely tests + real-device integration test on Samsung Galaxy A16 5G.
10. **Phase 10 — Signed Release Build & Final Audit:** Rebuild signed Release APK (`releases/`), `apksigner verify`, install & verify on phone, update reports, and commit locally (no GitHub/Play upload).

---

## 8. File Change Plan Summary

- **What Will Be Added:**
  - `lib/core/database/islamic_tables.dart`, `islamic_database.dart`, `islamic_database_connection.dart`
  - `lib/features/islamic_library/` (data, domain, presentation — 13 screens + repositories + providers)
  - `tool/build_islamic_db.py` + `assets/db/islamic_library.db` + `assets/data/islamic_import_report.json` + `assets/data/islamic_quarantine.json`
  - `docs/licenses/ISLAMIC_DATASETS_REGISTRY.md`
  - Dedicated test suites under `test/database/`, `test/unit/`, `test/widget/`
- **What Will Be Modified (Minimal, Additive Only):**
  - `lib/core/database/tables.dart` & `app_database.dart` (`schemaVersion: 1 -> 2`, adding `content_favorites` & `content_reading_history` ONLY)
  - `lib/core/routing/app_router.dart` (adding `/islamic/...` routes)
  - `lib/core/localization/l10n/app_ar.arb` & `app_en.arb` (adding Islamic Library strings)
  - `lib/core/utilities/search_normalizer.dart` (optional helper for Quranic Uthmani marks in search copies only)
  - `lib/features/sharing/presentation/quote_image_generator_screen.dart` (Quran-safe verbatim image mode)
  - `pubspec.yaml` (registering `assets/db/islamic_library.db` and optional OFL Uthmanic font)
- **What Will Be Left Completely Untouched:**
  - Existing `118` quotes in `quotes_seed.json` & `quotely_seed.db`
  - All `43` quarantined quotes in `quarantined_quotes.json` (never reintroduced)
  - Existing 7 tables in `quotely.db`, `quotes_fts`, and all 3 triggers
  - Package ID (`com.quotely.quotely`), Release Keystore (`quotely-release.jks`), `android/key.properties`, Gradle signing config, and existing notifications/settings logic
  - Zero Backend / Firebase / online APIs
