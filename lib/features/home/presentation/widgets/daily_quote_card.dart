import 'package:flutter/material.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';

/// Editorial card presenting the stable Daily Quote for the user's local day.
class DailyQuoteCard extends StatelessWidget {
  const DailyQuoteCard({
    super.key,
    required this.resolved,
    required this.formattedDate,
    required this.onCopy,
    required this.onShare,
  });

  final ResolvedQuoteDisplay resolved;
  final String formattedDate;
  final VoidCallback onCopy;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: scheme.secondary.withValues(alpha: 0.35),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: scheme.secondary.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.wb_sunny_outlined,
                      size: 14,
                      color: scheme.secondary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.dailyQuoteBadge,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.secondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  formattedDate,
                  style: theme.textTheme.labelMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                tooltip: l10n.copyQuote,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.copy_rounded,
                  size: 18,
                  color: scheme.onSurface.withValues(alpha: 0.72),
                ),
                onPressed: onCopy,
              ),
              IconButton(
                tooltip: l10n.shareQuote,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.share_outlined,
                  size: 18,
                  color: scheme.onSurface.withValues(alpha: 0.72),
                ),
                onPressed: onShare,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Directionality(
            textDirection: resolved.primaryLanguage == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Text(
              '“${resolved.primaryText}”',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                height: resolved.primaryLanguage == 'ar' ? 1.75 : 1.5,
              ),
            ),
          ),
          if (resolved.hasSecondaryOriginal) ...[
            const SizedBox(height: 10),
            Directionality(
              textDirection: resolved.secondaryLanguage == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: Text(
                resolved.secondaryText!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  height: resolved.secondaryLanguage == 'ar' ? 1.7 : 1.45,
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '— ${resolved.authorName}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.primary,
                ),
              ),
              Text('•', style: theme.textTheme.bodyMedium),
              Text(resolved.categoryName, style: theme.textTheme.bodyMedium),
              if (resolved.sourceName != null &&
                  resolved.sourceName!.isNotEmpty) ...[
                Text('•', style: theme.textTheme.bodyMedium),
                Text(
                  resolved.sourceName!,
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
