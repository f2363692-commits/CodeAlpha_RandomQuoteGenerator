import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotely/core/theme/app_theme.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/features/notifications/presentation/lock_screen_quote_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('AppTheme light and dark provide QuotelyColors tokens', () {
    final lightTheme = AppTheme.light(languageCode: 'ar');
    final darkTheme = AppTheme.dark(languageCode: 'en');

    final lightTokens = lightTheme.extension<QuotelyColors>();
    final darkTokens = darkTheme.extension<QuotelyColors>();

    expect(lightTokens, isNotNull);
    expect(darkTokens, isNotNull);
    expect(lightTokens!.background, isNot(darkTokens!.background));
    expect(lightTokens.primary, isNot(darkTokens.primary));
    expect(lightTokens.surfaceElevated, isNot(darkTokens.surfaceElevated));
    expect(lightTheme.chipTheme.shape, isNotNull);
    expect(darkTheme.navigationBarTheme.indicatorColor, isNotNull);
    expect(darkTheme.navigationRailTheme.indicatorColor, isNotNull);
    expect(QuotelySpacing.lg, 16);
    expect(QuotelySpacing.tabletBreakpoint, 840);
  });

  testWidgets('QuotelyMotion returns Duration.zero under disableAnimations', (
    tester,
  ) async {
    Duration? observed;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: Builder(
          builder: (context) {
            observed = QuotelyMotion.of(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(observed, Duration.zero);
  });

  test(
    'LockScreenQuoteNotifier defaults to disabled and persists settings',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final notifier = LockScreenQuoteNotifier(prefs: prefs, appLanguage: 'ar');
      expect(notifier.state.enabled, isFalse);
      expect(notifier.state.cooldownMinutes, 0);
      expect(notifier.state.language, 'app');
      expect(notifier.state.contentType, 'all');

      await notifier.setEnabled(true, skipOverlayPermissionCheck: true);
      await notifier.setLanguage('hi');
      await notifier.setCooldownMinutes(1);
      await notifier.setContentType('verified_only');
      await notifier.setDisplayDurationSeconds(15);

      final reloaded = LockScreenQuoteNotifier(prefs: prefs, appLanguage: 'ar');
      expect(reloaded.state.enabled, isTrue);
      expect(reloaded.state.language, 'hi');
      expect(reloaded.state.cooldownMinutes, 1);
      expect(reloaded.state.contentType, 'verified_only');
      expect(reloaded.state.displayDurationSeconds, 15);
    },
  );
}
