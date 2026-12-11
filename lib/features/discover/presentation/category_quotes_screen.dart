import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/discover/presentation/discover_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/widgets/quote_list_card.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';

/// Displays all eligible quotations within a selected category.
class CategoryQuotesScreen extends ConsumerWidget {
  const CategoryQuotesScreen({super.key, required this.category});

  final Category category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final quotesAsync = ref.watch(categoryQuotesProvider(category.id));
    final title = settings.isArabic ? category.nameAr : category.nameEn;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: quotesAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator.adaptive()),
              error: (_, _) => Center(child: Text(l10n.errorLoadingQuotes)),
              data: (items) {
                if (items.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l10n.emptyQuotesTitle,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final details = items[index];
                    final resolved = QuoteTextResolver.resolve(
                      details: details,
                      languageCode: settings.languageCode,
                      displayMode: settings.displayMode,
                    );
                    if (resolved == null) return const SizedBox.shrink();

                    return QuoteListCard(
                      details: details,
                      resolved: resolved,
                      onToggleFavorite: () async {
                        final added = await ref
                            .read(libraryActionsProvider)
                            .toggleFavorite(details.quote.id);
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                added
                                    ? l10n.favoriteAdded
                                    : l10n.favoriteRemoved,
                              ),
                              behavior: SnackBarBehavior.floating,
                              duration: const Duration(seconds: 2),
                            ),
                          );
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
                      onShare: () async {
                        await ref
                            .read(quoteShareServiceProvider)
                            .shareText(
                              resolved.formatForSharing(),
                              subject: resolved.authorName,
                            );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
