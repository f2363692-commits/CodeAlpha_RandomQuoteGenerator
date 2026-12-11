import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/history/presentation/history_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/widgets/quote_list_card.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';

/// Displays chronological viewing history with clear-history confirmation.
class HistoryView extends ConsumerWidget {
  const HistoryView({super.key});

  Future<void> _confirmClearHistory(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.historyClearConfirmTitle),
        content: Text(l10n.historyClearConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.historyClear),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(libraryActionsProvider).clearHistory();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.historyCleared),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final historyAsync = ref.watch(quoteHistoryProvider);
    final dateFormat = DateFormat.yMMMd(settings.languageCode).add_jm();

    return historyAsync.when(
      loading: () => const Center(child: CircularProgressIndicator.adaptive()),
      error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
      data: (entries) {
        if (entries.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.history_rounded,
                    size: 44,
                    color: scheme.secondary,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.historyEmptyTitle,
                    style: theme.textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.historyEmptySubtitle,
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    key: const Key('clear_history_button'),
                    onPressed: () => _confirmClearHistory(context, ref),
                    icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                    label: Text(l10n.historyClear),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                itemCount: entries.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  final resolved = QuoteTextResolver.resolve(
                    details: entry.details,
                    languageCode: settings.languageCode,
                    displayMode: settings.displayMode,
                  );
                  if (resolved == null) return const SizedBox.shrink();

                  return QuoteListCard(
                    details: entry.details,
                    resolved: resolved,
                    subtitleMeta: dateFormat.format(
                      entry.displayedAt.toLocal(),
                    ),
                    onToggleFavorite: () {
                      ref
                          .read(libraryActionsProvider)
                          .toggleFavorite(entry.details.quote.id);
                    },
                    onCopy: () async {
                      await ref
                          .read(quoteShareServiceProvider)
                          .copyText(resolved.formatForSharing());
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
                    onShare: () {
                      ref
                          .read(quoteShareServiceProvider)
                          .shareText(
                            resolved.formatForSharing(),
                            subject: resolved.authorName,
                          );
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
