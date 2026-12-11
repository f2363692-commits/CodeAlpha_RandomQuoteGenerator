# Quotely — Test & Verification Results

## 1. Static Analysis & Formatting

| Command | Exit Code | Result |
|---|---|---|
| `dart format .` | `0` | 35 files checked, 0 formatting issues |
| `flutter pub get --offline` | `0` | All 120 dependencies resolved cleanly from `E:\.pub-cache` |
| `dart run build_runner build --delete-conflicting-outputs` | `0` | Generated `app_database.g.dart` cleanly |
| `flutter gen-l10n` | `0` | Generated `app_localizations*.dart` (`ar`, `en`) |
| `flutter analyze --no-pub` | `0` | `No issues found!` |

---

## 2. Automated Test Suite (`flutter test --no-pub --reporter expanded`)

- **Command:** `$env:NO_PROXY="127.0.0.1,localhost"; flutter test --no-pub --reporter expanded`
- **Total Executed:** `32` tests
- **Passed:** `32 / 32` (`EXIT=0`)
- **Failed:** `0`

### Real Integration, Database, Pipeline, Unit & Widget Tests (30 tests — No Mocks for DB/Logic)

| Test Suite | File | Count | Coverage |
|---|---|---|---|
| Arabic & Mixed Search Normalization | `test/unit/search_normalizer_test.dart` | 8 | Tashkeel/tatweel stripping without mutating original, Alef unification, Alef Maksura, Hamza handling, strict `ة` vs `ه` preservation, English & mixed text, FTS5 query building |
| FTS5 Triggers & DB Integrity | `test/database/app_database_fts_test.dart` | 8 | Real in-memory SQLite FTS5 insert/search/update/delete, `ة` distinction in FTS5, mixed AR+EN FTS5 search, direct Drift INSERT/UPDATE/DELETE trigger sync without duplicates, FK enforcement, cascade delete on favorites & history, history deduplication, missing translation exclusion |
| Quote Text Resolver | `test/unit/quote_text_resolver_test.dart` | 4 | Missing translation exclusion, no duplicate text in `originalAndTranslation` when languages match, secondary original when languages differ, Copy/Share formatting |
| Quote Selection Service (Real DB + Prefs) | `test/unit/quote_selection_service_test.dart` | 4 | Single-item collection handling, no immediate repeat across 15 draws, Daily Quote stability across restarts + mid-day DB additions + AR/EN switch, Daily Quote rollover on local date change |
| JSON Content Pipeline & Pre-Populated DB | `test/pipeline/quote_seed_importer_test.dart` | 3 | Validation & rejection of non-redistributable licenses / missing sources, deduplication & idempotency, real `assets/data/quotes_seed.json` import (161 quotes), opening real `assets/db/quotely_seed.db` in Drift with live AR & EN FTS5 queries |
| Phase 2 Editorial Home Widget Tests | `test/widget_test.dart` | 3 | Initial English LTR + switch to Arabic RTL, New Quote button on mobile viewport (`430x932`), Light/Dark toggle + Display Mode bottom sheet + Copy SnackBar + Share payload verification |

### Isolated Mock Tests (2 tests — Strictly Separated in `test/mocks/`)

| Test Suite | File | Count | Coverage |
|---|---|---|---|
| Quote Selection Service (Mocktail) | `test/mocks/quote_selection_mock_test.dart` | 2 | Verifies repository delegation, previous-quote exclusion, and `DailyQuoteStorage.write()` invocation in isolation |

---

## 3. Pipeline Verification (`tool/build_quotes_db.py`)

- Fresh build (`python tool/build_quotes_db.py`): `input=161, accepted=161, duplicates=0, rejected=0, db_quotes=161, db_fts=161`
- Idempotent re-run (`python tool/build_quotes_db.py --append`): `input=161, accepted=0, duplicates=161, rejected=0, db_quotes=161, db_fts=161`
