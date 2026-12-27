import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/islamic_library/domain/discovery_models.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/dynamic_discovery_card.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Screen 1 of Phase 3: Editorial Hub for the Islamic Library.
///
/// Provides immediate access to the Holy Quran & Tafsir (active in Phase 3),
/// shows saved Ayat and recent reading history from `quotely.db`, displays an
/// honest completeness notice for the 59 initial verses, and previews upcoming
/// Phase 4+ sections (Hadith, Islamic Wisdom, Adhkar) without fabricating UI.
class IslamicLibraryHomeScreen extends ConsumerWidget {
  const IslamicLibraryHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isArabic = ref.watch(appSettingsProvider).isArabic;

    final statsAsync = ref.watch(islamicOverviewStatsProvider);
    final savedAyatAsync = ref.watch(favoriteQuranVersesProvider);
    final recentHistoryAsync = ref.watch(islamicReadingHistoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.islamicLibraryTitle,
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
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              physics: const BouncingScrollPhysics(),
              children: [
                // Editorial Hero Banner
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [Color(0xFF23474B), Color(0xFF152C2F)],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: const Color(0xFFE0B86A).withValues(alpha: 0.30),
                      width: 1,
                    ),
                    boxShadow: theme.brightness == Brightness.dark
                        ? null
                        : [
                            BoxShadow(
                              color: const Color(
                                0xFF1F3A3D,
                              ).withValues(alpha: 0.20),
                              blurRadius: 22,
                              offset: const Offset(0, 8),
                            ),
                          ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: scheme.onPrimary.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              Icons.menu_book_rounded,
                              color: scheme.onPrimary,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.quranSectionTitle,
                                  style: theme.textTheme.headlineMedium
                                      ?.copyWith(
                                        color: scheme.onPrimary,
                                        fontWeight: FontWeight.w800,
                                        height: 1.2,
                                      ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.islamicLibrarySubtitle,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: scheme.onPrimary.withValues(
                                      alpha: 0.85,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      statsAsync.when(
                        loading: () => const SizedBox(height: 24),
                        error: (_, _) => const SizedBox.shrink(),
                        data: (stats) => Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _HeroStatChip(
                              label: isArabic
                                  ? '${stats.totalSurahs} سورة'
                                  : '${stats.totalSurahs} Surahs',
                            ),
                            _HeroStatChip(
                              label: isArabic
                                  ? '${stats.availableVersesCount} / ${stats.totalCanonicalAyat} آية متوفرة'
                                  : '${stats.availableVersesCount} / ${stats.totalCanonicalAyat} Ayat available',
                            ),
                            _HeroStatChip(
                              label: isArabic
                                  ? '${stats.availableTafsirCount} تفسير موثق'
                                  : '${stats.availableTafsirCount} Verified Tafsir',
                            ),
                            _HeroStatChip(
                              label: isArabic
                                  ? '${stats.hadithCount} حديث نبوي'
                                  : '${stats.hadithCount} Hadiths',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              key: const Key('open_quran_surahs_button'),
                              style: FilledButton.styleFrom(
                                backgroundColor: scheme.onPrimary,
                                foregroundColor: scheme.primary,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () =>
                                  context.push('/islamic-library/quran'),
                              icon: const Icon(Icons.auto_stories_rounded),
                              label: Text(l10n.quranSurahsTitle),
                            ),
                          ),
                          const SizedBox(width: 10),
                          OutlinedButton.icon(
                            key: const Key('open_tafsir_sources_button'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: scheme.onPrimary,
                              side: BorderSide(
                                color: scheme.onPrimary.withValues(alpha: 0.45),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 14,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () =>
                                context.push('/islamic-library/tafsir/select'),
                            icon: const Icon(Icons.library_books_outlined),
                            label: Text(l10n.tafsirSectionTitle),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Honest Content Completeness Banner (shown only when partial)
                statsAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (stats) {
                    if (stats.availableVersesCount >=
                        stats.totalCanonicalAyat) {
                      return IslamicTransparencyBanner(
                        icon: Icons.verified_rounded,
                        title: isArabic
                            ? 'المصحف الشريف كامل (6,236 آية) • التفسير الميسر والمختصر • ترجمة إنجليزية'
                            : 'Complete Holy Quran (6,236 Ayat) • Full Tafsir & English Translations',
                        body: isArabic
                            ? 'مصادر رسمية موثقة دون اتصال: Tanzil (CC BY 3.0) وQuranEnc وHadeethEnc.'
                            : 'Official offline-first verified sources: Tanzil (CC BY 3.0), QuranEnc & HadeethEnc.',
                      );
                    }
                    return IslamicTransparencyBanner(
                      icon: Icons.verified_outlined,
                      title: l10n.partialCorpusBannerTitle,
                      body: l10n.partialCorpusBannerBody,
                    );
                  },
                ),

                const SizedBox(height: 20),

                // Unified Dynamic Discovery & Quran+Tafsir+Quote Reflection Card
                const DynamicDiscoveryCard(
                  showSectionSelector: true,
                  showReflectionModes: true,
                ),

                const SizedBox(height: 22),

                // Quick Access to Active Sections (Quran, Tafsir, Hadith)
                Row(
                  children: [
                    Expanded(
                      child: _SectionTileCard(
                        key: const Key('hub_quran_card'),
                        icon: Icons.menu_book_rounded,
                        title: l10n.quranSectionTitle,
                        subtitle: l10n.quranSectionSubtitle,
                        onTap: () => context.push('/islamic-library/quran'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _SectionTileCard(
                        key: const Key('hub_tafsir_card'),
                        icon: Icons.import_contacts_rounded,
                        title: l10n.tafsirSectionTitle,
                        subtitle: l10n.tafsirSectionSubtitle,
                        onTap: () =>
                            context.push('/islamic-library/tafsir/select'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                _SectionTileCard(
                  key: const Key('hub_hadith_card'),
                  icon: Icons.format_quote_rounded,
                  title: l10n.hadithSectionTitle,
                  subtitle: l10n.hadithLibrarySubtitle,
                  onTap: () => context.push('/islamic-library/hadith'),
                ),

                // Saved Ayat from quotely.db
                savedAyatAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (saved) {
                    if (saved.isEmpty) return const SizedBox.shrink();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        Text(
                          l10n.savedAyatSection,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...saved
                            .take(5)
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Card(
                                  margin: EdgeInsets.zero,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(24),
                                    onTap: () => context.push(
                                      '/islamic-library/quran/ayah/${item.surah.id}/${item.verse.ayahNumber}',
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          UthmaniVerseText(
                                            textUthmani: item.verse.textUthmani,
                                            fontSize: 19,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.favorite_rounded,
                                                size: 16,
                                                color: scheme.error,
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                isArabic
                                                    ? 'سورة ${item.surah.nameAr} • الآية ${item.verse.ayahNumber}'
                                                    : 'Surah ${item.surah.nameEn} • Ayah ${item.verse.ayahNumber}',
                                                style: theme
                                                    .textTheme
                                                    .labelMedium
                                                    ?.copyWith(
                                                      color: scheme.secondary,
                                                    ),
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
                      ],
                    );
                  },
                ),

                // Recently Read from quotely.db
                recentHistoryAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (history) {
                    final quranHistory = history
                        .where((h) => h.contentType == 'quran')
                        .toList();
                    if (quranHistory.isEmpty) return const SizedBox.shrink();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          l10n.recentReadingSection,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: quranHistory.map((h) {
                            final surahId = h.contentId ~/ 1000;
                            final ayahNum = h.contentId % 1000;
                            return ActionChip(
                              avatar: const Icon(
                                Icons.history_rounded,
                                size: 16,
                              ),
                              label: Text(
                                h.titleSnapshot.isNotEmpty
                                    ? h.titleSnapshot
                                    : '$surahId:$ayahNum',
                              ),
                              onPressed: () {
                                if (surahId >= 1 && surahId <= 114) {
                                  context.push(
                                    '/islamic-library/quran/ayah/$surahId/$ayahNum',
                                  );
                                }
                              },
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 24),

                // Active Discovery-Integrated Sections (Wisdom & Adhkar)
                Text(
                  l10n.unifiedDiscoverySectionTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(height: 10),
                _ActiveDiscoveryTile(
                  key: const Key('hub_wisdom_tile'),
                  icon: Icons.lightbulb_outline_rounded,
                  title: l10n.wisdomSectionTitle,
                  badge: l10n.availableInDiscoveryBadge,
                  onTap: () => ref
                      .read(unifiedDiscoveryProvider.notifier)
                      .selectSection(DiscoverySection.islamicWisdom),
                ),
                const SizedBox(height: 8),
                _ActiveDiscoveryTile(
                  key: const Key('hub_adhkar_tile'),
                  icon: Icons.wb_sunny_outlined,
                  title: l10n.adhkarSectionTitle,
                  badge: l10n.availableInDiscoveryBadge,
                  onTap: () => ref
                      .read(unifiedDiscoveryProvider.notifier)
                      .selectSection(DiscoverySection.adhkar),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroStatChip extends StatelessWidget {
  const _HeroStatChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: onPrimary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: onPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SectionTileCard extends StatelessWidget {
  const _SectionTileCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: scheme.primary, size: 22),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActiveDiscoveryTile extends StatelessWidget {
  const _ActiveDiscoveryTile({
    super.key,
    required this.icon,
    required this.title,
    required this.badge,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: scheme.primary),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: theme.textTheme.titleMedium)),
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
                  badge,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
