import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/features/discover/presentation/discover_screen.dart';
import 'package:quotely/features/favorites/presentation/favorites_screen.dart';
import 'package:quotely/features/home/presentation/home_screen.dart';
import 'package:quotely/features/islamic_library/presentation/ayah_details_screen.dart';
import 'package:quotely/features/islamic_library/presentation/hadith_details_screen.dart';
import 'package:quotely/features/islamic_library/presentation/hadith_list_screen.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_home_screen.dart';
import 'package:quotely/features/islamic_library/presentation/quran_reader_screen.dart';
import 'package:quotely/features/islamic_library/presentation/quran_surahs_screen.dart';
import 'package:quotely/features/islamic_library/presentation/tafsir_details_screen.dart';
import 'package:quotely/features/islamic_library/presentation/tafsir_selection_screen.dart';
import 'package:quotely/features/library/presentation/library_screen.dart';
import 'package:quotely/features/search/presentation/search_screen.dart';
import 'package:quotely/features/settings/presentation/settings_screen.dart';

/// Application GoRouter configuration with a 5-tab editorial shell:
/// Home, Discover, Search, Favorites, and My Library (My Quotes + History).
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _QuotelyNavigationShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/discover',
                name: 'discover',
                builder: (context, state) => const DiscoverScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                name: 'search',
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                name: 'favorites',
                builder: (context, state) => const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                name: 'library',
                builder: (context, state) => const LibraryScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/islamic-library',
        name: 'islamicLibrary',
        builder: (context, state) => const IslamicLibraryHomeScreen(),
      ),
      GoRoute(
        path: '/islamic-library/quran',
        name: 'quranSurahs',
        builder: (context, state) => const QuranSurahsScreen(),
      ),
      GoRoute(
        path: '/islamic-library/quran/surah/:surahId',
        name: 'quranReader',
        builder: (context, state) {
          final surahId =
              int.tryParse(state.pathParameters['surahId'] ?? '') ?? 1;
          final ayah = int.tryParse(state.uri.queryParameters['ayah'] ?? '');
          return QuranReaderScreen(surahId: surahId, initialAyahNumber: ayah);
        },
      ),
      GoRoute(
        path: '/islamic-library/quran/ayah/:surahId/:ayahNumber',
        name: 'ayahDetails',
        builder: (context, state) {
          final surahId =
              int.tryParse(state.pathParameters['surahId'] ?? '') ?? 1;
          final ayahNumber =
              int.tryParse(state.pathParameters['ayahNumber'] ?? '') ?? 1;
          return AyahDetailsScreen(surahId: surahId, ayahNumber: ayahNumber);
        },
      ),
      GoRoute(
        path: '/islamic-library/tafsir/select',
        name: 'tafsirSelection',
        builder: (context, state) {
          final surahId = int.tryParse(
            state.uri.queryParameters['surahId'] ?? '',
          );
          final ayahNumber = int.tryParse(
            state.uri.queryParameters['ayahNumber'] ?? '',
          );
          return TafsirSelectionScreen(
            surahId: surahId,
            ayahNumber: ayahNumber,
          );
        },
      ),
      GoRoute(
        path: '/islamic-library/tafsir/:surahId/:ayahNumber',
        name: 'tafsirDetails',
        builder: (context, state) {
          final surahId =
              int.tryParse(state.pathParameters['surahId'] ?? '') ?? 1;
          final ayahNumber =
              int.tryParse(state.pathParameters['ayahNumber'] ?? '') ?? 1;
          final sourceId = int.tryParse(
            state.uri.queryParameters['sourceId'] ?? '',
          );
          return TafsirDetailsScreen(
            surahId: surahId,
            ayahNumber: ayahNumber,
            tafsirSourceId: sourceId,
          );
        },
      ),
      GoRoute(
        path: '/islamic-library/hadith',
        name: 'hadithList',
        builder: (context, state) => const HadithListScreen(),
      ),
      GoRoute(
        path: '/islamic-library/hadith/:hadithId',
        name: 'hadithDetails',
        builder: (context, state) {
          final hadithId =
              int.tryParse(state.pathParameters['hadithId'] ?? '') ?? 0;
          return HadithDetailsScreen(hadithId: hadithId);
        },
      ),
    ],
  );
});

class _QuotelyNavigationShell extends StatelessWidget {
  const _QuotelyNavigationShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onSelect(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qColors;

    return LayoutBuilder(
      builder: (context, constraints) {
        final useRail = constraints.maxWidth >= QuotelySpacing.tabletBreakpoint;

        if (useRail) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: navigationShell.currentIndex,
                  onDestinationSelected: _onSelect,
                  labelType: NavigationRailLabelType.all,
                  destinations: [
                    NavigationRailDestination(
                      icon: const Icon(Icons.auto_stories_outlined),
                      selectedIcon: const Icon(Icons.auto_stories_rounded),
                      label: Text(l10n.navHome),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.explore_outlined),
                      selectedIcon: const Icon(Icons.explore_rounded),
                      label: Text(l10n.navDiscover),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.search_rounded),
                      selectedIcon: const Icon(Icons.search_rounded),
                      label: Text(l10n.navSearch),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.favorite_outline_rounded),
                      selectedIcon: const Icon(Icons.favorite_rounded),
                      label: Text(l10n.navFavorites),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.bookmarks_outlined),
                      selectedIcon: const Icon(Icons.bookmarks_rounded),
                      label: Text(l10n.navLibrary),
                    ),
                  ],
                ),
                VerticalDivider(width: 1, thickness: 1, color: colors.border),
                Expanded(child: navigationShell),
              ],
            ),
          );
        }

        return Scaffold(
          body: navigationShell,
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: colors.border.withValues(alpha: 0.85)),
              ),
            ),
            child: NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onSelect,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.auto_stories_outlined),
                  selectedIcon: const Icon(Icons.auto_stories_rounded),
                  label: l10n.navHome,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.explore_outlined),
                  selectedIcon: const Icon(Icons.explore_rounded),
                  label: l10n.navDiscover,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.search_rounded),
                  selectedIcon: const Icon(Icons.search_rounded),
                  label: l10n.navSearch,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.favorite_outline_rounded),
                  selectedIcon: const Icon(Icons.favorite_rounded),
                  label: l10n.navFavorites,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.bookmarks_outlined),
                  selectedIcon: const Icon(Icons.bookmarks_rounded),
                  label: l10n.navLibrary,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
