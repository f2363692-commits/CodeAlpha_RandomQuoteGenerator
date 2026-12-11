import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/widgets/quote_list_card.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';
import 'package:quotely/features/user_quotes/presentation/user_quote_editor_sheet.dart';
import 'package:quotely/features/user_quotes/presentation/user_quotes_providers.dart';

/// Displays user-created personal quotations with Add, Edit, and Delete flows.
class UserQuotesView extends ConsumerWidget {
  const UserQuotesView({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    QuoteWithDetails details,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteQuoteConfirmTitle),
        content: Text(l10n.deleteQuoteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(libraryActionsProvider).deleteUserQuote(details.quote.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.quoteDeleted),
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
    final userQuotesAsync = ref.watch(userQuotesProvider);

    return userQuotesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator.adaptive()),
      error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
      data: (items) {
        if (items.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.edit_note_rounded,
                    size: 46,
                    color: scheme.secondary,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.myQuotesEmptyTitle,
                    style: theme.textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.myQuotesEmptySubtitle,
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    key: const Key('empty_add_quote_button'),
                    onPressed: () => showUserQuoteEditorSheet(context: context),
                    icon: const Icon(Icons.add_rounded),
                    label: Text(l10n.addQuoteAction),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 88),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final details = items[index];
            // Personal quotes may be authored in only one language; show them
            // in their original language inside "My Quotes" so the user can
            // always manage/edit/delete their own notes regardless of UI locale.
            final resolved =
                QuoteTextResolver.resolve(
                  details: details,
                  languageCode: settings.languageCode,
                  displayMode: settings.displayMode,
                ) ??
                QuoteTextResolver.resolve(
                  details: details,
                  languageCode: details.quote.originalLanguage,
                  displayMode: settings.displayMode,
                );
            if (resolved == null) return const SizedBox.shrink();

            return QuoteListCard(
              details: details,
              resolved: resolved,
              onToggleFavorite: () {
                ref
                    .read(libraryActionsProvider)
                    .toggleFavorite(details.quote.id);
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
              onEdit: () =>
                  showUserQuoteEditorSheet(context: context, existing: details),
              onDelete: () => _confirmDelete(context, ref, details),
            );
          },
        );
      },
    );
  }
}
