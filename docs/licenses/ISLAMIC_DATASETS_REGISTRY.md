# Quotely Islamic Library — Datasets & Licensing Registry

- **Registry Version:** `1.0.0`
- **Last Audited:** 2026-12-12
- **Governance Rule:** No dataset may be bundled into `assets/db/islamic_library.db` unless its redistribution rights, attribution requirements, and textual provenance are explicitly documented and verified below.

---

## 1. Approved Datasets (Permitted for Offline Android APK Bundling)

| Dataset Name | Original Source | Source URL | License | Attribution Requirements | Download / Verification Date | Version | Verification Status | Redistribution Permission | Notes |
|---|---|---|---|---|---|---|---|---|---|
| **Quran Surah Registry (114 Surahs)** | Standard Medina Mushaf Bibliographic Metadata | `https://qurancomplex.gov.sa/` | Public Domain (Factual Bibliographic Metadata) | Cite Mushaf al-Madinah | 2026-12-12 | `1.0.0` | Verified (`114` Surahs, `6,236` total Ayat) | **Permitted** | Structural metadata only (numbers, names, ayah counts, Meccan/Medinan classification). |
| **Holy Quran Text (Uthmani / Verbatim)** | Tanzil Project (Medina Mushaf) / KFGQPC | `https://tanzil.net/` | `CC BY 3.0` (Tanzil) / Public Domain Sacred Text (non-modification required) | Attribute Tanzil Project (`tanzil.net`) when Tanzil XML is used; strict verbatim preservation | 2026-12-12 | `1.0.0-core` (expandable to `6,236` via `--tanzil-xml`) | Verified (`59` verbatim Ayat in initial seed; full `6,236`-verse Tanzil XML importer ready) | **Permitted** | Original `text_uthmani` is immutable; search normalization runs only on derived `search_text_ar`. |
| **Tafsir Ibn Kathir (Classical Arabic)** | Imam Isma'il ibn Kathir (d. 774 AH / 1373 CE) — *Tafsir al-Qur'an al-'Azim* | `https://ar.wikisource.org/` | Public Domain (Classical Arabic Work, >650 years post-mortem) | Cite Imam Ibn Kathir & *Tafsir al-Qur'an al-'Azim* | 2026-12-12 | `1.0.0-core` | Verified (classical Arabic core entries; excludes copyrighted modern footnotes) | **Permitted** | Modern copyrighted *tahqiq* footnotes strictly excluded. |
| **Classical Six Hadith Books (Arabic Texts)** | *Sahih al-Bukhari* (d. 256 AH), *Sahih Muslim* (d. 261 AH), *Sunan Abi Dawud* (d. 275 AH), *Jami' al-Tirmidhi* (d. 279 AH), *Sunan al-Nasa'i* (d. 303 AH), *Sunan Ibn Majah* (d. 273 AH) | Classical Primary Texts (Public Domain) | Public Domain (Authors died >1,100 years ago) | Cite Book, Hadith Number, Narrator, and Scholarly Grading Authority | 2026-12-12 | `1.0.0-core` | Verified (`20` agreed-upon *Sahih* core hadiths with explicit grading authority) | **Permitted** | Copyrighted English translations (e.g., Darussalam) are strictly excluded. |
| **Classical Islamic Wisdom Sayings** | Primary Classical Works (*Hilyat al-Awliya*, *Siyar A'lam al-Nubala*, *Madarij al-Salikin*, *Al-Zuhd*, *Jami' Bayan al-'Ilm*) | Classical Primary Books (Public Domain) | Public Domain (Classical Arabic Works, >600 years post-mortem) | Cite Speaker, Book Title, and Attribution Status | 2026-12-12 | `1.0.0-core` | Verified (`15` primary-book-attested sayings across `10` categories) | **Permitted** | Zero social-media / unverified attributions admitted. |
| **Adhkar & Quranic/Prophetic Duas (Primary Sources)** | Direct Quranic Verses & *Sahih al-Bukhari* / *Sahih Muslim* / *Sunan* | Primary Quran & Hadith Texts | Public Domain (Primary Quranic & Classical Hadith Texts) | Cite exact Surah/Ayah or Hadith Book + Number + Takhrij | 2026-12-12 | `1.0.0-core` | Verified (`24` entries across all `9` categories with authentic repetition counts only) | **Permitted** | Sourced directly from primary Quran & Hadith texts — does NOT copy copyrighted commentary or Darussalam translations of *Hisn al-Muslim*. |

---

## 2. Conditional / Pending Official Package Datasets (Not Yet Bundled)

| Dataset Name | Source | Status | Requirement Before Bundling |
|---|---|---|---|
| **Full 6,236-Verse Tanzil Quran XML** | `https://tanzil.net/pub/download/` (`CC BY 3.0`) | **Ready for Local Drop-In** | Download `quran-uthmani.xml` locally to `assets/raw_islamic_sources/quran-uthmani.xml` and run `python tool/build_islamic_db.py --tanzil-xml assets/raw_islamic_sources/quran-uthmani.xml`. |
| **Al-Tafsir Al-Muyassar (KFGQPC)** | `https://qurancomplex.gov.sa/` | **Pending Official Package** | Obtain official KFGQPC release archive and archive its license terms before importing. |
| **Tafsir al-Sa'di (d. 1956 CE)** | Classical/Modern Saudi Publication | **Pending Digital Edition Audit** | Verify open-licensed digital edition free of modern publisher copyright before bundling. |

---

## 3. Excluded / Prohibited Sources (Do NOT Scrape or Bundle)

| Source | Reason for Exclusion |
|---|---|
| **Dorar.net (`dorar.net`)** | Proprietary database prohibiting automated scraping and bulk redistribution without written permission. |
| **King Saud University Quran (`quran.ksu.edu.sa`)** | No explicit open redistribution license for bundling its aggregated database into third-party Android APKs. |
| **Copyrighted Commentary / English Translations of *Hisn al-Muslim* (d. 2018) & Darussalam Hadith Translations** | Protected under active copyright; excluded from Quotely. |
