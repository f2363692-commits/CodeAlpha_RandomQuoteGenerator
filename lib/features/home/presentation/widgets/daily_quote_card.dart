import 'package:flutter/material.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';

/// Signature Editorial Hero Card presenting the stable Daily Quote for the
/// user's local day with Deep Teal / Obsidian gradient, Antique Gold accents,
/// and translucent action controls.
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
    final isDark = theme.brightness == Brightness.dark;
    final colors = context.qColors;
    final l10n = AppLocalizations.of(context);

    final gradient = isDark
        ? const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF232A30), Color(0xFF161A1F)],
          )
        : const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF234448), Color(0xFF162C2F)],
          );

    const foreground = Color(0xFFF9F6F0);
    final mutedForeground = foreground.withValues(alpha: 0.78);
    final gold = isDark ? colors.primary : const Color(0xFFE0B86A);

    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: gold.withValues(alpha: isDark ? 0.35 : 0.25),
          width: 1,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: const Color(0xFF1F3A3D).withValues(alpha: 0.22),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Subtle oversized editorial quote watermark
            PositionedDirectional(
              end: 14,
              top: -12,
              child: IgnorePointer(
                child: ExcludeSemantics(
                  child: Text(
                    '“',
                    style: TextStyle(
                      fontSize: 120,
                      height: 1.0,
                      fontWeight: FontWeight.w800,
                      color: gold.withValues(alpha: 0.11),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: gold.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: gold.withValues(alpha: 0.38),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.wb_sunny_rounded, size: 14, color: gold),
                            const SizedBox(width: 6),
                            Text(
                              l10n.dailyQuoteBadge,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: gold,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          formattedDate,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: mutedForeground,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      _HeroGlassIconButton(
                        tooltip: l10n.copyQuote,
                        icon: Icons.copy_rounded,
                        onPressed: onCopy,
                      ),
                      const SizedBox(width: 6),
                      _HeroGlassIconButton(
                        tooltip: l10n.shareQuote,
                        icon: Icons.share_outlined,
                        onPressed: onShare,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Directionality(
                    textDirection: resolved.primaryLanguage == 'ar'
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    child: Text(
                      '“${resolved.primaryText}”',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: foreground,
                        fontWeight: FontWeight.w600,
                        fontSize: resolved.primaryLanguage == 'ar' ? 19.5 : 18,
                        height: resolved.primaryLanguage == 'ar' ? 1.85 : 1.55,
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
                          color: mutedForeground,
                          fontStyle: FontStyle.italic,
                          height: resolved.secondaryLanguage == 'ar'
                              ? 1.7
                              : 1.45,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Container(
                    height: 1,
                    color: foreground.withValues(alpha: 0.14),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '— ${resolved.authorName}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: gold,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text('•', style: TextStyle(color: mutedForeground)),
                      Text(
                        resolved.categoryName,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: mutedForeground,
                        ),
                      ),
                      if (resolved.sourceName != null &&
                          resolved.sourceName!.isNotEmpty) ...[
                        Text('•', style: TextStyle(color: mutedForeground)),
                        Text(
                          resolved.sourceName!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: mutedForeground,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroGlassIconButton extends StatelessWidget {
  const _HeroGlassIconButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: SizedBox(
            width: 38,
            height: 38,
            child: Icon(
              icon,
              size: 18,
              color: const Color(0xFFF9F6F0).withValues(alpha: 0.92),
            ),
          ),
        ),
      ),
    );
  }
}
