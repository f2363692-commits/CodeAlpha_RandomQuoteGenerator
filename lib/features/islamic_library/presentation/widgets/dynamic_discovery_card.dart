import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/features/islamic_library/domain/discovery_models.dart';
import 'package:quotely/features/islamic_library/presentation/islamic_library_providers.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/islamic_editorial_widgets.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';
import 'package:quotely/features/sharing/presentation/quote_image_generator_screen.dart';

/// Returns the localized display name for any of the 7 [DiscoverySection]s.
String discoverySectionLabel(DiscoverySection section, AppLocalizations l10n) {
  return switch (section) {
    DiscoverySection.quranWithTafsir => l10n.sectionQuranTafsir,
    DiscoverySection.quranTafsirRelatedQuote => l10n.sectionQuranLinked,
    DiscoverySection.hadith => l10n.sectionHadith,
    DiscoverySection.islamicWisdom => l10n.sectionIslamicWisdom,
    DiscoverySection.adhkar => l10n.sectionAdhkar,
    DiscoverySection.generalQuote => l10n.sectionGeneralQuotes,
    DiscoverySection.thematicBundle => l10n.sectionThematicBundle,
  };
}

/// Builds a [ResolvedQuoteDisplay] for any [SaveShareScope] of a
/// [LinkedReflectionBundle], strictly preserving verbatim Uthmani script and
/// citing Tafsir and Quote sources clearly.
ResolvedQuoteDisplay buildReflectionShareDisplay({
  required LinkedReflectionBundle bundle,
  required SaveShareScope scope,
  required bool isArabic,
  int tafsirIndex = 0,
  int quoteIndex = 0,
}) {
  final surah = bundle.pair.surah;
  final verse = bundle.pair.verse;
  final ayahLine = '﴿ ${verse.textUthmani} ﴾';
  final ayahCitation = isArabic
      ? 'سورة ${surah.nameAr} — الآية ${verse.ayahNumber}'
      : 'Surah ${surah.nameEn} (${surah.nameAr}) — Ayah ${verse.ayahNumber}';

  final tafsir = bundle.pair.tafsirEntries.isNotEmpty
      ? bundle.pair.tafsirEntries[tafsirIndex %
            bundle.pair.tafsirEntries.length]
      : null;
  final quote = bundle.relatedQuotes.isNotEmpty
      ? bundle.relatedQuotes[quoteIndex % bundle.relatedQuotes.length]
      : null;

  final bodyParts = <String>[ayahLine];
  final sourceParts = <String>[ayahCitation];

  if ((scope == SaveShareScope.ayahAndTafsir ||
          scope == SaveShareScope.allTogether) &&
      tafsir != null) {
    bodyParts.add('${tafsir.source.nameAr}:\n${tafsir.entry.tafsirText}');
    sourceParts.add(tafsir.source.bookTitleAr);
  }

  if ((scope == SaveShareScope.ayahAndQuote ||
          scope == SaveShareScope.allTogether) &&
      quote != null) {
    bodyParts.add('«${quote.textAr}» — ${quote.speakerAr}');
    if (quote.sourceAr.isNotEmpty) sourceParts.add(quote.sourceAr);
  }

  return ResolvedQuoteDisplay(
    quoteId: verse.id,
    primaryText: bodyParts.join('\n\n'),
    primaryLanguage: 'ar',
    authorName: ayahCitation,
    categoryName: isArabic ? 'القرآن والتفسير' : 'Quran & Tafsir',
    attributionStatus: 'verified',
    sourceName: sourceParts.join(' • '),
  );
}

/// Dynamic cross-section discovery card shared by `HomeScreen` and
/// `IslamicLibraryHomeScreen`.
///
/// Adapts its visual identity to all 7 verified sections without mixing
/// scripture with human quotes, and provides manual section chips + independent
/// item controls (`محتوى آخر`, `آية أخرى`, `اقتباس آخر`, `تفسير آخر`).
class DynamicDiscoveryCard extends ConsumerWidget {
  const DynamicDiscoveryCard({
    super.key,
    required this.showSectionSelector,
    this.showReflectionModes = true,
  });

  final bool showSectionSelector;
  final bool showReflectionModes;

