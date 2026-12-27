import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/widgets/quotely_shared_widgets.dart';
import 'package:quotely/features/history/presentation/history_view.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/user_quotes/presentation/user_quote_editor_sheet.dart';
import 'package:quotely/features/user_quotes/presentation/user_quotes_view.dart';

enum _LibraryTab { myQuotes, history }

/// Cohesive Library hub combining Personal User Quotes and Reading History.
class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  _LibraryTab _activeTab = _LibraryTab.myQuotes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isArabic = ref.watch(appSettingsProvider).isArabic;

    return Scaffold(
      floatingActionButton: _activeTab == _LibraryTab.myQuotes
          ? FloatingActionButton.extended(
              key: const Key('fab_add_user_quote'),
              onPressed: () => showUserQuoteEditorSheet(context: context),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addQuoteAction),
            )
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      QuotelyScreenHeader(
                        eyebrow: isArabic
                            ? 'مكتبتك الشخصية'
                            : 'PERSONAL LIBRARY',
                        title: l10n.libraryTitle,
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<_LibraryTab>(
                          segments: [
                            ButtonSegment(
                              value: _LibraryTab.myQuotes,
                              icon: const Icon(Icons.edit_note_rounded),
                              label: Text(l10n.tabMyQuotes),
                            ),
                            ButtonSegment(
                              value: _LibraryTab.history,
                              icon: const Icon(Icons.history_rounded),
                              label: Text(l10n.tabHistory),
                            ),
                          ],
                          selected: {_activeTab},
                          onSelectionChanged: (selection) {
                            setState(() => _activeTab = selection.first);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: QuotelyAnimatedSwap(
                    child: _activeTab == _LibraryTab.myQuotes
                        ? const UserQuotesView(key: ValueKey('my_quotes'))
                        : const HistoryView(key: ValueKey('history')),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
