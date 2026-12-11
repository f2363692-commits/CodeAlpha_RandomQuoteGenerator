import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/features/home/presentation/home_controller.dart';
import 'package:quotely/features/home/presentation/widgets/daily_quote_card.dart';
import 'package:quotely/features/home/presentation/widgets/display_mode_sheet.dart';
import 'package:quotely/features/home/presentation/widgets/featured_quote_card.dart';
import 'package:quotely/features/notifications/presentation/notification_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/settings/presentation/settings_providers.dart';
import 'package:quotely/features/sharing/data/quote_share_service.dart';
import 'package:quotely/features/sharing/presentation/quote_image_generator_screen.dart';

/// Phase 2 Editorial Home Screen for Quotely.
///
/// Delivers:
/// - Stable Daily Quote
/// - Random Quote on launch + New Quote (preventing immediate repeat)
/// - Bilingual AR/EN switching with RTL/LTR adaptation
/// - Light/Dark theme toggle
/// - Display mode selector (Selected Language / Translation / Original + Translation)
/// - Copy & Native Share actions
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final lang = ref.read(appSettingsProvider).languageCode;
      ref
          .read(notificationSettingsProvider.notifier)
          .syncIfNeeded(languageCode: lang);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(homeControllerProvider.notifier).refreshDailyQuoteIfNeeded();
      final lang = ref.read(appSettingsProvider).languageCode;
      ref
          .read(notificationSettingsProvider.notifier)
          .syncIfNeeded(languageCode: lang);
    }
  }

  Future<void> _handleCopy(
    BuildContext context,
    ResolvedQuoteDisplay resolved,
  ) async {
    final l10n = AppLocalizations.of(context);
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
  }

  Future<void> _handleShare(ResolvedQuoteDisplay resolved) async {
    await ref
        .read(quoteShareServiceProvider)
        .shareText(resolved.formatForSharing(), subject: resolved.authorName);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final homeAsync = ref.watch(homeControllerProvider);

    final isDark = theme.brightness == Brightness.dark;
    final formattedDate = DateFormat.yMMMd(
      settings.languageCode,
    ).format(DateTime.now());

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  sliver: SliverToBoxAdapter(
                    child: _EditorialHeader(
                      isArabic: settings.isArabic,
                      isDark: isDark,
                      onToggleLanguage: () {
                        ref.read(appSettingsProvider.notifier).toggleLanguage();
                      },
                      onToggleTheme: () {
                        ref
                            .read(appSettingsProvider.notifier)
                            .toggleLightDark(theme.brightness);
                      },
                      onOpenDisplayMode: () {
                        showDisplayModeSheet(
                          context: context,
                          currentMode: settings.displayMode,
                          onSelected: (mode) {
                            ref
                                .read(appSettingsProvider.notifier)
                                .setDisplayMode(mode);
                          },
                        );
                      },
                      onOpenSettings: () => context.push('/settings'),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                  sliver: SliverToBoxAdapter(
                    child: homeAsync.when(
                      loading: () => const _EditorialLoadingState(),
                      error: (error, _) => _EditorialErrorState(
                        onRetry: () {
                          ref
                              .read(homeControllerProvider.notifier)
                              .loadInitial();
                        },
                      ),
                      data: (homeState) {
                        if (homeState.isEmpty) {
                          return const _EditorialEmptyState();
                        }

                        final dailyResolved = homeState.dailyQuote == null
                            ? null
                            : QuoteTextResolver.resolve(
                                details: homeState.dailyQuote!,
                                languageCode: settings.languageCode,
                                displayMode: settings.displayMode,
                              );

                        final featuredResolved = homeState.currentQuote == null
                            ? null
                            : QuoteTextResolver.resolve(
                                details: homeState.currentQuote!,
                                languageCode: settings.languageCode,
                                displayMode: settings.displayMode,
                              );

                        if (dailyResolved == null && featuredResolved == null) {
                          return const _EditorialEmptyState();
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Offline library status strip
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.offline_pin_outlined,
                                      size: 16,
                                      color: scheme.secondary,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      l10n.offlineReady,
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(color: scheme.secondary),
                                    ),
                                  ],
                                ),
                                Text('•', style: theme.textTheme.labelMedium),
                                Text(
                                  l10n.quotesCountLabel(
                                    homeState.eligibleCount,
                                  ),
                                  style: theme.textTheme.labelMedium,
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Daily Quote Card
                            if (dailyResolved != null) ...[
                              DailyQuoteCard(
                                resolved: dailyResolved,
                                formattedDate: formattedDate,
                                onCopy: () =>
                                    _handleCopy(context, dailyResolved),
                                onShare: () => _handleShare(dailyResolved),
                              ),
                              const SizedBox(height: 22),
                            ],

                            // Section label for main random quote
                            Text(
                              l10n.featuredQuoteLabel,
                              style: theme.textTheme.labelMedium?.copyWith(
                                letterSpacing: settings.isArabic ? 0.0 : 0.8,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),

                            // Featured Random Quote Card
                            if (featuredResolved != null) ...[
                              FeaturedQuoteCard(resolved: featuredResolved),
                              const SizedBox(height: 20),

                              // Primary Action: New Quote (full-width ergonomic button)
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton.icon(
                                  key: const Key('new_quote_button'),
                                  style: FilledButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                      horizontal: 20,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  onPressed: homeState.isTransitioning
                                      ? null
                                      : () {
                                          ref
                                              .read(
                                                homeControllerProvider.notifier,
                                              )
                                              .loadNewQuote();
                                        },
                                  icon: const Icon(
                                    Icons.auto_awesome_rounded,
                                    size: 20,
                                  ),
                                  label: Text(l10n.newQuote),
                                ),
                              ),
                              const SizedBox(height: 10),

                              // Secondary Action Row: Favorite, Copy, Image, Share
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      key: const Key('favorite_quote_button'),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                      ),
                                      onPressed: () async {
                                        final added = await ref
                                            .read(libraryActionsProvider)
                                            .toggleFavorite(
                                              homeState.currentQuote!.quote.id,
                                            );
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
                                              behavior:
                                                  SnackBarBehavior.floating,
                                              duration: const Duration(
                                                seconds: 2,
                                              ),
                                            ),
                                          );
                                      },
                                      child: Tooltip(
                                        message:
                                            homeState.currentQuote!.isFavorite
                                            ? l10n.favoriteRemove
                                            : l10n.favoriteAdd,
                                        child: Icon(
                                          homeState.currentQuote!.isFavorite
                                              ? Icons.favorite_rounded
                                              : Icons.favorite_border_rounded,
                                          size: 20,
                                          color:
                                              homeState.currentQuote!.isFavorite
                                              ? scheme.error
                                              : null,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton(
                                      key: const Key('copy_quote_button'),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                      ),
                                      onPressed: () => _handleCopy(
                                        context,
                                        featuredResolved,
                                      ),
                                      child: Tooltip(
                                        message: l10n.copyQuote,
                                        child: const Icon(
                                          Icons.copy_rounded,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton(
                                      key: const Key(
                                        'create_quote_image_button',
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute<void>(
                                            builder: (_) =>
                                                QuoteImageGeneratorScreen(
                                                  resolved: featuredResolved,
                                                ),
                                          ),
                                        );
                                      },
                                      child: Tooltip(
                                        message: l10n.createImageTooltip,
                                        child: const Icon(
                                          Icons.image_outlined,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton(
                                      key: const Key('share_quote_button'),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                      ),
                                      onPressed: () =>
                                          _handleShare(featuredResolved),
                                      child: Tooltip(
                                        message: l10n.shareQuote,
                                        child: const Icon(
                                          Icons.share_outlined,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        );
                      },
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

class _EditorialHeader extends StatelessWidget {
  const _EditorialHeader({
    required this.isArabic,
    required this.isDark,
    required this.onToggleLanguage,
    required this.onToggleTheme,
    required this.onOpenDisplayMode,
    required this.onOpenSettings,
  });

  final bool isArabic;
  final bool isDark;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenDisplayMode;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.appTagline,
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
              ),
            ],
          ),
        ),
        // Language Toggle Pill
        TextButton(
          key: const Key('language_toggle_button'),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            backgroundColor: scheme.surfaceContainerHighest.withValues(
              alpha: 0.8,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: onToggleLanguage,
          child: Text(
            isArabic ? l10n.switchToEnglish : l10n.switchToArabic,
            style: theme.textTheme.labelLarge?.copyWith(
              color: scheme.primary,
              fontSize: 13,
            ),
          ),
        ),
        const SizedBox(width: 6),
        // Display Mode Button
        IconButton(
          key: const Key('display_mode_button'),
          tooltip: l10n.displayModeLabel,
          onPressed: onOpenDisplayMode,
          icon: const Icon(Icons.tune_rounded),
        ),
        // Theme Toggle Button
        IconButton(
          key: const Key('theme_toggle_button'),
          visualDensity: VisualDensity.compact,
          tooltip: isDark ? l10n.themeLight : l10n.themeDark,
          onPressed: onToggleTheme,
          icon: Icon(
            isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          ),
        ),
        // Settings Button
        IconButton(
          key: const Key('open_settings_button'),
          visualDensity: VisualDensity.compact,
          tooltip: l10n.settingsTitle,
          onPressed: onOpenSettings,
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    );
  }
}

class _EditorialLoadingState extends StatelessWidget {
  const _EditorialLoadingState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 80),
      child: Center(child: CircularProgressIndicator.adaptive()),
    );
  }
}

class _EditorialEmptyState extends StatelessWidget {
  const _EditorialEmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.only(top: 24),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Icon(
              Icons.menu_book_outlined,
              size: 40,
              color: theme.colorScheme.secondary,
            ),
            const SizedBox(height: 14),
            Text(
              l10n.emptyQuotesTitle,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              l10n.emptyQuotesSubtitle,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _EditorialErrorState extends StatelessWidget {
  const _EditorialErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.only(top: 24),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 40,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 14),
            Text(
              l10n.errorLoadingQuotes,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}
