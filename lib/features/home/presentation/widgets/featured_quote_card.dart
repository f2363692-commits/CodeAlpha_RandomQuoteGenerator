import 'package:flutter/material.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';

/// Hero editorial card displaying the active random quotation with smooth
/// transitions, bilingual typography balance, and attribution details.
class FeaturedQuoteCard extends StatelessWidget {
  const FeaturedQuoteCard({super.key, required this.resolved});

  final ResolvedQuoteDisplay resolved;

  String _attributionLabel(AppLocalizations l10n, String status) {
    return switch (status) {
      'verified' => l10n.attributionVerified,
      'traditional' => l10n.attributionTraditional,
      'personal' => l10n.attributionPersonal,
      _ => l10n.attributionAttributed,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 320),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            final slide = Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(animation);
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(position: slide, child: child),
            );
          },
          child: Column(
            key: ValueKey<String>(
              '${resolved.quoteId}_${resolved.primaryLanguage}_${resolved.hasSecondaryOriginal}',
            ),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Category & Attribution header row
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      resolved.categoryName,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        resolved.attributionStatus == 'verified'
                            ? Icons.verified_outlined
                            : Icons.auto_stories_outlined,
                        size: 15,
                        color: scheme.secondary,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        _attributionLabel(l10n, resolved.attributionStatus),
                        style: theme.textTheme.labelMedium,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Decorative editorial quote mark
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  '“',
                  style: TextStyle(
                    fontSize: 44,
                    height: 0.85,
                    fontWeight: FontWeight.w700,
                    color: scheme.secondary.withValues(alpha: 0.55),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Primary quote text
              Directionality(
                textDirection: resolved.primaryLanguage == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: SelectableText(
                  resolved.primaryText,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    height: resolved.primaryLanguage == 'ar' ? 1.85 : 1.5,
                  ),
                ),
              ),

              // Secondary original text (only when Original + Translation mode
              // is selected AND originalLanguage differs from selectedLanguage)
              if (resolved.hasSecondaryOriginal) ...[
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withValues(
                      alpha: 0.55,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: scheme.outline.withValues(alpha: 0.7),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.originalTextLabel,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: scheme.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Directionality(
                        textDirection: resolved.secondaryLanguage == 'ar'
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        child: SelectableText(
                          resolved.secondaryText!,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.textTheme.bodyMedium?.color,
                            height: resolved.secondaryLanguage == 'ar'
                                ? 1.75
                                : 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 24),
              Divider(height: 1, color: scheme.outline.withValues(alpha: 0.75)),
              const SizedBox(height: 16),

              // Author & Source footer
              Text(
                resolved.authorName,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (resolved.sourceName != null &&
                  resolved.sourceName!.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  '${l10n.sourceLabel}: ${resolved.sourceName}',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
