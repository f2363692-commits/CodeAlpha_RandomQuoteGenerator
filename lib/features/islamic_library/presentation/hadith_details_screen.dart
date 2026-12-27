import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/islamic_library/domain/discovery_models.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';
import 'package:quotely/features/sharing/presentation/quote_image_generator_screen.dart';

enum _HadithViewMode { appLanguage, bilingual, arabicOnly, englishOnly }

/// Full Hadith Details view:
/// - Arabic & English Matn (with language / bilingual view toggle)
/// - Narrator (`narratorAr` / `narratorEn`)
/// - Scholarly Grade & Authority (`gradeAr` + `gradedByAr`, or explicit unverified)
/// - Takhrij & Source attribution (`takhrijAr` / `referenceAr`)
/// - Scholarly Explanation (`explanationAr` / `explanationEn` strictly separated)
/// - Favorite (`quotely.db`), Copy, Native Share, Share as Image, Prev/Next navigation
class HadithDetailsScreen extends ConsumerStatefulWidget {
  const HadithDetailsScreen({super.key, required this.hadithId});

  final int hadithId;

  @override
  ConsumerState<HadithDetailsScreen> createState() =>
      _HadithDetailsScreenState();
}

class _HadithDetailsScreenState extends ConsumerState<HadithDetailsScreen> {
  _HadithViewMode _viewMode = _HadithViewMode.bilingual;
  bool _recordedHistory = false;

  ResolvedQuoteDisplay _buildShareDisplay(
    HadithDiscoveryData data,
    bool isArabic,
  ) {
    final hasEn =
        data.hadith.hadithTextEn != null &&
        data.hadith.hadithTextEn!.trim().isNotEmpty;
    final useEn =
        hasEn &&
        (_viewMode == _HadithViewMode.englishOnly ||
            (!isArabic && _viewMode == _HadithViewMode.appLanguage));
    final grade = data.gradings.isNotEmpty
        ? (useEn && (data.gradings.first.gradeEn ?? '').isNotEmpty
              ? '${data.gradings.first.gradeEn} — ${data.gradings.first.gradedByEn ?? data.gradings.first.gradedByAr}'
              : '${data.gradings.first.gradeAr} — ${data.gradings.first.gradedByAr}')
        : 'لم يتم التحقق من الدرجة';

    final bookTitle = useEn ? data.book.nameEn : data.book.nameAr;
    return ResolvedQuoteDisplay(
      quoteId: data.hadith.id,
      primaryText: useEn ? data.hadith.hadithTextEn! : data.hadith.hadithTextAr,
      primaryLanguage: useEn ? 'en' : 'ar',
      secondaryText: (_viewMode == _HadithViewMode.bilingual && hasEn)
          ? data.hadith.hadithTextEn
          : null,
      secondaryLanguage: (_viewMode == _HadithViewMode.bilingual && hasEn)
          ? 'en'
          : null,
      authorName: '$bookTitle (${data.hadith.hadithNumber})',
      categoryName: isArabic ? 'الأحاديث النبوية' : 'Prophetic Hadith',
      attributionStatus: 'verified',
      sourceName: grade,
    );
  }

