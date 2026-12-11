# Quotely — Content Integrity & Licensing Report (Stage 2 Remediation)

- **Date:** 2026-12-11
- **Backup Preserved Before Modification:**
  - `backups/pre_remediation/quotes_seed.json.bak` (`129,250` bytes)
  - `backups/pre_remediation/quotely_seed.db.bak` (`307,200` bytes)
- **Production Dataset:** `assets/data/quotes_seed.json` (`v1.1.0-audited`) -> `assets/db/quotely_seed.db`
- **Quarantined Dataset (Not Deleted):** `assets/data/quarantined_quotes.json`

---

## 1. 1-by-1 Review Summary (161 Original Entries)

| Metric | Count | Notes |
|---|---|---|
| Total Reviewed from Backup | `161` | Every entry individually reviewed |
| **Approved in Production DB** | **`118`** | Primary-source-attested Pre-1928 PD works & secular Classical Arabic Proverbs |
| **Quarantined (Isolated, Not Deleted)** | **`43`** | Preserved in `assets/data/quarantined_quotes.json` with exact reasons |
| Categories Covered | `15 / 15` | Every SRS category retains `5`–`10` verified bilingual quotes |
| FTS5 Synced Rows | `118 / 118` | Verified in `quotely_seed.db` + Dart test |
| Idempotent Re-run (`--append`) | `0` new / `118` skipped | Zero duplicates on re-import |

### Approved Distribution Across All 15 SRS Categories
- `literature`: 10, `motivation`: 10
- `courage`: 9, `education`: 9, `life`: 9, `patience`: 9, `wisdom`: 9
- `friendship`: 8, `love`: 8
- `philosophy`: 7, `science`: 7
- `creativity`: 6, `happiness`: 6, `success`: 6
- `leadership`: 5

---

## 2. Quarantined Entries Breakdown (`43` Entries)

None of the excluded entries were deleted; all `43` are preserved in `assets/data/quarantined_quotes.json` and excluded from production SQLite until primary-source attribution and copyright status are conclusively resolved:

| Quarantine Category | Count | Summary of Examples |
|---|---|---|
| `misattributed` | `15` | Seneca -> Nietzsche; Dostoevsky -> Kierkegaard; Austen -> Washington Irving; Tolstoy -> Gandhi / Kozma Prutkov; Aristotle -> Will Durant / Rousseau; Emerson -> Muriel Strode / unverified; Franklin -> Xunzi; Socrates -> Plutarch; Da Vinci -> Goethe; Marcus Aurelius internet misattribution; Epictetus modern proverb; Gibran modern aphorism |
| `misattributed_and_copyright_risk` | `6` | Seneca -> Oprah Winfrey / Bernard Meltzer / Albert Schweitzer; Gibran -> Karl Barth / John Homer Miller; Da Vinci -> Clare Boothe Luce (1931) |
| `disputed_attribution` | `19` | Disputed/unverified attributions lacking confirmed primary text citations (Einstein *"Creativity is intelligence having fun"*, Galileo *"Measure what is measurable"*, Twain, Emerson, Ibn Sina, Marie Curie paraphrase, Confucius/Aristotle/Plato/Sun Tzu/Thoreau/Lao Tzu/Franklin/Al-Jahiz disputed paraphrases) |
| `misclassified_religious_text` | `2` | Prophetic Hadiths (`كُلُّكُمْ رَاعٍ...` and `الصَّبْرُ عِنْدَ الصَّدْمَةِ الْأُولَى`) removed from `Classical Arabic Proverb` bucket |
| `copyright_ambiguity` | `1` | Albert Einstein 1955 *LIFE Magazine* quote (*"The important thing is not to stop questioning"*) — US copyright status remains ambiguous until 2051 |

---

## 3. Separated Legal Documentation (Originals vs. Translations)

Schema & JSON now explicitly track rights for **original works** and **translations** separately on every quote (`quotes` table):
- `original_work_rights`: Explicit historical/legal basis for the original text (e.g., `Public Domain — Classical / Pre-1928 Original Work (Author: 915–965 CE)`, `Public Domain — Traditional Classical Arabic Heritage (Pre-1900)`, or for Einstein's 1929 *Saturday Evening Post* quote: `US Public Domain since Jan 1, 2025; Life+70 Public Domain since Jan 1, 2026`).
- `translation_rights`: Explicitly separated from original work rights (`CC0-1.0 — Original Arabic/English translation authored for Quotely and dedicated to Public Domain`, noting pre-1930 PD English editions or verbatim English originals where applicable).
- `license_evidence`: Primary work citation, author lifespan, and archival URL.
- `translator_attribution`: Explicit attribution separating Quotely CC0-1.0 translations from classical PD sources.

### Metadata Completeness Fixes
- **`sources.source_name_ar`:** Populated for **20 / 20** sources (`100%`).
- **`authors.source_reference`:** Populated for **36 / 36** authors (`100%`, previously `0 / 36`).
- **Translation Accuracy Fixes (`5` entries):**
  1. Al-Mutanabbi (`لولا المشقة...`): completed second hemistich in English.
  2. Al-Mutanabbi (`شر البلاد مكان لا صديق به...`): completed second hemistich in English.
  3. Al-Mutanabbi (`تهون علينا في المعالي نفوسنا...`): completed second hemistich in English.
  4. Shakespeare (`Be not afraid of greatness...`): completed third clause in Arabic.
  5. Victor Hugo (`To love another person is to see the face of God`): corrected literal Arabic rendering.

Verified by automated test in `test/pipeline/quote_seed_importer_test.dart`: every one of the 118 quotes in `assets/db/quotely_seed.db` has non-empty `originalWorkRights`, `translationRights`, `licenseEvidence`, `author.sourceReference`, and `source.sourceNameAr`.
