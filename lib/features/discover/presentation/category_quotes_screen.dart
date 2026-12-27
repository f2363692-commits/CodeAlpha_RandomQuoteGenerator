import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/core/widgets/quotely_shared_widgets.dart';
import 'package:quotely/features/discover/presentation/discover_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/widgets/quote_list_card.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';

/// Displays all eligible quotations within a selected category, with
/// multilingual description, dynamic count, subcategory navigation,
/// language filter, sort order, and in-category search.
class CategoryQuotesScreen extends ConsumerStatefulWidget {
  const CategoryQuotesScreen({super.key, required this.category});

  final Category category;

  @override
  ConsumerState<CategoryQuotesScreen> createState() =>
      _CategoryQuotesScreenState();
}

class _CategoryQuotesScreenState extends ConsumerState<CategoryQuotesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _langFilter = 'all'; // 'all' | 'ar' | 'en' | 'hi'
  bool _verifiedFirst = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _localizedCategoryName(Category c, String lang) {
    if (lang == 'ar') return c.nameAr;
    if (lang == 'hi' && (c.nameHi?.trim().isNotEmpty ?? false)) {
      return c.nameHi!;
    }
    return c.nameEn;
  }

  String? _localizedDescription(Category c, String lang) {
    if (lang == 'ar') return c.descriptionAr;
    if (lang == 'hi') return c.descriptionHi ?? c.descriptionEn;
    return c.descriptionEn;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final colors = context.qColors;
    final quotesAsync = ref.watch(categoryQuotesProvider(widget.category.id));
    final allCatsAsync = ref.watch(categoriesWithCountsProvider);

    final title = _localizedCategoryName(
      widget.category,
      settings.languageCode,
    );
    final desc = _localizedDescription(widget.category, settings.languageCode);

    final subcategories =
        allCatsAsync.valueOrNull
            ?.where((e) => e.category.parentId == widget.category.id)
            .toList() ??
        const <CategoryWithCount>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            tooltip: settings.isArabic ? 'الموثق أولًا' : 'Verified First',
            icon: Icon(
              _verifiedFirst ? Icons.verified_rounded : Icons.verified_outlined,
              color: _verifiedFirst ? colors.primary : null,
            ),
            onPressed: () => setState(() => _verifiedFirst = !_verifiedFirst),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: quotesAsync.when(
              loading: () => const QuotelyLoadingState(),
              error: (_, _) =>
                  QuotelyErrorState(message: l10n.errorLoadingQuotes),
              data: (items) {
                var filtered = items.where((item) {
                  if (_langFilter != 'all' &&
                      item.quote.originalLanguage != _langFilter) {
                    return false;
                  }
                  if (_query.isNotEmpty) {
                    final q = _query.toLowerCase();
                    final textMatch =
                        item.quote.originalText.toLowerCase().contains(q) ||
                        (item.quote.arabicTranslation?.toLowerCase().contains(
                              q,
                            ) ??
                            false) ||
                        (item.quote.englishTranslation?.toLowerCase().contains(
                              q,
                            ) ??
                            false);
                    final authorMatch =
                        item.author.nameAr.toLowerCase().contains(q) ||
                        item.author.nameEn.toLowerCase().contains(q);
                    if (!textMatch && !authorMatch) return false;
                  }
                  return true;
                }).toList();

                if (_verifiedFirst) {
                  filtered.sort((a, b) {
                    final av = a.quote.attributionStatus == 'verified' ? 0 : 1;
                    final bv = b.quote.attributionStatus == 'verified' ? 0 : 1;
                    return av.compareTo(bv);
                  });
                }

                return CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (desc != null && desc.trim().isNotEmpty) ...[
                              Text(
                                desc,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: colors.textSecondary),
                              ),
                              const SizedBox(height: QuotelySpacing.sm),
                            ],
                            Text(
                              l10n.categoryQuotesCount(filtered.length),
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            if (subcategories.isNotEmpty) ...[
                              const SizedBox(height: QuotelySpacing.md),
                              Wrap(
                                spacing: QuotelySpacing.sm,
                                runSpacing: QuotelySpacing.sm,
                                children: [
                                  for (final sub in subcategories)
                                    ActionChip(
                                      label: Text(
                                        '${_localizedCategoryName(sub.category, settings.languageCode)} (${sub.quoteCount})',
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute<void>(
                                            builder: (_) =>
                                                CategoryQuotesScreen(
                                                  category: sub.category,
                                                ),
                                          ),
                                        );
                                      },
                                    ),
                                ],
                              ),
                            ],
                            const SizedBox(height: QuotelySpacing.md),
                            QuotelySearchField(
                              controller: _searchController,
                              hintText: settings.isArabic
                                  ? 'ابحث داخل التصنيف...'
                                  : 'Search inside category...',
                              onChanged: (v) =>
                                  setState(() => _query = v.trim()),
                            ),
                            const SizedBox(height: QuotelySpacing.sm),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  for (final opt in [
                                    ('all', settings.isArabic ? 'الكل' : 'All'),
                                    ('ar', 'العربية'),
                                    ('en', 'English'),
                                    ('hi', 'हिन्दी'),
                                  ])
                                    Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                        end: QuotelySpacing.sm,
                                      ),
                                      child: ChoiceChip(
                                        label: Text(opt.$2),
                                        selected: _langFilter == opt.$1,
                                        onSelected: (_) => setState(
                                          () => _langFilter = opt.$1,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (filtered.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: QuotelyEmptyState(
                          icon: Icons.search_off_rounded,
                          title: l10n.emptyQuotesTitle,
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                        sliver: SliverList.separated(
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final details = filtered[index];
                            final resolved = QuoteTextResolver.resolve(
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
                              onToggleFavorite: () async {
                                final added = await ref
                                    .read(libraryActionsProvider)
                                    .toggleFavorite(details.quote.id);
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context)
                                  ..hideCurrentSnackBar()
                                  ..showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        added
                                            ? l10n.favoriteAdded
                                            : l10n.favoriteRemoved,
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                      duration: const Duration(seconds: 2),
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
                              onShare: () async {
                                await ref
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
        ),
      ),
    );
  }
}
