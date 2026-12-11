import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/favorites/presentation/favorites_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/widgets/quote_list_card.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';

/// Persisted Favorites screen with in-favorites search, undoable removal,
/// and copy/share actions.
class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(favoritesSearchQueryProvider),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final query = ref.watch(favoritesSearchQueryProvider);
    final favoritesAsync = ref.watch(favoriteQuotesProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.favoritesTitle,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: scheme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        key: const Key('favorites_search_field'),
                        controller: _searchController,
                        onChanged: (value) {
                          ref
                                  .read(favoritesSearchQueryProvider.notifier)
                                  .state =
                              value;
                        },
                        decoration: InputDecoration(
                          hintText: l10n.favoritesSearchHint,
                          prefixIcon: const Icon(Icons.search_rounded),
                          suffixIcon: query.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded),
                                  onPressed: () {
                                    _searchController.clear();
                                    ref
                                            .read(
                                              favoritesSearchQueryProvider
                                                  .notifier,
                                            )
                                            .state =
                                        '';
                                  },
                                )
                              : null,
                          filled: true,
                          fillColor: scheme.surface,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: scheme.outline),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: scheme.outline),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: favoritesAsync.when(
                    loading: () => const Center(
                      child: CircularProgressIndicator.adaptive(),
                    ),
                    error: (_, _) =>
                        Center(child: Text(l10n.errorLoadingQuotes)),
                    data: (items) {
                      if (items.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(28),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.favorite_outline_rounded,
                                  size: 44,
                                  color: scheme.secondary,
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  query.trim().isEmpty
                                      ? l10n.favoritesEmptyTitle
                                      : l10n.searchNoResultsTitle,
                                  style: theme.textTheme.titleMedium,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  query.trim().isEmpty
                                      ? l10n.favoritesEmptySubtitle
                                      : l10n.searchNoResultsSubtitle,
                                  style: theme.textTheme.bodyMedium,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      return ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final details = items[index];
                          final resolved = QuoteTextResolver.resolve(
                            details: details,
                            languageCode: settings.languageCode,
                            displayMode: settings.displayMode,
                          );
                          if (resolved == null) return const SizedBox.shrink();

                          return QuoteListCard(
                            details: details,
                            resolved: resolved,
                            onToggleFavorite: () async {
                              final actions = ref.read(libraryActionsProvider);
                              await actions.toggleFavorite(details.quote.id);
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.favoriteRemoved),
                                    behavior: SnackBarBehavior.floating,
                                    action: SnackBarAction(
                                      label: l10n.undo,
                                      onPressed: () {
                                        actions.toggleFavorite(
                                          details.quote.id,
                                        );
                                      },
                                    ),
                                  ),
                                );
                            },
                            onCopy: () async {
                              await ref
                                  .read(quoteShareServiceProvider)
                                  .copyText(resolved.formatForSharing());
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.copiedToClipboard),
                                    behavior: SnackBarBehavior.floating,
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                            },
                            onShare: () {
                              ref
                                  .read(quoteShareServiceProvider)
                                  .shareText(
                                    resolved.formatForSharing(),
                                    subject: resolved.authorName,
                                  );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
