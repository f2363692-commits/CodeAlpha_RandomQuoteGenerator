import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_image_exporter.dart';
import 'package:quotely/features/sharing/domain/quote_image_template.dart';

/// Offline Quote Image Generator screen with live preview, 5 editorial
/// templates, aspect ratio toggle, adaptive typography, local PNG save,
/// and native image sharing.
class QuoteImageGeneratorScreen extends ConsumerStatefulWidget {
  const QuoteImageGeneratorScreen({super.key, required this.resolved});

  final ResolvedQuoteDisplay resolved;

  @override
  ConsumerState<QuoteImageGeneratorScreen> createState() =>
      _QuoteImageGeneratorScreenState();
}

class _QuoteImageGeneratorScreenState
    extends ConsumerState<QuoteImageGeneratorScreen> {
  final GlobalKey _boundaryKey = GlobalKey();
  late QuoteImageTemplate _template;
  QuoteImageAspectRatio _aspectRatio = QuoteImageAspectRatio.square;
  bool _showCategory = true;
  bool _isExporting = false;

  @override
  void initState() {
    super.initState();
    _template = QuoteImageTemplate.presets.first;
  }

  Future<void> _saveImage() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);
    final l10n = AppLocalizations.of(context);
    try {
      final exporter = ref.read(quoteImageExporterProvider);
      final bytes = await exporter.capturePngBytes(_boundaryKey);
      await exporter.savePngLocally(bytes, quoteId: widget.resolved.quoteId);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.imageSavedSuccess),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.imageExportError),
            behavior: SnackBarBehavior.floating,
          ),
        );
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Future<void> _shareImage() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);
    final l10n = AppLocalizations.of(context);
    try {
      final exporter = ref.read(quoteImageExporterProvider);
      final bytes = await exporter.capturePngBytes(_boundaryKey);
      final file = await exporter.savePngLocally(
        bytes,
        quoteId: widget.resolved.quoteId,
      );
      await exporter.shareImageFile(
        file,
        caption: widget.resolved.formatForSharing(),
        subject: widget.resolved.authorName,
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.imageExportError),
            behavior: SnackBarBehavior.floating,
          ),
        );
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isArabicUi = ref.watch(appSettingsProvider).isArabic;
    final resolved = widget.resolved;

    final adaptiveFontSize = computeAdaptiveQuoteFontSize(
      primaryText: resolved.primaryText,
      isArabic: resolved.primaryLanguage == 'ar',
      hasSecondaryText: resolved.hasSecondaryOriginal,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.imageGeneratorTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                // Live Export Preview wrapped in RepaintBoundary
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: RepaintBoundary(
                      key: _boundaryKey,
                      child: AspectRatio(
                        aspectRatio: _aspectRatio.ratio,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: _template.backgroundColors,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: _template.borderColor,
                              width: 1.5,
                            ),
                          ),
                          padding: const EdgeInsets.all(28),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Top row: Category pill + Brand mark
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  if (_showCategory)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: _template.accentColor.withValues(
                                          alpha: 0.16,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Text(
                                        resolved.categoryName,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: _template.accentColor,
                                        ),
                                      ),
                                    )
                                  else
                                    const SizedBox.shrink(),
                                  Text(
                                    'QUOTELY',
                                    style: TextStyle(
                                      fontSize: 11,
                                      letterSpacing: 2.0,
                                      fontWeight: FontWeight.w700,
                                      color: _template.accentColor.withValues(
                                        alpha: 0.85,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const Spacer(),

                              // Decorative quote mark
                              Align(
                                alignment: resolved.primaryLanguage == 'ar'
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: Text(
                                  resolved.primaryLanguage == 'ar' ? '«' : '“',
                                  style: TextStyle(
                                    fontSize: 38,
                                    height: 0.85,
                                    fontWeight: FontWeight.w700,
                                    color: _template.accentColor.withValues(
                                      alpha: 0.6,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),

                              // Primary quote text with FittedBox scaleDown guard
                              // so even exceptionally long quotes never clip
                              Flexible(
                                flex: 6,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: resolved.primaryLanguage == 'ar'
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 340,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Directionality(
                                          textDirection:
                                              resolved.primaryLanguage == 'ar'
                                              ? TextDirection.rtl
                                              : TextDirection.ltr,
                                          child: Text(
                                            resolved.primaryText,
                                            style: TextStyle(
                                              fontSize: adaptiveFontSize,
                                              fontWeight: FontWeight.w600,
                                              height:
                                                  resolved.primaryLanguage ==
                                                      'ar'
                                                  ? 1.75
                                                  : 1.45,
                                              color: _template.textColor,
                                              fontFamilyFallback: const [
                                                'Noto Naskh Arabic',
                                                'Georgia',
                                                'serif',
                                                'sans-serif',
                                              ],
                                            ),
                                          ),
                                        ),
                                        if (resolved.hasSecondaryOriginal) ...[
                                          const SizedBox(height: 12),
                                          Directionality(
                                            textDirection:
                                                resolved.secondaryLanguage ==
                                                    'ar'
                                                ? TextDirection.rtl
                                                : TextDirection.ltr,
                                            child: Text(
                                              resolved.secondaryText!,
                                              style: TextStyle(
                                                fontSize:
                                                    adaptiveFontSize * 0.72,
                                                fontStyle: FontStyle.italic,
                                                height:
                                                    resolved.secondaryLanguage ==
                                                        'ar'
                                                    ? 1.65
                                                    : 1.4,
                                                color: _template.textColor
                                                    .withValues(alpha: 0.72),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              const Spacer(),

                              // Hairline divider & Author attribution
                              Container(
                                height: 1,
                                color: _template.accentColor.withValues(
                                  alpha: 0.35,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '— ${resolved.authorName}',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: _template.authorColor,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // Template selector
                Text(
                  l10n.imageTemplateLabel,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 74,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: QuoteImageTemplate.presets.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final item = QuoteImageTemplate.presets[index];
                      final selected = item.id == _template.id;
                      return InkWell(
                        key: Key('template_${item.id}'),
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => setState(() => _template = item),
                        child: Container(
                          width: 112,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: item.backgroundColors,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: selected
                                  ? scheme.primary
                                  : item.borderColor,
                              width: selected ? 2.5 : 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.label(isArabicUi),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: item.textColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 18),

                // Aspect ratio & Category toggle
                Row(
                  children: [
                    Expanded(
                      child: SegmentedButton<QuoteImageAspectRatio>(
                        segments: QuoteImageAspectRatio.values
                            .map(
                              (ar) => ButtonSegment(
                                value: ar,
                                label: Text(ar.label),
                              ),
                            )
                            .toList(),
                        selected: {_aspectRatio},
                        onSelectionChanged: (sel) {
                          setState(() => _aspectRatio = sel.first);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilterChip(
                      label: Text(l10n.categoriesSection),
                      selected: _showCategory,
                      onSelected: (v) => setState(() => _showCategory = v),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Save & Share Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('save_quote_image_button'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: _isExporting ? null : _saveImage,
                        icon: const Icon(Icons.download_rounded),
                        label: Text(l10n.saveImageAction),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        key: const Key('share_quote_image_button'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: _isExporting ? null : _shareImage,
                        icon: const Icon(Icons.share_rounded),
                        label: Text(l10n.shareImageAction),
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
  }
}
