import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';

/// Screen 6 of Phase 3: Tafsir Details Screen.
///
/// Strictly separates the immutable Uthmani Quranic Ayah from the Tafsir text,
/// displays scholar/book/volume/page metadata, shows an unmistakable disclaimer
/// whenever `source.isSummary == true`, supports saving Tafsir to favorites in
/// `quotely.db`, copying/sharing, and switching Tafsir source.
class TafsirDetailsScreen extends ConsumerWidget {
  const TafsirDetailsScreen({
    super.key,
    required this.surahId,
    required this.ayahNumber,
    this.tafsirSourceId,
  });

  final int surahId;
  final int ayahNumber;
  final int? tafsirSourceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isArabic = ref.watch(appSettingsProvider).isArabic;
    final key = (surahId: surahId, ayahNumber: ayahNumber);
    final detailAsync = ref.watch(ayahDetailProvider(key));
    final favTafsirIds =
        ref.watch(favoriteTafsirIdsProvider).valueOrNull ?? const <int>{};
    final preferredSourceId =
        tafsirSourceId ?? ref.watch(selectedTafsirSourceIdProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.tafsirDetailsTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: scheme.primary,
          ),
        ),
        actions: [
          IconButton(
            key: const Key('tafsir_switch_source_button'),
            tooltip: l10n.chooseTafsirSource,
            icon: const Icon(Icons.library_books_outlined),
            onPressed: () => context.push(
              '/islamic-library/tafsir/select?surahId=$surahId&ayahNumber=$ayahNumber',
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: detailAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator.adaptive()),
              error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
              data: (bundle) {
                if (bundle == null) {
                  return Padding(
                    padding: const EdgeInsets.all(20),
                    child: IslamicTransparencyBanner(
                      icon: Icons.info_outline_rounded,
                      title: l10n.ayahNotAvailableInSurah,
                      body: l10n.surahNotYetImportedBody,
                    ),
                  );
                }

                final matching = preferredSourceId == null
                    ? bundle.tafsirEntries
                    : bundle.tafsirEntries
                          .where((e) => e.source.id == preferredSourceId)
                          .toList();
                final displayEntries = matching.isNotEmpty
                    ? matching
                    : bundle.tafsirEntries;

                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    // 1. Original Quranic Ayah (strictly separated card)
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  isArabic
                                      ? 'سورة ${bundle.surah.nameAr}'
                                      : 'Surah ${bundle.surah.nameEn} (${bundle.surah.nameAr})',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                AyahNumberOrnament(
                                  ayahNumber: bundle.verse.ayahNumber,
                                  isArabic: isArabic,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            UthmaniVerseText(
                              textUthmani: bundle.verse.textUthmani,
                              fontSize: 23,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // 2. Tafsir Entries (strictly separated from Ayah text)
                    if (displayEntries.isEmpty)
                      IslamicTransparencyBanner(
                        icon: Icons.library_books_outlined,
                        title: l10n.noTafsirForAyahTitle,
                        body: l10n.noTafsirForAyahBody,
                      )
                    else
                      ...displayEntries.map((item) {
                        final isFav = favTafsirIds.contains(item.entry.id);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (item.source.isSummary) ...[
                                IslamicTransparencyBanner(
                                  icon: Icons.verified_outlined,
                                  title: l10n.tafsirSummaryBadge,
                                  body: l10n.tafsirSummaryDisclaimer,
                                ),
                                const SizedBox(height: 12),
                              ],
                              Card(
                                key: Key('tafsir_entry_card_${item.entry.id}'),
                                margin: EdgeInsets.zero,
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Text(
                                        isArabic
                                            ? item.source.nameAr
                                            : item.source.nameEn,
                                        style: theme.textTheme.titleLarge
                                            ?.copyWith(
                                              color: scheme.primary,
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${item.source.bookTitleAr} — ${isArabic ? item.source.scholarAr : item.source.scholarEn}',
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                      if (item.entry.volume != null ||
                                          item.entry.pageNumber != null) ...[
                                        const SizedBox(height: 6),
                                        Text(
                                          [
                                            if (item.entry.volume != null)
                                              'ج ${item.entry.volume}',
                                            if (item.entry.pageNumber != null)
                                              'ص ${item.entry.pageNumber}',
                                          ].join(' • '),
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(
                                                color: scheme.secondary,
                                              ),
                                        ),
                                      ],
                                      const SizedBox(height: 14),
                                      Divider(
                                        height: 1,
                                        color: scheme.outline.withValues(
                                          alpha: 0.7,
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      Directionality(
                                        textDirection: TextDirection.rtl,
                                        child: Text(
                                          item.entry.tafsirText,
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(
                                                fontSize: 17,
                                                height: 1.9,
                                              ),
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      Row(
                                        children: [
                                          IconButton(
                                            key: Key(
                                              'tafsir_fav_${item.entry.id}',
                                            ),
                                            tooltip: isFav
                                                ? l10n.favoriteRemove
                                                : l10n.favoriteAdd,
                                            icon: Icon(
                                              isFav
                                                  ? Icons.favorite_rounded
                                                  : Icons
                                                        .favorite_border_rounded,
                                              color: isFav
                                                  ? scheme.error
                                                  : null,
                                            ),
                                            onPressed: () async {
                                              final added = await ref
                                                  .read(
                                                    islamicLibraryRepositoryProvider,
                                                  )
                                                  .toggleFavorite(
                                                    contentType: 'tafsir',
                                                    contentId: item.entry.id,
                                                  );
                                              ref.invalidate(
                                                favoriteTafsirIdsProvider,
                                              );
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
                                                    behavior: SnackBarBehavior
                                                        .floating,
                                                  ),
                                                );
                                            },
                                          ),
                                          IconButton(
                                            tooltip: l10n.copyQuote,
                                            icon: const Icon(
                                              Icons.copy_rounded,
                                              size: 20,
                                            ),
                                            onPressed: () async {
                                              final formatted =
                                                  '﴿ ${bundle.verse.textUthmani} ﴾\n'
                                                  '[سورة ${bundle.surah.nameAr}: ${bundle.verse.ayahNumber}]\n\n'
                                                  '${item.source.nameAr}:\n${item.entry.tafsirText}';
                                              await ref
                                                  .read(
                                                    quoteShareServiceProvider,
                                                  )
                                                  .copyText(formatted);
                                              if (!context.mounted) return;
                                              ScaffoldMessenger.of(context)
                                                ..hideCurrentSnackBar()
                                                ..showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      l10n.copiedToClipboard,
                                                    ),
                                                    behavior: SnackBarBehavior
                                                        .floating,
                                                  ),
                                                );
                                            },
                                          ),
                                          IconButton(
                                            tooltip: l10n.shareQuote,
                                            icon: const Icon(
                                              Icons.share_outlined,
                                              size: 20,
                                            ),
                                            onPressed: () async {
                                              final formatted =
                                                  '﴿ ${bundle.verse.textUthmani} ﴾\n'
                                                  '[سورة ${bundle.surah.nameAr}: ${bundle.verse.ayahNumber}]\n\n'
                                                  '${item.source.nameAr}:\n${item.entry.tafsirText}';
                                              await ref
                                                  .read(
                                                    quoteShareServiceProvider,
                                                  )
                                                  .shareText(
                                                    formatted,
                                                    subject: item.source.nameAr,
                                                  );
                                            },
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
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
