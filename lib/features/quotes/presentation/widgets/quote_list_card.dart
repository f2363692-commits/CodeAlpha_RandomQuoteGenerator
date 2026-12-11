import 'package:flutter/material.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/sharing/presentation/quote_image_generator_screen.dart';

/// Reusable editorial quotation card used across Discover, Category browsing,
/// Search, Favorites, History, and Personal Quotes.
class QuoteListCard extends StatelessWidget {
  const QuoteListCard({
    super.key,
    required this.details,
    required this.resolved,
    required this.onToggleFavorite,
    required this.onCopy,
    required this.onShare,
    this.subtitleMeta,
    this.onEdit,
    this.onDelete,
  });

  final QuoteWithDetails details;
  final ResolvedQuoteDisplay resolved;
  final VoidCallback onToggleFavorite;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  final String? subtitleMeta;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  bool get _isUserQuote => details.quote.origin == 'user';

  String _attributionBadge(AppLocalizations l10n) {
    if (_isUserQuote) {
      return details.quote.attributionStatus == 'unverified'
          ? l10n.attributionUnverified
          : l10n.attributionPersonal;
    }
    return switch (details.quote.attributionStatus) {
      'verified' => l10n.attributionVerified,
      'traditional' => l10n.attributionTraditional,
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
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top badges: category + editorial/personal attribution
            Wrap(
              spacing: 8,
              runSpacing: 6,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _isUserQuote
                        ? scheme.secondary.withValues(alpha: 0.14)
                        : scheme.surfaceContainerHighest.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _isUserQuote
                            ? Icons.edit_note_rounded
                            : (details.quote.attributionStatus == 'verified'
                                  ? Icons.verified_outlined
                                  : Icons.auto_stories_outlined),
                        size: 14,
                        color: _isUserQuote ? scheme.secondary : scheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _attributionBadge(l10n),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: _isUserQuote ? scheme.secondary : null,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Primary quote text
            Directionality(
              textDirection: resolved.primaryLanguage == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: Text(
                resolved.primaryText,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  height: resolved.primaryLanguage == 'ar' ? 1.8 : 1.5,
                ),
              ),
            ),

            // Secondary original text when Original + Translation applies
            if (resolved.hasSecondaryOriginal) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Directionality(
                  textDirection: resolved.secondaryLanguage == 'ar'
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  child: Text(
                    resolved.secondaryText!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: resolved.secondaryLanguage == 'ar' ? 1.7 : 1.45,
                    ),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 14),
            Divider(height: 1, color: scheme.outline.withValues(alpha: 0.6)),
            const SizedBox(height: 8),

            // Author, source & action icons
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        resolved.authorName,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: scheme.primary,
                        ),
                      ),
                      if (resolved.sourceName != null &&
                          resolved.sourceName!.isNotEmpty)
                        Text(
                          resolved.sourceName!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (subtitleMeta != null && subtitleMeta!.isNotEmpty)
                        Text(
                          subtitleMeta!,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontSize: 11,
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: details.isFavorite
                      ? l10n.favoriteRemove
                      : l10n.favoriteAdd,
                  visualDensity: VisualDensity.compact,
                  onPressed: onToggleFavorite,
                  icon: Icon(
                    details.isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 20,
                    color: details.isFavorite
                        ? scheme.error
                        : scheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                IconButton(
                  tooltip: l10n.copyQuote,
                  visualDensity: VisualDensity.compact,
                  onPressed: onCopy,
                  icon: Icon(
                    Icons.copy_rounded,
                    size: 19,
                    color: scheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                IconButton(
                  tooltip: l10n.createImageTooltip,
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            QuoteImageGeneratorScreen(resolved: resolved),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.image_outlined,
                    size: 19,
                    color: scheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                IconButton(
                  tooltip: l10n.shareQuote,
                  visualDensity: VisualDensity.compact,
                  onPressed: onShare,
                  icon: Icon(
                    Icons.share_outlined,
                    size: 19,
                    color: scheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                if (onEdit != null)
                  IconButton(
                    tooltip: l10n.edit,
                    visualDensity: VisualDensity.compact,
                    onPressed: onEdit,
                    icon: Icon(
                      Icons.edit_outlined,
                      size: 19,
                      color: scheme.primary,
                    ),
                  ),
                if (onDelete != null)
                  IconButton(
                    tooltip: l10n.delete,
                    visualDensity: VisualDensity.compact,
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 19,
                      color: scheme.error,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
