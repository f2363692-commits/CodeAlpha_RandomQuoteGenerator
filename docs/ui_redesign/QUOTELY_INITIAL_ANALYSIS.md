# Quotely — Initial Project Analysis

**Project Path:** `E:\CodeAlpha_RandomQuoteGenerator`  
**Framework:** Flutter `3.41.7` (Dart, Material 3) · Offline-First Android Release (`com.quotely.quotely`)  
**State Management & Routing:** `flutter_riverpod` + `go_router` (`StatefulShellRoute.indexedStack`, 5 tabs)  
**Persistence:** Dual SQLite/Drift architecture — `quotely.db` (5,582 verified quotes across AR/EN/HI, 19 hierarchical categories, 9,204 quote-category links, FTS5 search, Favorites, History, User Quotes, Daily Quote) + `islamic_library.db` (6,236 verbatim Uthmani Quran verses, Tafsir, Hadith, Adhkar, Islamic Wisdom).  
**Localization:** Arabic (RTL), English (LTR), Hindi (LTR) via `AppLocalizations` + `appSettingsProvider`.

## Existing Screen Inventory (18 `Scaffold` Screens)
1. **Navigation Shell:** `lib/core/routing/app_router.dart` (5 tabs: Home, Discover, Search, Favorites, Library).
2. **Core Quote Screens:** `HomeScreen` (Daily Quote, Unified 7-Section Dynamic Discovery Card, Random Quote), `FavoritesScreen`, `SearchScreen`, `LibraryScreen` (My Quotes + History), `DiscoverScreen`, `CategoryQuotesScreen`.
3. **Detail & Utility Sheets/Screens:** `QuoteProvenanceSheet`, `DisplayModeSheet`, `UserQuoteEditorSheet`, `QuoteImageGeneratorScreen` (4 local templates + `RepaintBoundary` PNG export), `LocalImportScreen` (JSON/CSV), `SettingsScreen` (Language, Theme, Daily Notifications, Lock Screen Quote Card overlay, Hybrid Sync, About & Privacy).
4. **Islamic Library Screens:** `IslamicLibraryHomeScreen`, `QuranSurahsScreen`, `QuranReaderScreen`, `AyahDetailsScreen`, `TafsirSelectionScreen`, `TafsirDetailsScreen`, `HadithListScreen`, `HadithDetailsScreen`.
5. **Native Android Overlay:** `LockScreenOverlayService.kt` + `LockScreenQuoteReceiver.kt` + `QuotelyApplication.kt` (centered Material overlay card on unlock).

## Preserved Non-Negotiable Constraints
- Preserve all 5 tabs, Dual-DB integrity, 5,582 quotes + 6,236 Quran verses, offline-first operation, Package ID, Keystore/signing, and all 97 existing tests.
