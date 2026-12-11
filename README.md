# Quotely (`CodeAlpha_RandomQuoteGenerator`)

**Quotely** is an offline-first, bilingual (Arabic & English) Flutter application for discovering, reading, searching, saving, creating, and sharing curated quotations, wisdom, proverbs, and literary or scientific sayings.

---

## Key Features

- **Offline-First Architecture:** Pre-populated SQLite database (`assets/db/quotely_seed.db`) copied on first launch — zero mandatory internet connection, zero backend, zero accounts.
- **Curated & Audited Bilingual Library:** `118` primary-source-attested public-domain and classical Arabic proverb quotations distributed across all `15` categories, with separated `original_work_rights`, `translation_rights`, `license_evidence`, `source_name_ar`, and `authors.source_reference`.
- **Editorial Home Experience:** Random Quote on launch, `New Quote` with immediate non-repetition, stable local-day `Daily Quote` persisting across restarts and updating on `AppLifecycleState.resumed`, and 3 quotation display modes (`App Language Only`, `Translation Only`, `Original + Translation` without duplication).
- **Discover & 15 Categories:** Featured verified editorial showcase and bilingual category browsing with live quote counts.
- **Advanced Bilingual FTS5 Search:** Instant local full-text search across Arabic, English, and mixed queries (quote text, author, category) with custom Arabic normalization preserving `ة` distinct from `ه` and leaving original texts untouched.
- **Favorites & Reading History:** Drift-persisted favorites (with in-favorites search and Undo removal) and chronological viewing history (with consecutive-duplicate prevention and clear confirmation).
- **Personal User Quotes:** Add, edit, and delete personal quotations with `.trim()` validation, optional author attribution clearly separated from verified editorial content, and automatic FTS5 sync.
- **Offline Quote Image Studio:** `RepaintBoundary`-based local PNG generator with 5 Light/Dark editorial templates, adaptive typography for long Arabic/English/mixed texts, `1:1` and `4:5` ratios, local save, and native sharing.
- **Optional Daily Local Notifications:** Android 13+ permission-aware local reminders with boot persistence, single-ID duplicate prevention, and automatic timezone/language rescheduling.
- **Localization & Theming:** Full Arabic (`RTL`) & English (`LTR`) support, Light / Dark / System editorial themes, and Unicode BiDi-isolated Copy & Share formatting.

---

## Tech Stack

- **Flutter / Dart** (`3.41.7` / `3.11.5`)
- **Riverpod** (`flutter_riverpod`)
- **Drift + SQLite + FTS5** (`drift`, `sqlite3`, `sqlite3_flutter_libs`)
- **GoRouter** (`go_router` with `StatefulShellRoute.indexedStack`)
- **Flutter Localization** (`flutter_localizations`, `intl`, ARB)
- **SharedPreferences**, **Share Plus**, **Flutter Local Notifications**, **Timezone**

---

## Development & Verification Commands

```powershell
# Rebuild pre-populated SQLite DB from curated JSON (idempotent)
python tool/build_quotes_db.py

# Code generation & localizations
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs

# Format, static analysis, and automated tests
dart format --set-exit-if-changed .
flutter analyze --no-pub
flutter test --no-pub

# Securely create a production Release Keystore (outside Git)
.\tool\create_release_keystore.ps1

# Build Android Release APK
flutter build apk --release --no-pub
```

---

## Architecture & Audit Documentation

Full architecture, database schema, content pipeline, licensing, and audit reports are maintained in [`docs/architecture/`](docs/architecture/).
