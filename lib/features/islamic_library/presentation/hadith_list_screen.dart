import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/islamic_library/domain/discovery_models.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Browse, search (Arabic + English FTS5), filter (collection, grade, saved),
/// and favorite all verified Prophetic Hadiths (`806` graded entries).
class HadithListScreen extends ConsumerStatefulWidget {
  const HadithListScreen({super.key});

  @override
  ConsumerState<HadithListScreen> createState() => _HadithListScreenState();
}

class _HadithListScreenState extends ConsumerState<HadithListScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(hadithFilterProvider).query,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearAll() {
    _searchController.clear();
    ref.read(hadithFilterProvider.notifier).state = const HadithFilterState();
  }

  Future<void> _toggleFavorite(HadithDiscoveryData item) async {
    final added = await ref
        .read(islamicLibraryRepositoryProvider)
        .toggleFavorite(contentType: 'hadith', contentId: item.hadith.id);
    ref.read(hadithRevisionProvider.notifier).state++;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(added ? l10n.favoriteAdded : l10n.favoriteRemoved),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isArabic = ref.watch(appSettingsProvider).isArabic;
    final filter = ref.watch(hadithFilterProvider);
    final booksAsync = ref.watch(hadithBooksProvider);
    final hadithsAsync = ref.watch(filteredHadithsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.hadithSectionTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: scheme.primary,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        key: const Key('hadith_search_field'),
                        controller: _searchController,
                        textInputAction: TextInputAction.search,
                        onChanged: (value) {
                          ref.read(hadithFilterProvider.notifier).state = filter
                              .copyWith(query: value);
                        },
                        decoration: InputDecoration(
                          hintText: l10n.hadithSearchHint,
                          prefixIcon: const Icon(Icons.search_rounded),
                          suffixIcon: filter.query.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded),
                                  onPressed: () {
                                    _searchController.clear();
                                    ref
                                        .read(hadithFilterProvider.notifier)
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
                      // Grade & Favorites filters
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            ChoiceChip(
                              key: const Key('hadith_grade_all'),
                              label: Text(l10n.hadithFilterAllGrades),
                              selected: filter.gradeFilter == null,
                              onSelected: (_) =>
                                  ref
                                      .read(hadithFilterProvider.notifier)
                                      .state = filter.copyWith(
                                    clearGrade: true,
                                  ),
                            ),
                            const SizedBox(width: 8),
                            ChoiceChip(
                              key: const Key('hadith_grade_sahih'),
                              label: Text(l10n.hadithFilterSahih),
                              selected: filter.gradeFilter == 'sahih',
                              onSelected: (selected) =>
                                  ref
                                      .read(hadithFilterProvider.notifier)
                                      .state = selected
                                  ? filter.copyWith(gradeFilter: 'sahih')
                                  : filter.copyWith(clearGrade: true),
                            ),
                            const SizedBox(width: 8),
                            ChoiceChip(
                              key: const Key('hadith_grade_hasan'),
                              label: Text(l10n.hadithFilterHasan),
                              selected: filter.gradeFilter == 'hasan',
                              onSelected: (selected) =>
                                  ref
                                      .read(hadithFilterProvider.notifier)
                                      .state = selected
                                  ? filter.copyWith(gradeFilter: 'hasan')
                                  : filter.copyWith(clearGrade: true),
                            ),
                            const SizedBox(width: 8),
                            FilterChip(
                              key: const Key('hadith_filter_favorites'),
                              avatar: Icon(
                                filter.favoritesOnly
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                size: 16,
                                color: filter.favoritesOnly
                                    ? scheme.error
                                    : null,
                              ),
                              label: Text(l10n.hadithFilterFavorites),
                              selected: filter.favoritesOnly,
                              onSelected: (selected) =>
                                  ref
                                      .read(hadithFilterProvider.notifier)
                                      .state = filter.copyWith(
                                    favoritesOnly: selected,
                                  ),
                            ),
                            if (filter.hasActiveFilters) ...[
                              const SizedBox(width: 8),
                              ActionChip(
                                label: Text(l10n.clearFilters),
                                onPressed: _clearAll,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Hadith Book filters
                      booksAsync.when(
                        loading: () => const SizedBox.shrink(),
                        error: (_, _) => const SizedBox.shrink(),
                        data: (books) => SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              ChoiceChip(
                                label: Text(l10n.hadithFilterAllBooks),
                                selected: filter.bookId == null,
                                onSelected: (_) =>
                                    ref
                                        .read(hadithFilterProvider.notifier)
                                        .state = filter.copyWith(
                                      clearBook: true,
                                    ),
                              ),
                              ...books.map(
                                (b) => Padding(
                                  padding: const EdgeInsetsDirectional.only(
                                    start: 8,
                                  ),
                                  child: ChoiceChip(
                                    key: Key('hadith_book_${b.slug}'),
                                    label: Text(isArabic ? b.nameAr : b.nameEn),
                                    selected: filter.bookId == b.id,
                                    onSelected: (selected) =>
                                        ref
                                            .read(hadithFilterProvider.notifier)
                                            .state = selected
                                        ? filter.copyWith(bookId: b.id)
                                        : filter.copyWith(clearBook: true),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: hadithsAsync.when(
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
                                  Icons.search_off_rounded,
                                  size: 44,
                                  color: scheme.secondary,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  l10n.hadithNoResultsTitle,
                                  style: theme.textTheme.titleMedium,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  l10n.hadithNoResultsSubtitle,
                                  style: theme.textTheme.bodyMedium,
                                  textAlign: TextAlign.center,
                                ),
                                if (filter.hasActiveFilters) ...[
                                  const SizedBox(height: 14),
                                  OutlinedButton(
                                    onPressed: _clearAll,
                                    child: Text(l10n.clearFilters),
                                  ),
                                ],
                              ],
                            ),
                          ),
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
                              isArabic
                                  ? '${items.length} حديث موثق'
                                  : '${items.length} Verified Hadiths',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: scheme.secondary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.separated(
                              padding: const EdgeInsets.fromLTRB(20, 6, 20, 28),
                              physics: const BouncingScrollPhysics(),
                              itemCount: items.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final item = items[index];
                                return _HadithListCard(
                                  item: item,
                                  isArabic: isArabic,
                                  onTap: () => context.push(
                                    '/islamic-library/hadith/${item.hadith.id}',
                                  ),
                                  onToggleFavorite: () => _toggleFavorite(item),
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

class _HadithListCard extends StatelessWidget {
  const _HadithListCard({
    required this.item,
    required this.isArabic,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final HadithDiscoveryData item;
  final bool isArabic;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final hasEnglish =
        item.hadith.hadithTextEn != null &&
        item.hadith.hadithTextEn!.trim().isNotEmpty;
    final showEnglish = !isArabic && hasEnglish;

    final gradeText = item.gradings.isNotEmpty
        ? (!isArabic && (item.gradings.first.gradeEn ?? '').isNotEmpty
              ? item.gradings.first.gradeEn!
              : item.gradings.first.gradeAr)
        : l10n.hadithUnverifiedGrade;
    final gradeSource = item.gradings.isNotEmpty
        ? (!isArabic && (item.gradings.first.gradedByEn ?? '').isNotEmpty
              ? item.gradings.first.gradedByEn!
              : item.gradings.first.gradedByAr)
        : null;

    return Card(
      key: Key('hadith_card_${item.hadith.id}'),
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${!isArabic ? item.book.nameEn : item.book.nameAr} (${item.hadith.hadithNumber})',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (hasEnglish)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.secondary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              l10n.hadithBilingualLabel,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: scheme.secondary,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    key: Key('hadith_fav_${item.hadith.id}'),
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      item.isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: item.isFavorite ? scheme.error : null,
                    ),
                    onPressed: onToggleFavorite,
                  ),
                ],
              ),
              if (showEnglish &&
                  item.hadith.titleEn != null &&
                  item.hadith.titleEn!.trim().isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  item.hadith.titleEn!,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: scheme.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
              const SizedBox(height: 8),
              if (showEnglish)
                Text(
                  item.hadith.hadithTextEn!,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
                )
              else
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Text(
                    item.hadith.hadithTextAr,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(height: 1.8),
                  ),
                ),
              const SizedBox(height: 10),
              Text(
                gradeSource != null
                    ? '${l10n.hadithGradeLabel}: $gradeText — $gradeSource'
                    : '${l10n.hadithGradeLabel}: $gradeText',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