  Future<SaveShareScope?> _pickScope(
    BuildContext context,
    LinkedReflectionBundle bundle,
  ) {
    final l10n = AppLocalizations.of(context);
    return showModalBottomSheet<SaveShareScope>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.saveShareScopeTitle,
                style: Theme.of(
                  ctx,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.menu_book_rounded),
                title: Text(l10n.scopeAyahOnly),
                onTap: () => Navigator.of(ctx).pop(SaveShareScope.ayahOnly),
              ),
              if (bundle.pair.hasTafsir)
                ListTile(
                  leading: const Icon(Icons.import_contacts_rounded),
                  title: Text(l10n.scopeAyahAndTafsir),
                  onTap: () =>
                      Navigator.of(ctx).pop(SaveShareScope.ayahAndTafsir),
                ),
              if (bundle.hasRelatedQuotes)
                ListTile(
                  leading: const Icon(Icons.format_quote_rounded),
                  title: Text(l10n.scopeAyahAndQuote),
                  onTap: () =>
                      Navigator.of(ctx).pop(SaveShareScope.ayahAndQuote),
                ),
              if (bundle.pair.hasTafsir && bundle.hasRelatedQuotes)
                ListTile(
                  leading: const Icon(Icons.auto_awesome_rounded),
                  title: Text(l10n.scopeAllTogether),
                  onTap: () =>
                      Navigator.of(ctx).pop(SaveShareScope.allTogether),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String msg) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final isArabic = settings.isArabic;
    final stateAsync = ref.watch(unifiedDiscoveryProvider);

