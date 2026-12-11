import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/routing/app_router.dart';
import 'package:quotely/core/theme/app_theme.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';

/// Root widget for Quotely, reactive to persisted locale and theme settings.
class QuotelyApp extends ConsumerWidget {
  const QuotelyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final settings = ref.watch(appSettingsProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light(languageCode: settings.languageCode),
      darkTheme: AppTheme.dark(languageCode: settings.languageCode),
      themeMode: settings.themeMode,
      routerConfig: router,
    );
  }
}