  Future<void> _toggleFavorite(HadithDiscoveryData data) async {
    final added = await ref
        .read(islamicLibraryRepositoryProvider)
        .toggleFavorite(contentType: 'hadith', contentId: data.hadith.id);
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
    final detailAsync = ref.watch(hadithDetailProvider(widget.hadithId));
    final listAsync = ref.watch(filteredHadithsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.hadithDetailsTitle,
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
              data: (data) {
                if (data == null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: IslamicTransparencyBanner(
                        icon: Icons.info_outline_rounded,
                        title: l10n.hadithNoResultsTitle,
                        body: l10n.hadithNoResultsSubtitle,
                      ),
                    ),
                  );
                }

                if (!_recordedHistory) {
                  _recordedHistory = true;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref
                        .read(islamicLibraryRepositoryProvider)
                        .recordReadingHistory(
                          contentType: 'hadith',
                          contentId: data.hadith.id,
                          titleSnapshot:
                              '${data.book.nameAr} (${data.hadith.hadithNumber})',
                        )
                        .then((_) {
                          if (mounted) {
                            ref.invalidate(islamicReadingHistoryProvider);
                          }
                        });
                  });
                }

                final hasEn =
                    data.hadith.hadithTextEn != null &&
                    data.hadith.hadithTextEn!.trim().isNotEmpty;
                final showAr =
                    _viewMode == _HadithViewMode.bilingual ||
                    _viewMode == _HadithViewMode.arabicOnly ||
                    (_viewMode == _HadithViewMode.appLanguage &&
                        (isArabic || !hasEn));
                final showEn =
                    hasEn &&
                    (_viewMode == _HadithViewMode.bilingual ||
                        _viewMode == _HadithViewMode.englishOnly ||
                        (_viewMode == _HadithViewMode.appLanguage &&
                            !isArabic));

                final shareDisplay = _buildShareDisplay(data, isArabic);
                final allItems = listAsync.valueOrNull ?? const [];
                final idx = allItems.indexWhere(
                  (e) => e.hadith.id == data.hadith.id,
                );
                final prevId = idx > 0 ? allItems[idx - 1].hadith.id : null;
                final nextId = (idx >= 0 && idx + 1 < allItems.length)
                    ? allItems[idx + 1].hadith.id
                    : null;

                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    // Script / Language Toggle Pills
                    if (hasEn)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              ChoiceChip(
                                key: const Key('hadith_mode_bilingual'),
                                label: Text(l10n.hadithBilingualLabel),
                                selected:
                                    _viewMode == _HadithViewMode.bilingual,
                                onSelected: (_) => setState(
                                  () => _viewMode = _HadithViewMode.bilingual,
                                ),
                              ),
                              const SizedBox(width: 8),
                              ChoiceChip(
                                key: const Key('hadith_mode_ar'),
                                label: const Text('العربية'),
                                selected:
                                    _viewMode == _HadithViewMode.arabicOnly,
                                onSelected: (_) => setState(
                                  () => _viewMode = _HadithViewMode.arabicOnly,
                                ),
                              ),
                              const SizedBox(width: 8),
                              ChoiceChip(
                                key: const Key('hadith_mode_en'),
                                label: const Text('English'),
                                selected:
                                    _viewMode == _HadithViewMode.englishOnly,
                                onSelected: (_) => setState(
                                  () => _viewMode = _HadithViewMode.englishOnly,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Prophetic Hadith Matn Card (strictly separated from explanation)
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                Chip(
                                  label: Text(
                                    '${isArabic ? data.book.nameAr : data.book.nameEn} (${data.hadith.hadithNumber})',
                                  ),
                                ),
                                if (data.hadith.chapterAr != null &&
                                    data.hadith.chapterAr!.isNotEmpty)
                                  Chip(
                                    label: Text(
                                      isArabic
                                          ? data.hadith.chapterAr!
                                          : (data.hadith.chapterEn ??
                                                data.hadith.chapterAr!),
                                    ),
                                  ),
                              ],
                            ),
                            if (data.hadith.titleEn != null &&
                                data.hadith.titleEn!.trim().isNotEmpty &&
                                showEn) ...[
                              const SizedBox(height: 10),
                              Text(
                                data.hadith.titleEn!,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: scheme.secondary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                            if (data.hadith.narratorAr != null &&
                                data.hadith.narratorAr!.trim().isNotEmpty &&
                                showAr) ...[
                              const SizedBox(height: 10),
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: Text(
                                  'الراوي: ${data.hadith.narratorAr!}',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: scheme.secondary,
                                  ),
                                ),
                              ),
                            ],
                            if (showAr) ...[
                              const SizedBox(height: 12),
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: Text(
                                  data.hadith.hadithTextAr,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontSize: 21,
                                    height: 1.9,
                                  ),
                                ),
                              ),
                            ],
                            if (showEn) ...[
                              if (showAr) ...[
                                const SizedBox(height: 14),
                                Divider(
                                  height: 1,
                                  color: scheme.outline.withValues(alpha: 0.6),
                                ),
                                const SizedBox(height: 14),
                              ] else
                                const SizedBox(height: 12),
                              if (data.hadith.narratorEn != null &&
                                  data.hadith.narratorEn!
                                      .trim()
                                      .isNotEmpty) ...[
                                Text(
                                  data.hadith.narratorEn!,
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: scheme.secondary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                              ],
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Text(
                                  data.hadith.hadithTextEn!,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: 16.5,
                                    height: 1.65,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 16),
                            Divider(
                              height: 1,
                              color: scheme.outline.withValues(alpha: 0.6),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                IconButton(
                                  key: const Key(
                                    'hadith_detail_favorite_button',
                                  ),
                                  tooltip: l10n.favoriteAdd,
                                  icon: Icon(
                                    data.isFavorite
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    color: data.isFavorite
                                        ? scheme.error
                                        : null,
                                  ),
                                  onPressed: () => _toggleFavorite(data),
                                ),
                                IconButton(
                                  key: const Key('hadith_detail_copy_button'),
                                  tooltip: l10n.copyQuote,
                                  icon: const Icon(Icons.copy_rounded),
                                  onPressed: () async {
                                    await ref
                                        .read(quoteShareServiceProvider)
                                        .copyText(
                                          shareDisplay.formatForSharing(),
                                        );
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
                                ),
                                IconButton(
                                  key: const Key('hadith_detail_share_button'),
                                  tooltip: l10n.shareQuote,
                                  icon: const Icon(Icons.share_outlined),
                                  onPressed: () {
                                    ref
                                        .read(quoteShareServiceProvider)
                                        .shareText(
                                          shareDisplay.formatForSharing(),
                                          subject: shareDisplay.authorName,
                                        );
                                  },
                                ),
                                FilledButton.tonalIcon(
                                  key: const Key('hadith_detail_image_button'),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) =>
                                            QuoteImageGeneratorScreen(
                                              resolved: shareDisplay,
                                            ),
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.image_outlined,
                                    size: 18,
                                  ),
                                  label: Text(l10n.createImageTooltip),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Scholarly Grade & Takhrij Metadata Card
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.hadithGradeLabel,
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            if (data.gradings.isEmpty)
                              Text(
                                l10n.hadithUnverifiedGrade,
                                style: theme.textTheme.bodyMedium,
                              )
                            else
                              ...data.gradings.map(
                                (g) => Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    '• ${!isArabic && (g.gradeEn ?? '').isNotEmpty ? g.gradeEn : g.gradeAr} — '
                                    '${!isArabic && (g.gradedByEn ?? '').isNotEmpty ? g.gradedByEn : g.gradedByAr}'
                                    '${g.gradingSourceRef != null ? ' (${g.gradingSourceRef})' : ''}',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.55,
                                    ),
                                  ),
                                ),
                              ),
                            if ((data.hadith.takhrijAr?.isNotEmpty ?? false) ||
                                (data.hadith.referenceAr?.isNotEmpty ??
                                    false)) ...[
                              const SizedBox(height: 12),
                              Text(
                                l10n.hadithTakhrijLabel,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (data.hadith.takhrijAr?.isNotEmpty ?? false)
                                Text(
                                  data.hadith.takhrijAr!,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              if (data.hadith.referenceAr?.isNotEmpty ?? false)
                                Text(
                                  data.hadith.referenceAr!,
                                  style: theme.textTheme.bodyMedium,
                                ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    // Explanation Card (strictly separated from Matn)
                    if ((data.hadith.explanationAr?.isNotEmpty ?? false) ||
                        (data.hadith.explanationEn?.isNotEmpty ?? false) ||
                        data.explanations.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Card(
                        margin: EdgeInsets.zero,
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.menu_book_outlined,
                                    size: 18,
                                    color: scheme.secondary,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    l10n.hadithExplanationLabel,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                          color: scheme.primary,
                                          fontWeight: FontWeight.w800,
                                        ),
                                  ),
                                ],
                              ),
                              if ((data.hadith.explanationAr?.isNotEmpty ??
                                      false) &&
                                  showAr) ...[
                                const SizedBox(height: 10),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Text(
                                    data.hadith.explanationAr!,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      height: 1.85,
                                    ),
                                  ),
                                ),
                              ],
                              if ((data.hadith.explanationEn?.isNotEmpty ??
                                      false) &&
                                  showEn) ...[
                                const SizedBox(height: 10),
                                Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Text(
                                    data.hadith.explanationEn!,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      height: 1.65,
                                    ),
                                  ),
                                ),
                              ],
                              ...data.explanations.map(
                                (exp) => Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Text(
                                    '${exp.explanationTextAr}\n— ${exp.scholarAr} (${exp.bookTitleAr})',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.7,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],

                    // Prev / Next Hadith navigation
                    if (prevId != null || nextId != null) ...[
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: prevId == null
                                  ? null
                                  : () => context.pushReplacement(
                                      '/islamic-library/hadith/$prevId',
                                    ),
                              icon: const Icon(Icons.chevron_left_rounded),
                              label: Text(isArabic ? 'السابق' : 'Previous'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: nextId == null
                                  ? null
                                  : () => context.pushReplacement(
                                      '/islamic-library/hadith/$nextId',
                                    ),
                              icon: const Icon(Icons.chevron_right_rounded),
                              label: Text(isArabic ? 'التالي' : 'Next'),
                            ),
                          ),
                        ],
                      ),
                    ],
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