    return stateAsync.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 28),
        child: Center(child: CircularProgressIndicator.adaptive()),
      ),
      error: (_, _) => const SizedBox.shrink(),
      data: (state) {
        final item = state.currentItem;
        if (item == null) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Optional Manual Section Filter Chips alongside All (Random)
            if (showSectionSelector) ...[
              Text(
                l10n.unifiedDiscoverySectionTitle,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      key: const Key('section_chip_all_random'),
                      label: Text(l10n.sectionAllRandom),
                      selected: state.pinnedSection == null,
                      onSelected: (_) => ref
                          .read(unifiedDiscoveryProvider.notifier)
                          .selectSection(null),
                    ),
                    const SizedBox(width: 8),
                    ...state.availableSections.map(
                      (sec) => Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: ChoiceChip(
                          key: Key('section_chip_${sec.name}'),
                          label: Text(discoverySectionLabel(sec, l10n)),
                          selected: state.pinnedSection == sec,
                          onSelected: (_) => ref
                              .read(unifiedDiscoveryProvider.notifier)
                              .selectSection(sec),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Dynamic Card Content by Type
            AnimatedSwitcher(
              duration: QuotelyMotion.of(context),
              switchInCurve: QuotelyMotion.curve,
              child: Card(
                key: ValueKey(
                  '${item.uniqueKey}_${state.activeTafsirIndex}_${state.activeQuoteIndex}_${state.reflectionMode.name}',
                ),
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Top Section Identity Badge
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              discoverySectionLabel(item.section, l10n),
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const Spacer(),
                          if (item.reflection != null)
                            TextButton(
                              onPressed: () => context.push(
                                '/islamic-library/quran/ayah/${item.reflection!.pair.surah.id}/${item.reflection!.pair.verse.ayahNumber}',
                              ),
                              child: Text(l10n.ayahDetailsTitle),
                            )
                          else if (item.hadith != null)
                            TextButton(
                              onPressed: () => context.push(
                                '/islamic-library/hadith/${item.hadith!.hadith.id}',
                              ),
                              child: Text(l10n.hadithDetailsTitle),
                            ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Render Body Specific to the Active Section
                      if (item.reflection != null)
                        _buildReflectionBody(
                          context,
                          ref,
                          state,
                          item.reflection!,
                          isArabic,
                        )
                      else if (item.hadith != null)
                        _buildHadithBody(context, item.hadith!, isArabic)
                      else if (item.wisdom != null)
                        _buildWisdomBody(context, item.wisdom!, isArabic)
                      else if (item.dhikr != null)
                        _buildDhikrBody(context, item.dhikr!, isArabic)
                      else if (item.generalQuote != null)
                        _buildGeneralQuoteBody(
                          context,
                          item.generalQuote!,
                          settings.languageCode,
                          settings.displayMode,
                        ),

                      const SizedBox(height: 16),
                      Divider(
                        height: 1,
                        color: scheme.outline.withValues(alpha: 0.7),
                      ),
                      const SizedBox(height: 12),

                      // Action Row: Favorite, Copy, Share, Image + Primary «محتوى آخر»
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 6,
                        runSpacing: 8,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                key: const Key('discovery_favorite_button'),
                                visualDensity: VisualDensity.compact,
                                tooltip: l10n.favoriteAdd,
                                icon: Icon(
                                  _isItemFavorite(item)
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  color: _isItemFavorite(item)
                                      ? scheme.error
                                      : null,
                                ),
                                onPressed: () async {
                                  SaveShareScope? scope;
                                  if (item.reflection != null) {
                                    scope = await _pickScope(
                                      context,
                                      item.reflection!,
                                    );
                                    if (scope == null) return;
                                  }
                                  final added = await ref
                                      .read(unifiedDiscoveryProvider.notifier)
                                      .toggleCurrentFavorite(scope: scope);
                                  if (!context.mounted) return;
                                  _showSnack(
                                    context,
                                    added
                                        ? l10n.favoriteAdded
                                        : l10n.favoriteRemoved,
                                  );
                                },
                              ),
                              IconButton(
                                key: const Key('discovery_copy_button'),
                                visualDensity: VisualDensity.compact,
                                tooltip: l10n.copyQuote,
                                icon: const Icon(Icons.copy_rounded, size: 20),
                                onPressed: () async {
                                  final display = await _resolveShareDisplay(
                                    context,
                                    state,
                                    item,
                                    isArabic,
                                    settings.languageCode,
                                    settings.displayMode,
                                  );
                                  if (display == null) return;
                                  await ref
                                      .read(quoteShareServiceProvider)
                                      .copyText(display.formatForSharing());
                                  if (!context.mounted) return;
                                  _showSnack(context, l10n.copiedToClipboard);
                                },
                              ),
                              IconButton(
                                key: const Key('discovery_image_button'),
                                visualDensity: VisualDensity.compact,
                                tooltip: l10n.createImageTooltip,
                                icon: const Icon(
                                  Icons.image_outlined,
                                  size: 20,
                                ),
                                onPressed: () async {
                                  final display = await _resolveShareDisplay(
                                    context,
                                    state,
                                    item,
                                    isArabic,
                                    settings.languageCode,
                                    settings.displayMode,
                                  );
                                  if (display == null || !context.mounted) {
                                    return;
                                  }
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => QuoteImageGeneratorScreen(
                                        resolved: display,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                key: const Key('discovery_share_button'),
                                visualDensity: VisualDensity.compact,
                                tooltip: l10n.shareQuote,
                                icon: const Icon(
                                  Icons.share_outlined,
                                  size: 20,
                                ),
                                onPressed: () async {
                                  final display = await _resolveShareDisplay(
                                    context,
                                    state,
                                    item,
                                    isArabic,
                                    settings.languageCode,
                                    settings.displayMode,
                                  );
                                  if (display == null) return;
                                  await ref
                                      .read(quoteShareServiceProvider)
                                      .shareText(
                                        display.formatForSharing(),
                                        subject: display.authorName,
                                      );
                                },
                              ),
                            ],
                          ),
                          FilledButton.icon(
                            key: const Key('discovery_another_content_button'),
                            onPressed: () => ref
                                .read(unifiedDiscoveryProvider.notifier)
                                .pickAnotherContent(),
                            icon: const Icon(Icons.shuffle_rounded, size: 18),
                            label: Text(l10n.anotherContentAction),
                          ),
                        ],
                      ),

                      // Independent Controls when viewing Quran Reflection
                      if (item.reflection != null) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            OutlinedButton.icon(
                              key: const Key('discovery_another_ayah_button'),
                              onPressed: () => ref
                                  .read(unifiedDiscoveryProvider.notifier)
                                  .pickAnotherAyah(),
                              icon: const Icon(
                                Icons.auto_stories_rounded,
                                size: 16,
                              ),
                              label: Text(l10n.anotherAyahAction),
                            ),
                            if (item.reflection!.relatedQuotes.length > 1)
                              OutlinedButton.icon(
                                key: const Key(
                                  'discovery_another_quote_button',
                                ),
                                onPressed: () => ref
                                    .read(unifiedDiscoveryProvider.notifier)
                                    .cycleRelatedQuote(),
                                icon: const Icon(
                                  Icons.format_quote_rounded,
                                  size: 16,
                                ),
                                label: Text(l10n.anotherQuoteAction),
                              ),
                            if (item.reflection!.pair.hasMultipleTafsirSources)
                              OutlinedButton.icon(
                                key: const Key(
                                  'discovery_another_tafsir_button',
                                ),
                                onPressed: () => ref
                                    .read(unifiedDiscoveryProvider.notifier)
                                    .cycleTafsirSource(),
                                icon: const Icon(
                                  Icons.import_contacts_rounded,
                                  size: 16,
                                ),
                                label: Text(l10n.anotherTafsirAction),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  bool _isItemFavorite(UnifiedDiscoveryItem item) {
    if (item.reflection != null) return item.reflection!.pair.isFavorite;
    if (item.hadith != null) return item.hadith!.isFavorite;
    if (item.wisdom != null) return item.wisdom!.isFavorite;
    if (item.dhikr != null) return item.dhikr!.isFavorite;
    if (item.generalQuote != null) return item.generalQuote!.isFavorite;
    return false;
  }

  Future<ResolvedQuoteDisplay?> _resolveShareDisplay(
    BuildContext context,
    UnifiedDiscoveryState state,
    UnifiedDiscoveryItem item,
    bool isArabic,
    String langCode,
    dynamic displayMode,
  ) async {
    if (item.reflection != null) {
      final scope = await _pickScope(context, item.reflection!);
      if (scope == null) return null;
      return buildReflectionShareDisplay(
        bundle: item.reflection!,
        scope: scope,
        isArabic: isArabic,
        tafsirIndex: state.activeTafsirIndex,
        quoteIndex: state.activeQuoteIndex,
      );
    }
    if (item.hadith != null) {
      final h = item.hadith!;
      final grade = h.gradings.isNotEmpty
          ? '${h.gradings.first.gradeAr} — ${h.gradings.first.gradedByAr}'
          : 'لم يتم التحقق من الدرجة';
      return ResolvedQuoteDisplay(
        quoteId: h.hadith.id,
        primaryText: h.hadith.hadithTextAr,
        primaryLanguage: 'ar',
        authorName: '${h.book.nameAr} (${h.hadith.hadithNumber})',
        categoryName: isArabic ? 'الأحاديث النبوية' : 'Prophetic Hadith',
        attributionStatus: 'verified',
        sourceName: grade,
      );
    }
    if (item.wisdom != null) {
      final w = item.wisdom!;
      return ResolvedQuoteDisplay(
        quoteId: w.saying.id,
        primaryText: w.saying.sayingTextAr,
        primaryLanguage: 'ar',
        authorName: w.saying.speakerAr ?? '',
        categoryName: isArabic ? w.category.nameAr : w.category.nameEn,
        attributionStatus: w.saying.attributionStatus,
        sourceName: w.saying.bookTitleAr,
      );
    }
    if (item.dhikr != null) {
      final d = item.dhikr!;
      return ResolvedQuoteDisplay(
        quoteId: d.dhikr.id,
        primaryText: d.dhikr.textAr,
        primaryLanguage: 'ar',
        authorName: d.dhikr.sourceAr,
        categoryName: isArabic ? d.category.nameAr : d.category.nameEn,
        attributionStatus: 'verified',
        sourceName: d.dhikr.takhrijAr ?? d.dhikr.sourceAr,
      );
    }
    if (item.generalQuote != null) {
      return QuoteTextResolver.resolve(
        details: item.generalQuote!,
        languageCode: langCode,
        displayMode: displayMode,
      );
    }
    return null;
  }

  Widget _buildReflectionBody(
    BuildContext context,
    WidgetRef ref,
    UnifiedDiscoveryState state,
    LinkedReflectionBundle bundle,
    bool isArabic,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final mode = state.reflectionMode;

    final tafsir = bundle.pair.tafsirEntries.isNotEmpty
        ? bundle.pair.tafsirEntries[state.activeTafsirIndex %
              bundle.pair.tafsirEntries.length]
        : null;
    final quote = bundle.relatedQuotes.isNotEmpty
        ? bundle.relatedQuotes[state.activeQuoteIndex %
              bundle.relatedQuotes.length]
        : null;

    final showTafsir =
        tafsir != null &&
        mode != ReflectionDisplayMode.ayahAndQuote &&
        mode != ReflectionDisplayMode.quoteAndAyah;
    final showQuote =
        quote != null && mode != ReflectionDisplayMode.ayahAndTafsir;
    final quoteFirst =
        mode == ReflectionDisplayMode.quoteAndAyah && quote != null;

    Widget ayahBlock() => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                isArabic
                    ? 'سورة ${bundle.pair.surah.nameAr}'
                    : 'Surah ${bundle.pair.surah.nameEn} (${bundle.pair.surah.nameAr})',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 8),
            AyahNumberOrnament(
              ayahNumber: bundle.pair.verse.ayahNumber,
              isArabic: isArabic,
            ),
          ],
        ),
        const SizedBox(height: 10),
        UthmaniVerseText(
          textUthmani: bundle.pair.verse.textUthmani,
          fontSize: 25,
        ),
        if (!isArabic && bundle.pair.hasTranslations) ...[
          const SizedBox(height: 10),
          Text(
            bundle.pair.translations.first.entry.translationText,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.65,
              color: scheme.onSurface.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${bundle.pair.translations.first.source.translatorEn}'
            '${bundle.pair.translations.first.source.version != null ? ' (v${bundle.pair.translations.first.source.version})' : ''}'
            ' • QuranEnc.com',
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.secondary,
              fontSize: 11,
            ),
          ),
        ],
      ],
    );

    Widget quoteBlock() => Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outline.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.format_quote_rounded,
                size: 18,
                color: scheme.secondary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.relatedQuoteHeading,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              '«${quote!.textAr}»',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                height: 1.75,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '— ${quote.speakerAr}',
            style: theme.textTheme.labelLarge?.copyWith(color: scheme.primary),
          ),
          if (quote.sourceAr.isNotEmpty)
            Text(quote.sourceAr, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text(
            '${l10n.relationReasonLabel}: ${isArabic ? quote.relationReasonAr : quote.relationReasonEn}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.85),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.humanQuoteDisclaimer,
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.secondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showReflectionModes) ...[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _modeChip(
                  ref,
                  l10n.modeAyahTafsirQuote,
                  ReflectionDisplayMode.ayahTafsirAndQuote,
                  mode,
                ),
                const SizedBox(width: 6),
                _modeChip(
                  ref,
                  l10n.modeAyahTafsir,
                  ReflectionDisplayMode.ayahAndTafsir,
                  mode,
                ),
                const SizedBox(width: 6),
                _modeChip(
                  ref,
                  l10n.modeAyahQuote,
                  ReflectionDisplayMode.ayahAndQuote,
                  mode,
                ),
                const SizedBox(width: 6),
                _modeChip(
                  ref,
                  l10n.modeQuoteAyah,
                  ReflectionDisplayMode.quoteAndAyah,
                  mode,
                ),
                const SizedBox(width: 6),
                _modeChip(
                  ref,
                  l10n.modeRandomDiscover,
                  ReflectionDisplayMode.randomDiscover,
                  mode,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],

        if (quoteFirst) ...[
          quoteBlock(),
          const SizedBox(height: 14),
          Divider(height: 1, color: scheme.outline.withValues(alpha: 0.7)),
          const SizedBox(height: 14),
          ayahBlock(),
        ] else ...[
          // A. Full Quranic Ayah first
          ayahBlock(),

          // B. Verified Tafsir directly below
          if (showTafsir) ...[
            const SizedBox(height: 14),
            Divider(height: 1, color: scheme.outline.withValues(alpha: 0.7)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l10n.inlineTafsirHeading,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.secondary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    tafsir.source.isSummary
                        ? l10n.tafsirSummaryBadge
                        : l10n.tafsirOriginalBadge,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.secondary,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                tafsir.entry.tafsirText,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.8),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${tafsir.source.bookTitleAr} — ${isArabic ? tafsir.source.scholarAr : tafsir.source.scholarEn}',
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.5),
            ),
          ],

          // C. Related Quote strictly separated below (when verified link exists)
          if (showQuote) ...[const SizedBox(height: 14), quoteBlock()],
        ],

        // D. Additional Related Content in the same topic (when available)
        if (bundle.hasAdditionalRelated) ...[
          const SizedBox(height: 14),
          Text(
            l10n.additionalRelatedHeading,
            style: theme.textTheme.labelLarge?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.75),
            ),
          ),
          const SizedBox(height: 6),
          ...bundle.relatedHadiths
              .take(1)
              .map(
                (rh) => Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          rh.hadith.hadithTextAr,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurface,
                            height: 1.7,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${rh.book.nameAr} (${rh.hadith.hadithNumber})'
                        '${rh.gradings.isNotEmpty ? ' • ${rh.gradings.first.gradeAr}' : ''}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: scheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ],
    );
  }

  Widget _modeChip(
    WidgetRef ref,
    String label,
    ReflectionDisplayMode target,
    ReflectionDisplayMode current,
  ) {
    return ChoiceChip(
      key: Key('reflection_mode_${target.name}'),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      selected: current == target,
      visualDensity: VisualDensity.compact,
      onSelected: (_) =>
          ref.read(unifiedDiscoveryProvider.notifier).setReflectionMode(target),
    );
  }

  Widget _buildHadithBody(
    BuildContext context,
    HadithDiscoveryData data,
    bool isArabic,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final useEnglish =
        !isArabic &&
        data.hadith.hadithTextEn != null &&
        data.hadith.hadithTextEn!.trim().isNotEmpty;
    final grade = data.gradings.isNotEmpty
        ? (useEnglish && (data.gradings.first.gradeEn ?? '').isNotEmpty
              ? '${data.gradings.first.gradeEn} — ${data.gradings.first.gradedByEn ?? data.gradings.first.gradedByAr}'
              : '${data.gradings.first.gradeAr} — ${data.gradings.first.gradedByAr}')
        : l10n.hadithUnverifiedGrade;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (useEnglish &&
            data.hadith.titleEn != null &&
            data.hadith.titleEn!.isNotEmpty) ...[
          Text(
            data.hadith.titleEn!,
            style: theme.textTheme.labelLarge?.copyWith(
              color: scheme.secondary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
        ] else if (data.hadith.narratorAr != null &&
            data.hadith.narratorAr!.isNotEmpty) ...[
          Text(
            data.hadith.narratorAr!,
            style: theme.textTheme.labelLarge?.copyWith(
              color: scheme.secondary,
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (useEnglish)
          Text(
            data.hadith.hadithTextEn!,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 17.5,
              height: 1.65,
            ),
          )
        else
          Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              data.hadith.hadithTextAr,
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 20,
                height: 1.85,
              ),
            ),
          ),
        const SizedBox(height: 14),
        Builder(
          builder: (context) {
            final colors = context.qColors;
            final bookTitle =
                '${useEnglish ? data.book.nameEn : data.book.nameAr} (${data.hadith.hadithNumber})';
            final takhrij = (data.hadith.takhrijAr ?? '').trim();
            final showTakhrij = takhrij.isNotEmpty && !grade.contains(takhrij);
            return Container(
              padding: const EdgeInsets.all(QuotelySpacing.md),
              decoration: BoxDecoration(
                color: colors.surfaceElevated,
                borderRadius: BorderRadius.circular(QuotelySpacing.innerRadius),
                border: Border.all(color: colors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.menu_book_outlined,
                        size: 16,
                        color: colors.primary,
                      ),
                      const SizedBox(width: QuotelySpacing.sm),
                      Expanded(
                        child: Text(
                          bookTitle,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.verified_outlined,
                        size: 16,
                        color: colors.secondary,
                      ),
                      const SizedBox(width: QuotelySpacing.sm),
                      Expanded(
                        child: Text(
                          '${l10n.hadithGradeLabel}: $grade',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (showTakhrij) ...[
                    const SizedBox(height: 6),
                    Text(
                      takhrij,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.textSecondary,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildWisdomBody(
    BuildContext context,
    WisdomDiscoveryData data,
    bool isArabic,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isVerifiedPrimary = data.saying.attributionStatus == 'verified';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Directionality(
          textDirection: TextDirection.rtl,
          child: Text(
            '«${data.saying.sayingTextAr}»',
            style: theme.textTheme.titleLarge?.copyWith(
              fontSize: 20,
              height: 1.85,
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (data.saying.speakerAr != null && data.saying.speakerAr!.isNotEmpty)
          Text(
            '— ${data.saying.speakerAr}',
            style: theme.textTheme.titleMedium?.copyWith(
              color: scheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        if (data.saying.bookTitleAr != null &&
            data.saying.bookTitleAr!.isNotEmpty)
          Text(
            '${data.saying.bookTitleAr}'
            '${(data.saying.volumePage != null && data.saying.volumePage!.isNotEmpty && !data.saying.volumePage!.startsWith('http')) ? ' (${data.saying.volumePage})' : ''}'
            ' • ${isArabic ? data.category.nameAr : data.category.nameEn}',
            style: theme.textTheme.bodyMedium,
          ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: (isVerifiedPrimary ? scheme.primary : scheme.secondary)
                    .withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isVerifiedPrimary
                        ? Icons.verified_outlined
                        : Icons.bookmark_added_outlined,
                    size: 14,
                    color: isVerifiedPrimary
                        ? scheme.primary
                        : scheme.secondary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    isVerifiedPrimary
                        ? l10n.wisdomVerifiedPrimary
                        : l10n.wisdomAttributedCited,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: isVerifiedPrimary
                          ? scheme.primary
                          : scheme.secondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              l10n.humanQuoteDisclaimer,
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.secondary,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDhikrBody(
    BuildContext context,
    DhikrDiscoveryData data,
    bool isArabic,
  ) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Directionality(
          textDirection: TextDirection.rtl,
          child: Text(
            data.dhikr.textAr,
            style: theme.textTheme.titleLarge?.copyWith(
              fontSize: 21,
              height: 1.9,
            ),
          ),
        ),
        if (!isArabic &&
            data.dhikr.textEn != null &&
            data.dhikr.textEn!.trim().isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            data.dhikr.textEn!,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
          ),
        ],
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            Chip(
              label: Text(
                isArabic ? data.category.nameAr : data.category.nameEn,
              ),
            ),
            if (data.dhikr.repeatCount != null)
              Chip(
                label: Text(
                  '${l10n.dhikrRepeatLabel}: ${data.dhikr.repeatCount}',
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          data.dhikr.takhrijAr ?? data.dhikr.sourceAr,
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildGeneralQuoteBody(
    BuildContext context,
    dynamic quoteDetails,
    String langCode,
    dynamic displayMode,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final effectiveLang = quoteDetails.quote.originalLanguage == 'hi'
        ? 'hi'
        : langCode;
    final resolved = QuoteTextResolver.resolve(
      details: quoteDetails,
      languageCode: effectiveLang,
      displayMode: displayMode,
    );
    if (resolved == null) return const SizedBox.shrink();

    final isHindi = effectiveLang == 'hi';
    final nationality = quoteDetails.author.nationality as String?;
    final authorDisplay =
        isHindi &&
            quoteDetails.author.nameHi != null &&
            (quoteDetails.author.nameHi as String).isNotEmpty
        ? '${quoteDetails.author.nameHi} (${quoteDetails.author.nameEn})'
        : resolved.authorName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isHindi || (nationality != null && nationality.isNotEmpty)) ...[
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              if (isHindi)
                Chip(
                  visualDensity: VisualDensity.compact,
                  label: Text(
                    langCode == 'ar' ? 'हिन्दी • الهندية' : 'हिन्दी • Hindi',
                    style: const TextStyle(fontSize: 11.5),
                  ),
                ),
              if (nationality != null && nationality.isNotEmpty)
                Chip(
                  visualDensity: VisualDensity.compact,
                  label: Text(
                    nationality,
                    style: const TextStyle(fontSize: 11.5),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        Directionality(
          textDirection: isHindi
              ? TextDirection.ltr
              : (resolved.primaryLanguage == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr),
          child: Text(
            resolved.primaryText,
            style: theme.textTheme.titleLarge?.copyWith(
              fontSize: isHindi ? 20.5 : 20,
              height: isHindi ? 1.8 : 1.7,
            ),
          ),
        ),
        if (resolved.hasSecondaryOriginal) ...[
          const SizedBox(height: 10),
          Text(
            resolved.secondaryText!,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Text(
          '— $authorDisplay',
          style: theme.textTheme.titleMedium?.copyWith(
            color: scheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          [
            resolved.categoryName,
            if (resolved.sourceName != null && resolved.sourceName!.isNotEmpty)
              resolved.sourceName!,
          ].join(' • '),
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}
