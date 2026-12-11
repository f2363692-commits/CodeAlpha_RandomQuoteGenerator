import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/notifications/presentation/notification_providers.dart';
import 'package:quotely/features/settings/domain/app_settings.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Complete Settings screen covering Language, Theme, Display Mode,
/// Daily Local Notifications, About, and Privacy information (SRS FR-12).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  String _formatTime(BuildContext context, int hour, int minute) {
    final tod = TimeOfDay(hour: hour, minute: minute);
    return tod.format(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final notif = ref.watch(notificationSettingsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                // 1. Language
                _SectionHeader(title: l10n.languageLabel),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                          value: 'en',
                          label: Text(l10n.switchToEnglish),
                        ),
                        ButtonSegment(
                          value: 'ar',
                          label: Text(l10n.switchToArabic),
                        ),
                      ],
                      selected: {settings.languageCode},
                      onSelectionChanged: (sel) {
                        ref
                            .read(appSettingsProvider.notifier)
                            .setLanguage(sel.first);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // 2. Theme
                _SectionHeader(title: l10n.themeSectionTitle),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: SegmentedButton<ThemeMode>(
                      segments: [
                        ButtonSegment(
                          value: ThemeMode.light,
                          icon: const Icon(Icons.light_mode_outlined, size: 18),
                          label: Text(l10n.themeLight),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          icon: const Icon(Icons.dark_mode_outlined, size: 18),
                          label: Text(l10n.themeDark),
                        ),
                        ButtonSegment(
                          value: ThemeMode.system,
                          icon: const Icon(
                            Icons.brightness_auto_outlined,
                            size: 18,
                          ),
                          label: Text(l10n.themeSystem),
                        ),
                      ],
                      selected: {settings.themeMode},
                      onSelectionChanged: (sel) {
                        ref
                            .read(appSettingsProvider.notifier)
                            .setThemeMode(sel.first);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // 3. Quotation Display Mode
                _SectionHeader(title: l10n.displayModeLabel),
                Card(
                  child: RadioGroup<QuoteDisplayMode>(
                    groupValue: settings.displayMode,
                    onChanged: (mode) {
                      if (mode != null) {
                        ref
                            .read(appSettingsProvider.notifier)
                            .setDisplayMode(mode);
                      }
                    },
                    child: Column(
                      children: [
                        RadioListTile<QuoteDisplayMode>(
                          title: Text(l10n.displayModeSelectedLanguage),
                          value: QuoteDisplayMode.selectedLanguageOnly,
                        ),
                        RadioListTile<QuoteDisplayMode>(
                          title: Text(l10n.displayModeTranslationOnly),
                          value: QuoteDisplayMode.translationOnly,
                        ),
                        RadioListTile<QuoteDisplayMode>(
                          title: Text(l10n.displayModeOriginalAndTranslation),
                          value: QuoteDisplayMode.originalAndTranslation,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // 4. Daily Local Notifications
                _SectionHeader(title: l10n.notificationsSectionTitle),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        key: const Key('daily_notification_switch'),
                        title: Text(l10n.dailyNotificationToggleTitle),
                        subtitle: Text(l10n.dailyNotificationToggleSubtitle),
                        value: notif.enabled,
                        onChanged: (value) async {
                          final ok = await ref
                              .read(notificationSettingsProvider.notifier)
                              .setEnabled(
                                value,
                                languageCode: settings.languageCode,
                              );
                          if (!context.mounted) return;
                          if (value && !ok) {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.notificationPermissionDenied,
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                          }
                        },
                      ),
                      Divider(
                        height: 1,
                        color: scheme.outline.withValues(alpha: 0.6),
                      ),
                      ListTile(
                        key: const Key('daily_notification_time_tile'),
                        leading: const Icon(Icons.schedule_rounded),
                        title: Text(l10n.dailyNotificationTimeLabel),
                        trailing: Text(
                          _formatTime(context, notif.hour, notif.minute),
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: scheme.primary,
                          ),
                        ),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay(
                              hour: notif.hour,
                              minute: notif.minute,
                            ),
                          );
                          if (picked != null) {
                            await ref
                                .read(notificationSettingsProvider.notifier)
                                .setTime(
                                  hour: picked.hour,
                                  minute: picked.minute,
                                  languageCode: settings.languageCode,
                                );
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // 5. About & Privacy
                _SectionHeader(title: l10n.aboutSectionTitle),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${l10n.appTitle} v1.0.0',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.aboutAppDescription,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          l10n.privacyTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.privacyDescription,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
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

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4, right: 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
    );
  }
}
