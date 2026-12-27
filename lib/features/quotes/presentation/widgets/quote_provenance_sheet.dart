import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/platform/platform_bridge.dart';
import 'package:quotely/features/quotes/domain/quote_provenance.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';

/// Displays full structured provenance, attribution level explanation,
/// license details, and clickable/copyable source URL for a quote.
Future<void> showQuoteProvenanceSheet(
  BuildContext context, {
  required QuoteWithDetails details,
  required ResolvedQuoteDisplay resolved,
}) {
  final isArabic = Localizations.localeOf(context).languageCode == 'ar';
  final info = QuoteProvenanceInfo.fromDetails(
    details,
    resolved,
    isArabic: isArabic,
  );

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) =>
        _QuoteProvenanceSheetContent(info: info, isArabic: isArabic),
  );
}

class _QuoteProvenanceSheetContent extends StatelessWidget {
  const _QuoteProvenanceSheetContent({
    required this.info,
    required this.isArabic,
  });

  final QuoteProvenanceInfo info;
  final bool isArabic;

  (String label, String explanation, Color color, IconData icon) _levelMeta(
    ColorScheme scheme,
  ) {
    return switch (info.level) {
      QuoteAttributionLevel.verifiedPrimary => (
        isArabic
            ? 'موثّق من المصدر الأصلي (Verified Primary)'
            : 'Verified Primary',
        isArabic
            ? 'النص منقول عن عمل أدبي أو كتاب أصلي موثق ويمكن التحقق منه مباشرة.'
            : 'Verified directly against a primary literary work or historical text.',
        Colors.green.shade700,
        Icons.verified_rounded,
      ),
      QuoteAttributionLevel.verifiedSecondary => (
        isArabic
            ? 'موثّق بمرجع ثانوي (Verified Secondary)'
            : 'Verified Secondary',
        isArabic
            ? 'النص منسوب بمصدر ثانوي موثق يذكر العمل أو المرجع المنشور.'
            : 'Verified via a documented secondary citation naming the work.',
        scheme.primary,
        Icons.fact_check_outlined,
      ),
      QuoteAttributionLevel.attributed => (
        isArabic ? 'منسوب دون مرجع أولي (Attributed)' : 'Attributed',
        isArabic
            ? 'الاقتباس منسوب إلى قائله في مجموعات متداولة، دون مرجع كتابي أولي قاطع.'
            : 'Attributed to this author in curated collections without a primary book citation.',
        Colors.amber.shade800,
        Icons.format_quote_rounded,
      ),
      QuoteAttributionLevel.disputed => (
        isArabic ? 'نسبة مختلف فيها (Disputed)' : 'Disputed',
        isArabic
            ? 'توجد آراء متعارضة حول صحة نسبة هذا القول إلى قائله.'
            : 'Scholarly or historical sources disagree on the true authorship.',
        Colors.deepOrange.shade700,
        Icons.help_outline_rounded,
      ),
      QuoteAttributionLevel.misattributed => (
        isArabic ? 'نسبة غير صحيحة (Misattributed)' : 'Misattributed',
        isArabic
            ? 'ثبت أن هذا القول منسوب خطأً إلى غير صاحبه.'
            : 'Documented as wrongly attributed to this author.',
        scheme.error,
        Icons.report_gmailerrorred_rounded,
      ),
      QuoteAttributionLevel.unverified => (
        isArabic ? 'غير موثّق النسبة (Unverified)' : 'Unverified',
        isArabic
            ? 'لم يثبت مؤلفه أو مصدره الأصلي بدليل موثوق، ويُعرض بشفافية دون انتحال.'
            : 'Author or primary source is not verified; displayed transparently without fabricating attribution.',
        scheme.outline,
        Icons.info_outline_rounded,
      ),
      QuoteAttributionLevel.personal => (
        isArabic ? 'اقتباس شخصي (Personal)' : 'Personal',
        isArabic
            ? 'اقتباس أضافه المستخدم محليًا على جهازه.'
            : 'User-created personal quotation stored locally.',
        scheme.secondary,
        Icons.edit_note_rounded,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final (label, explanation, color, icon) = _levelMeta(scheme);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            isArabic
                ? 'توثيق المصدر والنسبة'
                : 'Quote Provenance & Attribution',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: color.withValues(alpha: 0.35)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(explanation, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _MetaRow(
            label: isArabic ? 'المؤلف' : 'Author',
            value: info.authorName,
          ),
          _MetaRow(
            label: isArabic ? 'اللغة الأصلية' : 'Original Language',
            value: info.originalLanguage.toUpperCase(),
          ),
          if (info.book != null && info.book!.isNotEmpty)
            _MetaRow(
              label: isArabic ? 'العمل / الكتاب' : 'Original Work / Book',
              value: info.book!,
            ),
          if (info.chapter != null && info.chapter!.isNotEmpty)
            _MetaRow(
              label: isArabic ? 'الفصل / القسم' : 'Chapter / Section',
              value: info.chapter!,
            ),
          if (info.page != null && info.page!.isNotEmpty)
            _MetaRow(label: isArabic ? 'الصفحة' : 'Page', value: info.page!),
          _MetaRow(
            label: isArabic ? 'نوع المصدر' : 'Source Type',
            value: info.sourceType,
          ),
          if (info.translatorAttribution != null &&
              info.translatorAttribution!.isNotEmpty)
            _MetaRow(
              label: isArabic ? 'المترجم' : 'Translator',
              value: info.translatorAttribution!,
            ),
          if (info.licenseName != null && info.licenseName!.isNotEmpty)
            _MetaRow(
              label: isArabic ? 'الترخيص' : 'License',
              value: info.licenseName!,
            ),
          if (info.bibliographicReference != null &&
              info.bibliographicReference!.isNotEmpty)
            _MetaRow(
              label: isArabic
                  ? 'المرجع الببليوغرافي'
                  : 'Bibliographic Reference',
              value: info.bibliographicReference!,
            ),
          if (info.attributionEvidence.isNotEmpty)
            _MetaRow(
              label: isArabic ? 'دليل التوثيق' : 'Attribution Evidence',
              value: info.attributionEvidence,
            ),
          if (info.hasValidSourceUrl) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () async {
                      try {
                        await PlatformBridge.openExternalUrl(info.sourceUrl!);
                      } catch (_) {
                        if (!context.mounted) return;
                        await Clipboard.setData(
                          ClipboardData(text: info.sourceUrl!),
                        );
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isArabic
                                  ? 'تم نسخ رابط المصدر'
                                  : 'Source URL copied',
                            ),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.open_in_new_rounded, size: 18),
                    label: Text(
                      isArabic ? 'فتح المصدر الأصلي' : 'Open Original Source',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.outlined(
                  tooltip: isArabic ? 'نسخ الرابط' : 'Copy URL',
                  onPressed: () async {
                    await Clipboard.setData(
                      ClipboardData(text: info.sourceUrl!),
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isArabic ? 'تم نسخ رابط المصدر' : 'Source URL copied',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.copy_rounded, size: 18),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 128,
            child: Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: SelectableText(value, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
