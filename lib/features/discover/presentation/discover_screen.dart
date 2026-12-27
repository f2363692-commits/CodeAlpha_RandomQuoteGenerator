import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/core/widgets/quotely_shared_widgets.dart';
import 'package:quotely/features/discover/presentation/category_quotes_screen.dart';
import 'package:quotely/features/discover/presentation/discover_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/widgets/category_icon_mapper.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';

/// Editorial Discover screen showcasing featured verified quotations and
/// browsing across hierarchical bilingual/trilingual categories.
class DiscoverScreen extends ConsumerStatefulWidget {
  const DiscoverScreen({super.key});

  @override
  ConsumerState<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends ConsumerState<DiscoverScreen> {
  final TextEditingController _catSearchController = TextEditingController();
  String _catQuery = '';

  @override
  void dispose() {
    _catSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final featuredAsync = ref.watch(featuredEditorialQuotesProvider);
    final categoriesAsync = ref.watch(categoriesWithCountsProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
                  sliver: SliverToBoxAdapter(
                    child: QuotelyScreenHeader(
                      eyebrow: settings.isArabic
                          ? 'مكتبة المعرفة'
                          : 'EXPLORE LIBRARY',
                      title: l10n.discoverTitle,
                      subtitle: l10n.discoverSubtitle,
                    ),
                  ),
                ),

                // Prominent Islamic Library Bento Hero Card (Option A)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                  sliver: SliverToBoxAdapter(
                    child: QuotelyEditorialCard(
                      key: const Key('discover_islamic_library_card'),
                      padding: const EdgeInsets.all(20),
                      gradient: const LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [Color(0xFF23474B), Color(0xFF152C2F)],
                      ),
                      onTap: () => context.push('/islamic-library'),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFFE0B86A,
                              ).withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(
                                  0xFFE0B86A,
                                ).withValues(alpha: 0.35),
                              ),
                            ),
                            child: const Icon(
                              Icons.menu_book_rounded,
                              color: Color(0xFFE0B86A),
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    settings.isArabic
                                        ? 'القرآن • التفسير • الحديث'
                                        : 'QURAN • TAFSIR • HADITH',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: const Color(0xFFE0B86A),
                                          fontWeight: FontWeight.w700,
                                          fontSize: 10.5,
                                        ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  l10n.islamicLibraryTitle,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: const Color(0xFFF9F6F0),
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  l10n.islamicLibrarySubtitle,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: const Color(
                                      0xFFF9F6F0,
                                    ).withValues(alpha: 0.84),
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: Color(0xFFF9F6F0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Featured Editorial Section
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      l10n.featuredEditorialSection,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: featuredAsync.when(
                    loading: () => const SizedBox(
                      height: 180,
                      child: Center(
                        child: CircularProgressIndicator.adaptive(),
                      ),
                    ),
                    error: (_, _) => const SizedBox.shrink(),
                    data: (items) {
                      if (items.isEmpty) return const SizedBox.shrink();
                      return SizedBox(
                        height: 215,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          scrollDirection: Axis.horizontal,
                          itemCount: items.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final details = items[index];
                            final resolved = QuoteTextResolver.resolve(
                              details: details,
                              languageCode: settings.languageCode,
                              displayMode: settings.displayMode,
                            );
                            if (resolved == null) {
                              return const SizedBox.shrink();
                            }

                            return SizedBox(
                              width: 285,
                              child: Card(
                                margin: EdgeInsets.zero,
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              resolved.categoryName,
                                              style: theme.textTheme.labelMedium
                                                  ?.copyWith(
                                                    color: scheme.secondary,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          IconButton(
                                            visualDensity:
                                                VisualDensity.compact,
                                            icon: Icon(
                                              details.isFavorite
                                                  ? Icons.favorite_rounded
                                                  : Icons
                                                        .favorite_border_rounded,
                                              size: 18,
                                              color: details.isFavorite
                                                  ? scheme.error
                                                  : null,
                                            ),
                                            onPressed: () {
                                              ref
                                                  .read(libraryActionsProvider)
                                                  .toggleFavorite(
                                                    details.quote.id,
                                                  );
                                            },
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Expanded(
                                        child: Directionality(
                                          textDirection:
                                              resolved.primaryLanguage == 'ar'
                                              ? TextDirection.rtl
                                              : TextDirection.ltr,
                                          child: Text(
                                            '“${resolved.primaryText}”',
                                            maxLines: 4,
                                            overflow: TextOverflow.ellipsis,
                                            style: theme.textTheme.bodyLarge
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  height:
                                                      resolved.primaryLanguage ==
                                                          'ar'
                                                      ? 1.65
                                                      : 1.4,
                                                ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              '— ${resolved.authorName}',
                                              style: theme.textTheme.labelLarge
                                                  ?.copyWith(
                                                    color: scheme.primary,
                                                    fontSize: 13,
                                                  ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          IconButton(
                                            visualDensity:
                                                VisualDensity.compact,
                                            icon: const Icon(
                                              Icons.share_outlined,
                                              size: 17,
                                            ),
                                            onPressed: () {
                                              ref
                                                  .read(
                                                    quoteShareServiceProvider,
                                                  )
                                                  .shareText(
                                                    resolved.formatForSharing(),
                                                    subject:
                                                        resolved.authorName,
                                                  );
                                            },
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),

                // Categories Grid Header + Search
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        QuotelySectionHeader(title: l10n.categoriesSection),
                        const SizedBox(height: QuotelySpacing.sm),
                        QuotelySearchField(
                          controller: _catSearchController,
                          hintText: settings.isArabic
                              ? 'ابحث في التصنيفات...'
                              : 'Filter categories...',
                          onChanged: (v) => setState(
                            () => _catQuery = v.trim().toLowerCase(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Hierarchical Categories Grid (Parents + Subcategories)
                categoriesAsync.when(
                  loading: () =>
                      const SliverToBoxAdapter(child: QuotelyLoadingState()),
                  error: (_, _) => SliverToBoxAdapter(
                    child: QuotelyErrorState(message: l10n.errorLoadingQuotes),
                  ),
                  data: (allCategories) {
                    final categories = _catQuery.isEmpty
                        ? allCategories
                        : allCategories.where((entry) {
                            final c = entry.category;
                            return c.nameAr.toLowerCase().contains(_catQuery) ||
                                c.nameEn.toLowerCase().contains(_catQuery) ||
                                (c.nameHi?.toLowerCase().contains(_catQuery) ??
                                    false);
                          }).toList();

                    if (categories.isEmpty) {
                      return SliverToBoxAdapter(
                        child: QuotelyEmptyState(
                          icon: Icons.category_outlined,
                          title: l10n.searchNoResultsTitle,
                          subtitle: l10n.searchNoResultsSubtitle,
                          actionLabel: settings.isArabic
                              ? 'مسح الفلتر'
                              : 'Clear Filter',
                          onAction: () {
                            _catSearchController.clear();
                            setState(() => _catQuery = '');
                          },
                        ),
                      );
                    }

                    return SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                      sliver: SliverGrid(
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 210,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 1.22,
                            ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final entry = categories[index];
                          final cat = entry.category;
                          final label = settings.isArabic
                              ? cat.nameAr
                              : cat.nameEn;
                          final isSub = cat.parentId != null;

                          return QuotelyBentoTile(
                            key: Key('category_card_${cat.slug}'),
                            icon: iconForCategory(cat.icon),
                            title: label,
                            badgeText: '${entry.quoteCount}',
                            subtitle: l10n.categoryQuotesCount(
                              entry.quoteCount,
                            ),
                            accentColor: isSub
                                ? scheme.secondary
                                : scheme.primary,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      CategoryQuotesScreen(category: cat),
                                ),
                              );
                            },
                          );
                        }, childCount: categories.length),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
