import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';
import 'package:quotely/features/sharing/presentation/quote_image_generator_screen.dart';

/// Screen 4 of Phase 3: Dedicated Ayah Details view.
///
/// Displays the immutable Uthmani text, Surah & Ayah metadata, Juz/Page if
/// recorded, Favorite toggle (`quotely.db`), Copy, Native Share, Share as Image
/// (with Surah name & Ayah number), linked Tafsir preview & source selector,
/// and Previous/Next available Ayah navigation.
class AyahDetailsScreen extends ConsumerStatefulWidget {
  const AyahDetailsScreen({
    super.key,
    required this.surahId,
    required this.ayahNumber,
  });

  final int surahId;
  final int ayahNumber;

  @override
  ConsumerState<AyahDetailsScreen> createState() => _AyahDetailsScreenState();
}

class _AyahDetailsScreenState extends ConsumerState<AyahDetailsScreen> {
  bool _recordedHistory = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isArabic = ref.watch(appSettingsProvider).isArabic;
    final key = (surahId: widget.surahId, ayahNumber: widget.ayahNumber);
    final detailAsync = ref.watch(ayahDetailProvider(key));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.ayahDetailsTitle,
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
            child: detailAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator.adaptive()),
              error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
              data: (bundle) {
                if (bundle == null) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: IslamicTransparencyBanner(
                      icon: Icons.info_outline_rounded,
                      title: l10n.ayahNotAvailableInSurah,
                      body: l10n.surahNotYetImportedBody,
                    ),
                  );
                }

                if (!_recordedHistory) {
                  _recordedHistory = true;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref
                        .read(islamicLibraryRepositoryProvider)
                        .recordReadingHistory(
                          contentType: 'quran',
                          contentId: bundle.verse.id,
                          titleSnapshot:
                              'سورة ${bundle.surah.nameAr} : ${bundle.verse.ayahNumber}',
                        )
                        .then((_) {
                          if (mounted) {
                            ref.invalidate(islamicReadingHistoryProvider);
                          }
                        });
                  });
                }

                final shareDisplay = buildAyahShareDisplay(
                  surah: bundle.surah,
                  verse: bundle.verse,
                  isArabic: isArabic,
                );

                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    // Sacred Ayah Card (strictly separated from Tafsir)
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: scheme.primary.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    l10n.uthmaniScriptLabel,
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: scheme.primary,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                ),
                                AyahNumberOrnament(
                                  ayahNumber: bundle.verse.ayahNumber,
                                  isArabic: isArabic,
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            UthmaniVerseText(
                              textUthmani: bundle.verse.textUthmani,
                              fontSize: 27,
                            ),
                            if (bundle.translations.isNotEmpty) ...[
                              const SizedBox(height: 14),
                              Divider(
                                height: 1,
                                color: scheme.outline.withValues(alpha: 0.6),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                bundle.translations.first.entry.translationText,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  height: 1.65,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${bundle.translations.first.source.translatorEn}'
                                '${bundle.translations.first.source.version != null ? ' (v${bundle.translations.first.source.version})' : ''}'
                                ' • QuranEnc.com',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: scheme.secondary,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                            const SizedBox(height: 18),
                            Divider(
                              height: 1,
                              color: scheme.outline.withValues(alpha: 0.7),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                Chip(
                                  avatar: const Icon(
                                    Icons.menu_book_rounded,
                                    size: 16,
                                  ),
                                  label: Text(
                                    isArabic
                                        ? 'سورة ${bundle.surah.nameAr} (${bundle.surah.surahNumber})'
                                        : 'Surah ${bundle.surah.nameEn} (${bundle.surah.surahNumber})',
                                  ),
                                ),
                                if (bundle.verse.juzNumber != null)
                                  Chip(
                                    label: Text(
                                      '${l10n.juzLabel} ${bundle.verse.juzNumber}',
                                    ),
                                  ),
                                if (bundle.verse.pageNumber != null)
                                  Chip(
                                    label: Text(
                                      '${l10n.pageLabel} ${bundle.verse.pageNumber}',
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Action Bar: Favorite, Copy, Share Text, Share Image
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            key: const Key('ayah_detail_favorite_button'),
                            onPressed: () async {
                              final added = await ref
                                  .read(islamicLibraryRepositoryProvider)
                                  .toggleFavorite(
                                    contentType: 'quran',
                                    contentId: bundle.verse.id,
                                  );
                              ref.invalidate(ayahDetailProvider(key));
                              ref.invalidate(favoriteQuranIdsProvider);
                              ref.invalidate(favoriteQuranVersesProvider);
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
                                  ),
                                );
                            },
                            icon: Icon(
                              bundle.isFavorite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: bundle.isFavorite ? scheme.error : null,
                              size: 18,
                            ),
                            label: Text(
                              bundle.isFavorite
                                  ? l10n.favoriteRemove
                                  : l10n.favoriteAdd,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton.icon(
                            key: const Key('ayah_share_image_button'),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => QuoteImageGeneratorScreen(
                                    resolved: shareDisplay,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.image_outlined, size: 18),
                            label: Text(
                              l10n.shareAyahAsImage,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              await ref
                                  .read(quoteShareServiceProvider)
                                  .copyText(shareDisplay.formatForSharing());
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.copiedToClipboard),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                            },
                            icon: const Icon(Icons.copy_rounded, size: 18),
                            label: Text(l10n.copyQuote),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              await ref
                                  .read(quoteShareServiceProvider)
                                  .shareText(
                                    shareDisplay.formatForSharing(),
                                    subject: shareDisplay.authorName,
                                  );
                            },
                            icon: const Icon(Icons.share_outlined, size: 18),
                            label: Text(l10n.shareQuote),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // Linked Tafsir Section (strictly separated)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.tafsirDetailsTitle,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextButton.icon(
                          key: const Key('ayah_choose_tafsir_button'),
                          onPressed: () => context.push(
                            '/islamic-library/tafsir/select?surahId=${bundle.surah.id}&ayahNumber=${bundle.verse.ayahNumber}',
                          ),
                          icon: const Icon(Icons.tune_rounded, size: 17),
                          label: Text(l10n.chooseTafsirSource),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    if (bundle.tafsirEntries.isEmpty)
                      IslamicTransparencyBanner(
                        icon: Icons.library_books_outlined,
                        title: l10n.noTafsirForAyahTitle,
                        body: l10n.noTafsirForAyahBody,
                      )
                    else
                      ...bundle.tafsirEntries.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Card(
                            key: Key('ayah_tafsir_preview_${item.entry.id}'),
                            margin: EdgeInsets.zero,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(24),
                              onTap: () => context.push(
                                '/islamic-library/tafsir/${bundle.surah.id}/${bundle.verse.ayahNumber}?sourceId=${item.source.id}',
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 6,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          isArabic
                                              ? item.source.nameAr
                                              : item.source.nameEn,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                color: scheme.primary,
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: scheme.secondary.withValues(
                                              alpha: 0.14,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          ),
                                          child: Text(
                                            item.source.isSummary
                                                ? l10n.tafsirSummaryBadge
                                                : l10n.tafsirOriginalBadge,
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                                  color: scheme.secondary,
                                                  fontSize: 11,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: Text(
                                        item.entry.tafsirText,
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodyLarge
                                            ?.copyWith(height: 1.75),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Align(
                                      alignment: AlignmentDirectional.centerEnd,
                                      child: Text(
                                        l10n.readTafsirAction,
                                        style: theme.textTheme.labelLarge
                                            ?.copyWith(color: scheme.primary),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                    const SizedBox(height: 18),

                    // C & D. Editorially Verified Related Quotes & Additional Thematic Content
                    Consumer(
                      builder: (context, ref, _) {
                        final linkedAsync = ref.watch(
                          linkedReflectionForVerseProvider(bundle.verse.id),
                        );
                        final linked = linkedAsync.valueOrNull;
                        if (linked == null ||
                            (!linked.hasRelatedQuotes &&
                                !linked.hasAdditionalRelated)) {
                          return const SizedBox.shrink();
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (linked.hasRelatedQuotes) ...[
                              Text(
                                l10n.relatedQuoteHeading,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ...linked.relatedQuotes.map(
                                (rq) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Card(
                                    margin: EdgeInsets.zero,
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Directionality(
                                            textDirection: TextDirection.rtl,
                                            child: Text(
                                              '«${rq.textAr}»',
                                              style: theme.textTheme.bodyLarge
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.75,
                                                  ),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            '— ${rq.speakerAr}',
                                            style: theme.textTheme.labelLarge
                                                ?.copyWith(
                                                  color: scheme.primary,
                                                ),
                                          ),
                                          if (rq.sourceAr.isNotEmpty)
                                            Text(
                                              rq.sourceAr,
                                              style: theme.textTheme.bodyMedium,
                                            ),
                                          const SizedBox(height: 8),
                                          Text(
                                            '${l10n.relationReasonLabel}: ${isArabic ? rq.relationReasonAr : rq.relationReasonEn}',
                                            style: theme.textTheme.bodyMedium,
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            l10n.humanQuoteDisclaimer,
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                                  color: scheme.secondary,
                                                  fontSize: 11,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            if (linked.hasAdditionalRelated) ...[
                              const SizedBox(height: 10),
                              Text(
                                l10n.additionalRelatedHeading,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ...linked.relatedHadiths.map(
                                (rh) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Card(
                                    margin: EdgeInsets.zero,
                                    child: Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Directionality(
                                            textDirection: TextDirection.rtl,
                                            child: Text(
                                              rh.hadith.hadithTextAr,
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(
                                                    color: scheme.onSurface,
                                                    height: 1.7,
                                                  ),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            '${rh.book.nameAr} (${rh.hadith.hadithNumber})'
                                            '${rh.gradings.isNotEmpty ? ' • ${rh.gradings.first.gradeAr}' : ''}',
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                                  color: scheme.primary,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 14),
                          ],
                        );
                      },
                    ),

                    // Previous / Next Available Ayah Navigation
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed:
                                bundle.previousAvailableAyahNumber != null
                                ? () => context.pushReplacement(
                                    '/islamic-library/quran/ayah/${bundle.surah.id}/${bundle.previousAvailableAyahNumber}',
                                  )
                                : null,
                            icon: const Icon(Icons.chevron_left_rounded),
                            label: Text(l10n.previousAyah),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: bundle.nextAvailableAyahNumber != null
                                ? () => context.pushReplacement(
                                    '/islamic-library/quran/ayah/${bundle.surah.id}/${bundle.nextAvailableAyahNumber}',
                                  )
                                : null,
                            icon: const Icon(Icons.chevron_right_rounded),
                            label: Text(l10n.nextAyah),
                          ),
                        ),
                      ],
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
