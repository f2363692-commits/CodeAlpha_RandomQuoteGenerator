import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/utilities/search_normalizer.dart';
import 'package:quotely/features/islamic_library/domain/islamic_models.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

enum _SurahFilter { all, available, meccan, medinan }

/// Screen 2 of Phase 3: Ordered list of all 114 Quran Surahs with real-time
/// availability badges, revelation filters, and live Arabic FTS5 Quran search.
class QuranSurahsScreen extends ConsumerStatefulWidget {
  const QuranSurahsScreen({super.key});

  @override
  ConsumerState<QuranSurahsScreen> createState() => _QuranSurahsScreenState();
}

class _QuranSurahsScreenState extends ConsumerState<QuranSurahsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  _SurahFilter _filter = _SurahFilter.all;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _revelationLabel(String type, AppLocalizations l10n) {
    return switch (type) {
      'meccan' => l10n.revelationMeccan,
      'medinan' => l10n.revelationMedinan,
      _ => l10n.revelationDisputed,
    };
  }

  List<SurahWithAvailability> _applySurahFilters(
    List<SurahWithAvailability> items,
  ) {
    final normalizedQuery = SearchNormalizer.normalizeMixed(_query);
    return items.where((item) {
      switch (_filter) {
        case _SurahFilter.available:
          if (!item.hasAnyVerses) return false;
        case _SurahFilter.meccan:
          if (item.surah.revelationType != 'meccan') return false;
        case _SurahFilter.medinan:
          if (item.surah.revelationType != 'medinan') return false;
        case _SurahFilter.all:
          break;
      }

      if (normalizedQuery.isEmpty) return true;
      final hay = [
        '${item.surah.surahNumber}',
        SearchNormalizer.normalizeArabic(item.surah.nameAr),
        SearchNormalizer.normalizeEnglish(item.surah.nameEn),
        SearchNormalizer.normalizeEnglish(item.surah.transliterationEn),
      ].join(' ');
      return hay.contains(normalizedQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isArabic = ref.watch(appSettingsProvider).isArabic;

    final surahsAsync = ref.watch(allSurahsWithAvailabilityProvider);
    final verseSearchAsync = _query.trim().length >= 2
        ? ref.watch(quranVerseSearchProvider(_query.trim()))
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.quranSurahsTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: scheme.primary,
          ),
        ),
        actions: [
          IconButton(
            tooltip: l10n.tafsirSelectionTitle,
            icon: const Icon(Icons.library_books_outlined),
            onPressed: () => context.push('/islamic-library/tafsir/select'),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                // Search Bar + Filter Chips
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                  child: Column(
                    children: [
                      TextField(
                        key: const Key('quran_search_field'),
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                        decoration: InputDecoration(
                          hintText: l10n.quranSearchHint,
                          prefixIcon: const Icon(Icons.search_rounded),
                          suffixIcon: _query.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _query = '');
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
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _FilterPill(
                              label: l10n.filterAllSurahs,
                              selected: _filter == _SurahFilter.all,
                              onTap: () =>
                                  setState(() => _filter = _SurahFilter.all),
                            ),
                            const SizedBox(width: 8),
                            _FilterPill(
                              key: const Key('filter_available_surahs'),
                              label: l10n.filterAvailableSurahs,
                              selected: _filter == _SurahFilter.available,
                              onTap: () => setState(
                                () => _filter = _SurahFilter.available,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _FilterPill(
                              label: l10n.filterMeccan,
                              selected: _filter == _SurahFilter.meccan,
                              onTap: () =>
                                  setState(() => _filter = _SurahFilter.meccan),
                            ),
                            const SizedBox(width: 8),
                            _FilterPill(
                              label: l10n.filterMedinan,
                              selected: _filter == _SurahFilter.medinan,
                              onTap: () => setState(
                                () => _filter = _SurahFilter.medinan,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: surahsAsync.when(
                    loading: () => const Center(
                      child: CircularProgressIndicator.adaptive(),
                    ),
                    error: (error, _) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(l10n.errorLoadingQuotes),
                      ),
                    ),
                    data: (allSurahs) {
                      final filteredSurahs = _applySurahFilters(allSurahs);
                      final verseHits = verseSearchAsync?.valueOrNull ?? [];

                      return ListView(
                        padding: const EdgeInsets.fromLTRB(20, 6, 20, 28),
                        physics: const BouncingScrollPhysics(),
                        children: [
                          // Live FTS5 Quranic Verse Results when searching
                          if (_query.trim().length >= 2) ...[
                            Text(
                              l10n.quranSearchResultsTitle,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: scheme.primary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (verseSearchAsync?.isLoading ?? false)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Center(
                                  child: CircularProgressIndicator.adaptive(),
                                ),
                              )
                            else if (verseHits.isEmpty)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: Text(
                                  l10n.noQuranSearchResults,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              )
                            else ...[
                              ...verseHits
                                  .take(15)
                                  .map(
                                    (hit) => Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 10,
                                      ),
                                      child: Card(
                                        margin: EdgeInsets.zero,
                                        child: InkWell(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                          onTap: () => context.push(
                                            '/islamic-library/quran/ayah/${hit.surah.id}/${hit.verse.ayahNumber}',
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(16),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: [
                                                UthmaniVerseText(
                                                  textUthmani:
                                                      hit.verse.textUthmani,
                                                  fontSize: 20,
                                                ),
                                                const SizedBox(height: 8),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      isArabic
                                                          ? 'سورة ${hit.surah.nameAr}'
                                                          : 'Surah ${hit.surah.nameEn}',
                                                      style: theme
                                                          .textTheme
                                                          .labelLarge
                                                          ?.copyWith(
                                                            color:
                                                                scheme.primary,
                                                          ),
                                                    ),
                                                    AyahNumberOrnament(
                                                      ayahNumber:
                                                          hit.verse.ayahNumber,
                                                      isArabic: isArabic,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              const SizedBox(height: 12),
                            ],
                          ],

                          // Ordered Surah Cards (showing exact verse availability)
                          if (filteredSurahs.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 32),
                              child: Center(
                                child: Text(
                                  l10n.noQuranSearchResults,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            )
                          else
                            ...filteredSurahs.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Card(
                                  key: Key(
                                    'surah_card_${item.surah.surahNumber}',
                                  ),
                                  margin: EdgeInsets.zero,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(24),
                                    onTap: () => context.push(
                                      '/islamic-library/quran/surah/${item.surah.id}',
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      child: Row(
                                        children: [
                                          SurahNumberMedallion(
                                            number: item.surah.surahNumber,
                                            isAvailable: item.hasAnyVerses,
                                          ),
                                          const SizedBox(width: 14),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        isArabic
                                                            ? 'سورة ${item.surah.nameAr}'
                                                            : '${item.surah.transliterationEn} (${item.surah.nameAr})',
                                                        style: theme
                                                            .textTheme
                                                            .titleMedium
                                                            ?.copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '${_revelationLabel(item.surah.revelationType, l10n)} • ${item.surah.ayahCount} ${l10n.ayahCountLabel}',
                                                  style: theme
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        fontSize: 12.5,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          _AvailabilityPill(
                                            available:
                                                item.availableVersesCount,
                                            total: item.surah.ayahCount,
                                            isArabic: isArabic,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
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

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: scheme.primary.withValues(alpha: 0.16),
      labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: selected ? scheme.primary : scheme.onSurface,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
    );
  }
}

class _AvailabilityPill extends StatelessWidget {
  const _AvailabilityPill({
    required this.available,
    required this.total,
    required this.isArabic,
  });

  final int available;
  final int total;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasAny = available > 0;
    final isComplete = available >= total;

    final color = isComplete
        ? scheme.primary
        : hasAny
        ? scheme.secondary
        : scheme.onSurface.withValues(alpha: 0.42);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: hasAny ? 0.12 : 0.06),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.32)),
      ),
      child: Text(
        '$available/$total',
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
