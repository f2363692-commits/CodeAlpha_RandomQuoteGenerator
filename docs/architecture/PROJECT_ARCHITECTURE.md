# Quotely — Project Architecture

## 1. Overview

**Quotely** (`CodeAlpha_RandomQuoteGenerator`) is an independent, offline-first, bilingual (Arabic & English) Flutter application designed for discovering, reading, copying, and sharing curated quotations.

The architecture follows a strict **Feature-First** organization with clear separation between **Presentation**, **Domain**, and **Data** layers, zero backend dependencies, and complete offline operability.

---

## 2. Technology Stack

| Layer | Technology | Version (Resolved) |
|---|---|---|
| Framework | Flutter / Dart | `3.41.7` / `3.11.5` |
| State Management & DI | `flutter_riverpod` | `2.6.1` |
| Local Database | `drift` + `sqlite3` + `sqlite3_flutter_libs` | `2.28.2` / `2.9.4` / `0.5.42` |
| Full-Text Search | SQLite FTS5 (`quotes_fts` + triggers) | Built into SQLite |
| Routing | `go_router` | `17.3.0` |
| Preferences & Daily Quote | `shared_preferences` | `2.5.6` |
| Localization | `flutter_localizations` + `intl` (ARB) | `0.20.2` |
| Native Sharing | `share_plus` | `12.0.2` |
| Code Generation | `drift_dev` + `build_runner` | `2.28.0` / `2.5.4` |
| Testing | `flutter_test` + `mocktail` | `1.0.5` |

---

## 3. Directory Structure

```text
lib/
  app/
    app.dart                           # Root MaterialApp.router wired to locale & theme
  core/
    database/
      tables.dart                      # Unified Drift schema (7 tables + indexes)
      app_database.dart                # Drift DB, FTS5 virtual table, triggers, queries
      app_database.g.dart              # Generated Drift code
      database_connection.dart         # Pre-populated seed DB copy-on-first-run loader
      database_providers.dart          # Riverpod AppDatabase provider
      quote_seed_importer.dart         # Validated, idempotent JSON -> SQLite importer
    localization/
      l10n/
        app_en.arb                     # English strings
        app_ar.arb                     # Arabic strings
        app_localizations*.dart        # Generated l10n delegates
    routing/
      app_router.dart                  # GoRouter configuration
    theme/
      app_theme.dart                   # Editorial Light & Dark themes (AR/EN typography)
    utilities/
      search_normalizer.dart           # Arabic/English/mixed search normalization
  features/
    home/
      presentation/
        home_controller.dart           # HomeState & HomeController (Riverpod)
        home_screen.dart               # Editorial Home Screen (Phase 2)
        widgets/
          daily_quote_card.dart        # Stable Daily Quote card
          featured_quote_card.dart     # Hero Random Quote card with AnimatedSwitcher
          display_mode_sheet.dart      # Display mode selector bottom sheet
    quotes/
      data/
        quotes_repository.dart         # Abstract contract + DriftQuotesRepository
        daily_quote_storage.dart       # SharedPreferencesDailyQuoteStorage (localDate + quoteId)
      domain/
        quote_selection_service.dart   # Random selection, non-repeat, Daily Quote stability
        quote_text_resolver.dart       # Language eligibility, display modes, share formatting
      presentation/
        quotes_providers.dart          # Riverpod providers for quotes domain
    settings/
      data/
        settings_repository.dart       # Persisted language, theme, and display mode
      domain/
        app_settings.dart              # QuoteDisplayMode enum & AppSettings model
      presentation/
        settings_providers.dart        # AppSettingsNotifier & providers
    sharing/
      data/
        quote_share_service.dart       # Clipboard & native SharePlus abstraction
  main.dart                            # ProviderScope bootstrap with SharedPreferences
```

---

## 4. Architectural Decisions & Scope Boundaries

1. **Offline-First Startup:** On first launch, `openQuotelyDatabase()` copies `assets/db/quotely_seed.db` into the app's documents directory. All features execute locally with zero network requests.
2. **Unified `quotes` Table:** Editorial (`origin = 'editorial'`) and user-created (`origin = 'user'`) quotations share a single table, ensuring unified Favorites, History, and FTS5 search without `UNION` queries.
3. **Strict Language Governance:** `QuoteTextResolver` and `AppDatabase.getEligibleQuotesForLanguage` enforce SRS Section 2.5 — quotations missing text in the selected language are excluded rather than silently rendered in another language.
4. **Deferred Features (Out of Phase 1 & 2 Scope):** Discover UI, Favorites UI, Search UI, History UI, Local Notifications, and Quote Image Generator are intentionally deferred to Phase 3+, while their underlying database tables and FTS5 index are already prepared.
