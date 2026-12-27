import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/database/islamic/islamic_database.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';
import 'package:quotely/features/sharing/presentation/quote_image_generator_screen.dart';

/// Screen 3 of Phase 3: Professional Quran Reader for a Surah.
///
/// - Displays immutable Uthmani verses with clear ornate Ayah numbers.
/// - Supports font-size adjustment, Jump-to-Ayah, Previous/Next Surah,
///   per-Ayah Favorite (`quotely.db`), Tafsir navigation, Copy, and Share as Image.
/// - Honestly communicates partial or unimported Surahs without ever fabricating verses.
class QuranReaderScreen extends ConsumerStatefulWidget {
  const QuranReaderScreen({
    super.key,
    required this.surahId,
    this.initialAyahNumber,
  });

  final int surahId;
  final int? initialAyahNumber;

  @override
  ConsumerState<QuranReaderScreen> createState() => _QuranReaderScreenState();
}

class _QuranReaderScreenState extends ConsumerState<QuranReaderScreen> {
  final Map<int, GlobalKey> _ayahKeys = {};
  int? _highlightedAyah;

  @override
  void initState() {
    super.initState();
    _highlightedAyah = widget.initialAyahNumber;
  }

  void _scrollToAyah(int ayahNumber) {
    setState(() => _highlightedAyah = ayahNumber);
    final key = _ayahKeys[ayahNumber];
    final ctx = key?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        alignment: 0.15,
      );
    }
  }

  Future<void> _showJumpToAyahDialog(
    BuildContext context,
    QuranSurah surah,
    List<QuranVerse> availableVerses,
  ) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController();

    final picked = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.jumpToAyahTitle),
        content: TextField(
          key: const Key('jump_to_ayah_input'),
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: InputDecoration(
            hintText: '1 - ${surah.ayahCount}',
            border: const OutlineInputBorder(),
          ),
          onSubmitted: (v) {
            final parsed = int.tryParse(v.trim());
            if (parsed != null) Navigator.of(ctx).pop(parsed);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const Key('jump_to_ayah_confirm'),
            onPressed: () {
              final parsed = int.tryParse(controller.text.trim());
              Navigator.of(ctx).pop(parsed);
            },
            child: Text(l10n.jumpToAyahAction),
          ),
        ],
      ),
    );

    if (picked == null || !context.mounted) return;
    final exists = availableVerses.any((v) => v.ayahNumber == picked);
    if (!exists) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.ayahNotAvailableInSurah),
            behavior: SnackBarBehavior.floating,
          ),
        );
      return;
    }
    _scrollToAyah(picked);
  }

  Future<void> _toggleAyahFavorite(
    BuildContext context,
    QuranSurah surah,
    QuranVerse verse,
  ) async {
    final l10n = AppLocalizations.of(context);
    final repo = ref.read(islamicLibraryRepositoryProvider);
    final added = await repo.toggleFavorite(
      contentType: 'quran',
      contentId: verse.id,
    );
    await repo.recordReadingHistory(
      contentType: 'quran',
      contentId: verse.id,
      titleSnapshot: 'سورة ${surah.nameAr} : ${verse.ayahNumber}',
    );
    ref.invalidate(favoriteQuranIdsProvider);
    ref.invalidate(favoriteQuranVersesProvider);
    ref.invalidate(islamicReadingHistoryProvider);

    if (!context.mounted) return;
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
    final fontSize = ref.watch(quranFontSizeProvider);

    final surahAsync = ref.watch(surahByIdProvider(widget.surahId));
    final versesAsync = ref.watch(
      versesWithInlineTafsirBySurahProvider(widget.surahId),
    );
    final favIdsAsync = ref.watch(favoriteQuranIdsProvider);

    final surah = surahAsync.valueOrNull;
    final versePairs = versesAsync.valueOrNull ?? const [];
    final verses = versePairs.map((p) => p.verse).toList();
    final favIds = favIdsAsync.valueOrNull ?? const <int>{};

    return Scaffold(
      appBar: AppBar(
        title: Text(
          surah == null
              ? l10n.quranSectionTitle
              : isArabic
              ? 'سورة ${surah.nameAr}'
              : 'Surah ${surah.transliterationEn}',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: scheme.primary,
          ),
        ),
        actions: [
          if (surah != null && verses.isNotEmpty)
            IconButton(
              key: const Key('jump_to_ayah_button'),
              tooltip: l10n.jumpToAyahTitle,
              icon: const Icon(Icons.pin_drop_outlined),
              onPressed: () => _showJumpToAyahDialog(context, surah, verses),
            ),
          IconButton(
            tooltip: 'A-',
            icon: const Icon(Icons.text_decrease_rounded),
            onPressed: fontSize > 18
                ? () => ref.read(quranFontSizeProvider.notifier).state =
                      fontSize - 2
                : null,
          ),
          IconButton(
            tooltip: 'A+',
            icon: const Icon(Icons.text_increase_rounded),
            onPressed: fontSize < 34
                ? () => ref.read(quranFontSizeProvider.notifier).state =
                      fontSize + 2
                : null,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: surahAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator.adaptive()),
              error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
              data: (surahData) {
                if (surahData == null) {
                  return Center(child: Text(l10n.errorLoadingQuotes));
                }

                return versesAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator.adaptive()),
                  error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
                  data: (verseList) {
                    if (widget.initialAyahNumber != null &&
                        verseList.isNotEmpty) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (mounted &&
                            _highlightedAyah == widget.initialAyahNumber) {
                          final key = _ayahKeys[widget.initialAyahNumber!];
                          if (key?.currentContext != null) {
                            Scrollable.ensureVisible(
                              key!.currentContext!,
                              duration: const Duration(milliseconds: 300),
                              alignment: 0.15,
                            );
                          }
                        }
                      });
                    }

                    return ListView(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
                      physics: const BouncingScrollPhysics(),
                      children: [
                        // Surah Header Banner
                        _SurahHeaderCard(
                          surah: surahData,
                          availableCount: verseList.length,
                          isArabic: isArabic,
                        ),

                        const SizedBox(height: 14),

                        if (verseList.isEmpty) ...[
                          IslamicTransparencyBanner(
                            icon: Icons.info_outline_rounded,
                            title: l10n.surahNotYetImportedTitle,
                            body: l10n.surahNotYetImportedBody,
                          ),
                        ] else ...[
                          if (verseList.length < surahData.ayahCount) ...[
                            IslamicTransparencyBanner(
                              icon: Icons.verified_outlined,
                              title: isArabic
                                  ? '${verseList.length} من أصل ${surahData.ayahCount} آية متوفرة'
                                  : '${verseList.length} of ${surahData.ayahCount} Ayat currently bundled',
                              body: l10n.surahPartialBanner,
                            ),
                            const SizedBox(height: 14),
                          ],

                          // Verses List with Inline Verified Tafsir Directly Underneath
                          ...verseList.map((pair) {
                            final verse = pair.verse;
                            final itemKey = _ayahKeys.putIfAbsent(
                              verse.ayahNumber,
                              GlobalKey.new,
                            );
                            final isHighlighted =
                                _highlightedAyah == verse.ayahNumber;
                            final isFav = favIds.contains(verse.id);
                            final hasTafsir = pair.hasTafsir;
                            final firstTafsir = hasTafsir
                                ? pair.tafsirEntries.first
                                : null;

                            return Padding(
                              key: itemKey,
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Card(
                                key: Key(
                                  'ayah_card_${surahData.id}_${verse.ayahNumber}',
                                ),
                                margin: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(22),
                                  side: BorderSide(
                                    color: isHighlighted
                                        ? scheme.secondary
                                        : scheme.outline,
                                    width: isHighlighted ? 1.8 : 1,
                                  ),
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(22),
                                  onTap: () {
                                    ref
                                        .read(islamicLibraryRepositoryProvider)
                                        .recordReadingHistory(
                                          contentType: 'quran',
                                          contentId: verse.id,
                                          titleSnapshot:
                                              'سورة ${surahData.nameAr} : ${verse.ayahNumber}',
                                        )
                                        .then((_) {
                                          ref.invalidate(
                                            islamicReadingHistoryProvider,
                                          );
                                        });
                                    context.push(
                                      '/islamic-library/quran/ayah/${surahData.id}/${verse.ayahNumber}',
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      18,
                                      16,
                                      18,
                                      12,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            AyahNumberOrnament(
                                              ayahNumber: verse.ayahNumber,
                                              isArabic: isArabic,
                                            ),
                                            if (hasTafsir)
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 4,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: scheme.primary
                                                      .withValues(alpha: 0.1),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        999,
                                                      ),
                                                ),
                                                child: Text(
                                                  l10n.readTafsirAction,
                                                  style: theme
                                                      .textTheme
                                                      .labelMedium
                                                      ?.copyWith(
                                                        color: scheme.primary,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        UthmaniVerseText(
                                          textUthmani: verse.textUthmani,
                                          fontSize: fontSize,
                                        ),
                                        if (!isArabic &&
                                            pair.hasTranslations) ...[
                                          const SizedBox(height: 8),
                                          Text(
                                            pair
                                                .translations
                                                .first
                                                .entry
                                                .translationText,
                                            style: theme.textTheme.bodyLarge
                                                ?.copyWith(height: 1.6),
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            '${pair.translations.first.source.translatorEn} • QuranEnc.com',
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                                  color: scheme.secondary,
                                                  fontSize: 11,
                                                ),
                                          ),
                                        ],
                                        const SizedBox(height: 12),
                                        Divider(
                                          height: 1,
                                          color: scheme.outline.withValues(
                                            alpha: 0.6,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        if (firstTafsir != null) ...[
                                          Wrap(
                                            spacing: 6,
                                            runSpacing: 4,
                                            crossAxisAlignment:
                                                WrapCrossAlignment.center,
                                            children: [
                                              Text(
                                                l10n.inlineTafsirHeading,
                                                style: theme
                                                    .textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                      color: scheme.primary,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 2,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: scheme.secondary
                                                      .withValues(alpha: 0.14),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        999,
                                                      ),
                                                ),
                                                child: Text(
                                                  firstTafsir.source.isSummary
                                                      ? l10n.tafsirSummaryBadge
                                                      : l10n.tafsirOriginalBadge,
                                                  style: theme
                                                      .textTheme
                                                      .labelMedium
                                                      ?.copyWith(
                                                        color: scheme.secondary,
                                                        fontSize: 10.5,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Directionality(
                                            textDirection: TextDirection.rtl,
                                            child: Text(
                                              firstTafsir.entry.tafsirText,
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(
                                                    color: scheme.onSurface
                                                        .withValues(
                                                          alpha: 0.88,
                                                        ),
                                                    height: 1.75,
                                                  ),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${firstTafsir.source.bookTitleAr} — ${isArabic ? firstTafsir.source.scholarAr : firstTafsir.source.scholarEn}',
                                            style: theme.textTheme.labelMedium,
                                          ),
                                          const SizedBox(height: 8),
                                        ] else ...[
                                          Text(
                                            l10n.noInlineTafsirNotice,
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(fontSize: 12),
                                          ),
                                          const SizedBox(height: 6),
                                        ],
                                        Row(
                                          children: [
                                            IconButton(
                                              key: Key('ayah_fav_${verse.id}'),
                                              visualDensity:
                                                  VisualDensity.compact,
                                              tooltip: isFav
                                                  ? l10n.favoriteRemove
                                                  : l10n.favoriteAdd,
                                              icon: Icon(
                                                isFav
                                                    ? Icons.favorite_rounded
                                                    : Icons
                                                          .favorite_border_rounded,
                                                size: 20,
                                                color: isFav
                                                    ? scheme.error
                                                    : scheme.onSurface
                                                          .withValues(
                                                            alpha: 0.7,
                                                          ),
                                              ),
                                              onPressed: () =>
                                                  _toggleAyahFavorite(
                                                    context,
                                                    surahData,
                                                    verse,
                                                  ),
                                            ),
                                            IconButton(
                                              visualDensity:
                                                  VisualDensity.compact,
                                              tooltip: l10n.copyQuote,
                                              icon: const Icon(
                                                Icons.copy_rounded,
                                                size: 19,
                                              ),
                                              onPressed: () async {
                                                final resolved =
                                                    buildAyahShareDisplay(
                                                      surah: surahData,
                                                      verse: verse,
                                                      isArabic: isArabic,
                                                    );
                                                await ref
                                                    .read(
                                                      quoteShareServiceProvider,
                                                    )
                                                    .copyText(
                                                      resolved
                                                          .formatForSharing(),
                                                    );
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
                                                      duration: const Duration(
                                                        seconds: 2,
                                                      ),
                                                    ),
                                                  );
                                              },
                                            ),
                                            IconButton(
                                              visualDensity:
                                                  VisualDensity.compact,
                                              tooltip: l10n.shareAyahAsImage,
                                              icon: const Icon(
                                                Icons.image_outlined,
                                                size: 20,
                                              ),
                                              onPressed: () {
                                                final resolved =
                                                    buildAyahShareDisplay(
                                                      surah: surahData,
                                                      verse: verse,
                                                      isArabic: isArabic,
                                                    );
                                                Navigator.of(context).push(
                                                  MaterialPageRoute<void>(
                                                    builder: (_) =>
                                                        QuoteImageGeneratorScreen(
                                                          resolved: resolved,
                                                        ),
                                                  ),
                                                );
                                              },
                                            ),
                                            const Spacer(),
                                            TextButton.icon(
                                              onPressed: () => context.push(
                                                '/islamic-library/tafsir/${surahData.id}/${verse.ayahNumber}',
                                              ),
                                              icon: const Icon(
                                                Icons.import_contacts_rounded,
                                                size: 17,
                                              ),
                                              label: Text(
                                                l10n.readTafsirAction,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],

                        const SizedBox(height: 16),

                        // Previous / Next Surah Navigation
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                key: const Key('prev_surah_button'),
                                onPressed: surahData.surahNumber > 1
                                    ? () => context.pushReplacement(
                                        '/islamic-library/quran/surah/${surahData.surahNumber - 1}',
                                      )
                                    : null,
                                icon: const Icon(Icons.chevron_left_rounded),
                                label: Text(l10n.previousSurah),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: OutlinedButton.icon(
                                key: const Key('next_surah_button'),
                                onPressed: surahData.surahNumber < 114
                                    ? () => context.pushReplacement(
                                        '/islamic-library/quran/surah/${surahData.surahNumber + 1}',
                                      )
                                    : null,
                                icon: const Icon(Icons.chevron_right_rounded),
                                label: Text(l10n.nextSurah),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _SurahHeaderCard extends StatelessWidget {
  const _SurahHeaderCard({
    required this.surah,
    required this.availableCount,
    required this.isArabic,
  });

  final QuranSurah surah;
  final int availableCount;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final rev = switch (surah.revelationType) {
      'meccan' => l10n.revelationMeccan,
      'medinan' => l10n.revelationMedinan,
      _ => l10n.revelationDisputed,
    };

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        children: [
          Text(
            'سورة ${surah.nameAr}',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: scheme.primary,
              fontWeight: FontWeight.w800,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${surah.transliterationEn} — ${surah.nameEn}',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              _HeaderChip(label: '#${surah.surahNumber}'),
              _HeaderChip(label: rev),
              _HeaderChip(label: '${surah.ayahCount} ${l10n.ayahCountLabel}'),
              _HeaderChip(
                label: isArabic
                    ? '$availableCount ${l10n.versesAvailableLabel}'
                    : '$availableCount ${l10n.versesAvailableLabel}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderChip extends StatelessWidget {
  const _HeaderChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: scheme.onSurface),
      ),
    );
  }
}
