import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/discover/presentation/discover_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/widgets/quote_list_card.dart';
import 'package:quotely/features/search/presentation/search_providers.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';

/// Advanced offline bilingual FTS5 Search screen with category & origin filters.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: ref.read(searchFilterProvider).query,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clearAll() {
    _controller.clear();
    ref.read(searchFilterProvider.notifier).state = const SearchFilterState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final filter = ref.watch(searchFilterProvider);
    final categoriesAsync = ref.watch(categoriesWithCountsProvider);
    final resultsAsync = ref.watch(searchResultsProvider);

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
                        l10n.searchTitle,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: scheme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        key: const Key('search_input_field'),
                        controller: _controller,
                        textInputAction: TextInputAction.search,
                        onChanged: (value) {
                          ref.read(searchFilterProvider.notifier).state = filter
                              .copyWith(query: value);
                        },
                        decoration: InputDecoration(
                          hintText: l10n.searchHint,
                          prefixIcon: const Icon(Icons.search_rounded),
                          suffixIcon: filter.query.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded),
                                  onPressed: () {
                                    _controller.clear();
                                    ref
                                        .read(searchFilterProvider.notifier)
                                        .state = filter.copyWith(
                                      query: '',
                                    );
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
                      const SizedBox(height: 10),

                      // Origin filter chips (All / Editorial / Personal)
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          ChoiceChip(
                            label: Text(l10n.filterAll),
                            selected: filter.origin == null,
                            onSelected: (_) {
                              ref.read(searchFilterProvider.notifier).state =
                                  filter.copyWith(clearOrigin: true);
                            },
                          ),
                          ChoiceChip(
                            label: Text(l10n.filterEditorial),
                            selected: filter.origin == 'editorial',
                            onSelected: (_) {
                              ref.read(searchFilterProvider.notifier).state =
                                  filter.copyWith(origin: 'editorial');
                            },
                          ),
                          ChoiceChip(
                            label: Text(l10n.filterPersonal),
                            selected: filter.origin == 'user',
                            onSelected: (_) {
                              ref.read(searchFilterProvider.notifier).state =
                                  filter.copyWith(origin: 'user');
                            },
                          ),
                          if (filter.hasActiveCriteria)
                            ActionChip(
                              label: Text(l10n.clearFilters),
                              onPressed: _clearAll,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Category filter chips strip
                categoriesAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (cats) => SizedBox(
                    height: 40,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      itemCount: cats.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final cat = cats[index].category;
                        final selected = filter.categoryId == cat.id;
                        final label = settings.isArabic
                            ? cat.nameAr
                            : cat.nameEn;
                        return FilterChip(
                          label: Text(label),
                          selected: selected,
                          onSelected: (isSelected) {
                            ref
                                .read(searchFilterProvider.notifier)
                                .state = isSelected
                                ? filter.copyWith(categoryId: cat.id)
                                : filter.copyWith(clearCategory: true);
                          },
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Search results area
                Expanded(
                  child: !filter.hasActiveCriteria
                      ? _EmptySearchPrompt(
                          title: l10n.searchEmptyPromptTitle,
                          subtitle: l10n.searchEmptyPromptSubtitle,
                        )
                      : resultsAsync.when(
                          loading: () => const Center(
                            child: CircularProgressIndicator.adaptive(),
                          ),
                          error: (_, _) =>
                              Center(child: Text(l10n.errorLoadingQuotes)),
                          data: (results) {
                            if (results.isEmpty) {
                              return _EmptySearchPrompt(
                                icon: Icons.search_off_rounded,
                                title: l10n.searchNoResultsTitle,
                                subtitle: l10n.searchNoResultsSubtitle,
                                actionLabel: l10n.clearFilters,
                                onAction: _clearAll,
                              );
                            }

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 4,
                                  ),
                                  child: Text(
                                    l10n.searchResultsCount(results.length),
                                    style: theme.textTheme.labelMedium,
                                  ),
                                ),
                                Expanded(
                                  child: ListView.separated(
                                    padding: const EdgeInsets.fromLTRB(
                                      20,
                                      8,
                                      20,
                                      24,
                                    ),
                                    itemCount: results.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(height: 12),
                                    itemBuilder: (context, index) {
                                      final details = results[index];
                                      final resolved =
                                          QuoteTextResolver.resolve(
                                            details: details,
                                            languageCode: settings.languageCode,
                                            displayMode: settings.displayMode,
                                          );
                                      if (resolved == null) {
                                        return const SizedBox.shrink();
                                      }

                                      return QuoteListCard(
                                        details: details,
                                        resolved: resolved,
                                        onToggleFavorite: () {
                                          ref
                                              .read(libraryActionsProvider)
                                              .toggleFavorite(details.quote.id);
                                        },
                                        onCopy: () async {
                                          await ref
                                              .read(quoteShareServiceProvider)
                                              .copyText(
                                                resolved.formatForSharing(),
                                              );
                                          if (!context.mounted) return;
                                          ScaffoldMessenger.of(context)
                                            ..hideCurrentSnackBar()
                                            ..showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  l10n.copiedToClipboard,
                                                ),
                                                behavior:
                                                    SnackBarBehavior.floating,
                                                duration: const Duration(
                                                  seconds: 2,
                                                ),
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
                                  ),
                                ),
                              ],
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

class _EmptySearchPrompt extends StatelessWidget {
  const _EmptySearchPrompt({
    this.icon = Icons.manage_search_rounded,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 44, color: theme.colorScheme.secondary),
            const SizedBox(height: 14),
            Text(
              title,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
