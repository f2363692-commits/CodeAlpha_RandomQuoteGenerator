import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/widgets/quotely_shared_widgets.dart';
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
                      QuotelyScreenHeader(
                        eyebrow: settings.isArabic
                            ? 'مجموعتك الخاصة'
                            : 'SAVED COLLECTION',
                        title: l10n.favoritesTitle,
                      ),
                      const SizedBox(height: 12),
                      QuotelySearchField(
                        fieldKey: const Key('favorites_search_field'),
                        controller: _searchController,
                        hintText: l10n.favoritesSearchHint,
                        onChanged: (value) {
                          ref
                                  .read(favoritesSearchQueryProvider.notifier)
                                  .state =
                              value;
                        },
                        onClear: () {
                          ref
                                  .read(favoritesSearchQueryProvider.notifier)
                                  .state =
                              '';
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: favoritesAsync.when(
                    loading: () => const QuotelyLoadingState(),
                    error: (_, _) =>
                        QuotelyErrorState(message: l10n.errorLoadingQuotes),
                    data: (items) {
                      if (items.isEmpty) {
                        return QuotelyEmptyState(
                          icon: Icons.favorite_outline_rounded,
                          title: query.trim().isEmpty
                              ? l10n.favoritesEmptyTitle
                              : l10n.searchNoResultsTitle,
                          subtitle: query.trim().isEmpty
                              ? l10n.favoritesEmptySubtitle
                              : l10n.searchNoResultsSubtitle,
                        );
                      }

                      return ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final details = items[index];
                          final resolved =
                              QuoteTextResolver.resolve(
                                details: details,
                                languageCode: settings.languageCode,
                                displayMode: settings.displayMode,
                              ) ??
                              (details.quote.originalLanguage == 'hi'
                                  ? QuoteTextResolver.resolve(
                                      details: details,
                                      languageCode: 'hi',
                                      displayMode: settings.displayMode,
                                    )
                                  : null);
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
