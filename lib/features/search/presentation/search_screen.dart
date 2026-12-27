import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/core/widgets/quotely_shared_widgets.dart';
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
                      QuotelyScreenHeader(
                        eyebrow: settings.isArabic
                            ? 'بحث فوري دون اتصال'
                            : 'OFFLINE FTS5 SEARCH',
                        title: l10n.searchTitle,
                      ),
                      const SizedBox(height: 12),
                      QuotelySearchField(
                        fieldKey: const Key('search_input_field'),
                        controller: _controller,
                        hintText: l10n.searchHint,
                        onChanged: (value) {
                          ref.read(searchFilterProvider.notifier).state = filter
                              .copyWith(query: value);
                        },
                        onClear: () {
                          ref.read(searchFilterProvider.notifier).state = filter
                              .copyWith(query: '');
                        },
                      ),
                      const SizedBox(height: 10),

                      // Single-row scrollable filter bar (Origin + Language)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            ChoiceChip(
                              label: Text(l10n.filterAll),
                              selected: filter.origin == null,
                              onSelected: (_) {
                                ref.read(searchFilterProvider.notifier).state =
                                    filter.copyWith(clearOrigin: true);
                              },
                            ),
                            const SizedBox(width: 6),
                            ChoiceChip(
                              label: Text(l10n.filterEditorial),
                              selected: filter.origin == 'editorial',
                              onSelected: (_) {
                                ref.read(searchFilterProvider.notifier).state =
                                    filter.copyWith(origin: 'editorial');
                              },
                            ),
                            const SizedBox(width: 6),
                            ChoiceChip(
                              label: Text(l10n.filterPersonal),
                              selected: filter.origin == 'user',
                              onSelected: (_) {
                                ref.read(searchFilterProvider.notifier).state =
                                    filter.copyWith(origin: 'user');
                              },
                            ),
                            Container(
                              width: 1,
                              height: 22,
                              margin: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              color: context.qColors.border,
                            ),
                            ChoiceChip(
                              key: const Key('search_lang_all'),
                              label: Text(l10n.searchLanguageFilterAll),
                              selected: filter.languageFilter == 'all',
                              onSelected: (selected) {
                                ref
                                    .read(searchFilterProvider.notifier)
                                    .state = selected
                                    ? filter.copyWith(languageFilter: 'all')
                                    : filter.copyWith(
                                        clearLanguageFilter: true,
                                      );
                              },
                            ),
                            const SizedBox(width: 6),
                            ChoiceChip(
                              key: const Key('search_lang_ar'),
                              label: const Text('العربية'),
                              selected: filter.languageFilter == 'ar',
                              onSelected: (selected) {
                                ref
                                    .read(searchFilterProvider.notifier)
                                    .state = selected
                                    ? filter.copyWith(languageFilter: 'ar')
                                    : filter.copyWith(
                                        clearLanguageFilter: true,
                                      );
                              },
                            ),
                            const SizedBox(width: 6),
                            ChoiceChip(
                              key: const Key('search_lang_en'),
                              label: const Text('English'),
                              selected: filter.languageFilter == 'en',
                              onSelected: (selected) {
                                ref
                                    .read(searchFilterProvider.notifier)
                                    .state = selected
                                    ? filter.copyWith(languageFilter: 'en')
                                    : filter.copyWith(
                                        clearLanguageFilter: true,
                                      );
                              },
                            ),
                            const SizedBox(width: 6),
                            ChoiceChip(
                              key: const Key('search_lang_hi'),
                              label: const Text('हिन्दी'),
                              selected: filter.languageFilter == 'hi',
                              onSelected: (selected) {
                                ref
                                    .read(searchFilterProvider.notifier)
                                    .state = selected
                                    ? filter.copyWith(languageFilter: 'hi')
                                    : filter.copyWith(
                                        clearLanguageFilter: true,
                                      );
                              },
                            ),
                            if (filter.hasActiveCriteria) ...[
                              const SizedBox(width: 6),
                              ActionChip(
                                label: Text(l10n.clearFilters),
                                onPressed: _clearAll,
                              ),
                            ],
                          ],
                        ),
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
                      ? QuotelyEmptyState(
                          icon: Icons.search_rounded,
                          title: l10n.searchEmptyPromptTitle,
                          subtitle: l10n.searchEmptyPromptSubtitle,
                        )
                      : resultsAsync.when(
                          loading: () => const QuotelyLoadingState(),
                          error: (_, _) => QuotelyErrorState(
                            message: l10n.errorLoadingQuotes,
                          ),
                          data: (results) {
                            if (results.isEmpty) {
                              return QuotelyEmptyState(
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
                                      final targetLang =
                                          (filter.languageFilter == 'ar' ||
                                              filter.languageFilter == 'en' ||
                                              filter.languageFilter == 'hi')
                                          ? filter.languageFilter!
                                          : settings.languageCode;
                                      final resolved =
                                          QuoteTextResolver.resolve(
                                            details: details,
                                            languageCode: targetLang,
                                            displayMode: settings.displayMode,
                                          ) ??
                                          QuoteTextResolver.resolve(
                                            details: details,
                                            languageCode:
                                                details.quote.originalLanguage,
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
