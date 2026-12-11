import 'package:flutter/material.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/settings/domain/app_settings.dart';

/// Modal bottom sheet allowing the user to select their quotation display mode.
Future<void> showDisplayModeSheet({
  required BuildContext context,
  required QuoteDisplayMode currentMode,
  required ValueChanged<QuoteDisplayMode> onSelected,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      final l10n = AppLocalizations.of(sheetContext);
      final theme = Theme.of(sheetContext);
      final scheme = theme.colorScheme;

      Widget buildOption({
        required QuoteDisplayMode mode,
        required String title,
        required IconData icon,
      }) {
        final selected = currentMode == mode;
        return ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          selected: selected,
          selectedTileColor: scheme.primary.withValues(alpha: 0.08),
          leading: Icon(
            icon,
            color: selected
                ? scheme.primary
                : theme.textTheme.bodyMedium?.color,
          ),
          title: Text(
            title,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? scheme.primary : null,
            ),
          ),
          trailing: selected
              ? Icon(Icons.check_circle_rounded, color: scheme.primary)
              : null,
          onTap: () {
            onSelected(mode);
            Navigator.of(sheetContext).pop();
          },
        );
      }

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.displayModeLabel, style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              buildOption(
                mode: QuoteDisplayMode.selectedLanguageOnly,
                title: l10n.displayModeSelectedLanguage,
                icon: Icons.translate_rounded,
              ),
              const SizedBox(height: 6),
              buildOption(
                mode: QuoteDisplayMode.translationOnly,
                title: l10n.displayModeTranslationOnly,
                icon: Icons.g_translate_rounded,
              ),
              const SizedBox(height: 6),
              buildOption(
                mode: QuoteDisplayMode.originalAndTranslation,
                title: l10n.displayModeOriginalAndTranslation,
                icon: Icons.compare_arrows_rounded,
              ),
            ],
          ),
        ),
      );
    },
  );
}
