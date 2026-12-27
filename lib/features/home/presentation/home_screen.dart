import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:quotely/core/localization/l10n/app_localizations.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';
import 'package:quotely/features/home/presentation/home_controller.dart';
import 'package:quotely/features/home/presentation/widgets/daily_quote_card.dart';
import 'package:quotely/features/home/presentation/widgets/display_mode_sheet.dart';
import 'package:quotely/features/home/presentation/widgets/featured_quote_card.dart';
import 'package:quotely/features/islamic_library/presentation/widgets/dynamic_discovery_card.dart';
import 'package:quotely/features/notifications/presentation/notification_providers.dart';
import 'package:quotely/features/quotes/domain/quote_text_resolver.dart';
import 'package:quotely/features/quotes/presentation/library_actions.dart';
import 'package:quotely/features/quotes/presentation/widgets/quote_provenance_sheet.dart';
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
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                  sliver: SliverToBoxAdapter(
                    child: _EditorialHeader(
                      isArabic: settings.isArabic,
                      isDark: isDark,
                      offlineCountLabel: homeAsync.valueOrNull == null
                          ? null
                          : l10n.quotesCountLabel(
                              homeAsync.valueOrNull!.eligibleCount,
                            ),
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
                      onOpenIslamicLibrary: () =>
                          context.push('/islamic-library'),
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
                            // 1. HERO: Featured Quote Canvas (Immediate Visual Focus)
                            if (featuredResolved != null) ...[
                              FeaturedQuoteCard(resolved: featuredResolved),
                              const SizedBox(height: 14),

                              // Single Cohesive Action Dock: Primary CTA + Essential Actions + More Sheet
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton.icon(
                                      key: const Key('new_quote_button'),
                                      style: FilledButton.styleFrom(
                                        minimumSize: const Size(0, 50),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18,
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                      ),
                                      onPressed: homeState.isTransitioning
                                          ? null
                                          : () {
                                              ref
                                                  .read(
                                                    homeControllerProvider
                                                        .notifier,
                                                  )
                                                  .loadNewQuote();
                                            },
                                      icon: const Icon(
                                        Icons.auto_awesome_rounded,
                                        size: 19,
                                      ),
                                      label: Text(l10n.newQuote),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    height: 50,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: context.qColors.surfaceElevated,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: context.qColors.border,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          key: const Key(
                                            'favorite_quote_button',
                                          ),
                                          visualDensity: VisualDensity.compact,
                                          tooltip:
                                              homeState.currentQuote!.isFavorite
                                              ? l10n.favoriteRemove
                                              : l10n.favoriteAdd,
                                          onPressed: () async {
                                            final added = await ref
                                                .read(libraryActionsProvider)
                                                .toggleFavorite(
                                                  homeState
                                                      .currentQuote!
                                                      .quote
                                                      .id,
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
                                          icon: Icon(
                                            homeState.currentQuote!.isFavorite
                                                ? Icons.favorite_rounded
                                                : Icons.favorite_border_rounded,
                                            size: 20,
                                            color:
                                                homeState
                                                    .currentQuote!
                                                    .isFavorite
                                                ? scheme.error
                                                : context.qColors.textPrimary,
                                          ),
                                        ),
                                        IconButton(
                                          key: const Key('copy_quote_button'),
                                          visualDensity: VisualDensity.compact,
                                          tooltip: l10n.copyQuote,
                                          onPressed: () => _handleCopy(
                                            context,
                                            featuredResolved,
                                          ),
                                          icon: Icon(
                                            Icons.copy_rounded,
                                            size: 19,
                                            color: context.qColors.textPrimary,
                                          ),
                                        ),
                                        IconButton(
                                          key: const Key('share_quote_button'),
                                          visualDensity: VisualDensity.compact,
                                          tooltip: l10n.shareQuote,
                                          onPressed: () =>
                                              _handleShare(featuredResolved),
                                          icon: Icon(
                                            Icons.share_outlined,
                                            size: 19,
                                            color: context.qColors.textPrimary,
                                          ),
                                        ),
                                        IconButton(
                                          key: const Key(
                                            'more_quote_actions_btn',
                                          ),
                                          visualDensity: VisualDensity.compact,
                                          tooltip: settings.isArabic
                                              ? 'خيارات إضافية'
                                              : 'More Actions',
                                          onPressed: () {
                                            showModalBottomSheet<void>(
                                              context: context,
                                              builder: (sheetCtx) => SafeArea(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                        16,
                                                        4,
                                                        16,
                                                        20,
                                                      ),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      ListTile(
                                                        key: const Key(
                                                          'create_quote_image_button',
                                                        ),
                                                        leading: const Icon(
                                                          Icons.image_outlined,
                                                        ),
                                                        title: Text(
                                                          l10n.createImageTooltip,
                                                        ),
                                                        onTap: () {
                                                          Navigator.of(
                                                            sheetCtx,
                                                          ).pop();
                                                          Navigator.of(
                                                            context,
                                                          ).push(
                                                            MaterialPageRoute<
                                                              void
                                                            >(
                                                              builder: (_) =>
                                                                  QuoteImageGeneratorScreen(
                                                                    resolved:
                                                                        featuredResolved,
                                                                  ),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                      ListTile(
                                                        key: const Key(
                                                          'provenance_quote_button',
                                                        ),
                                                        leading: const Icon(
                                                          Icons
                                                              .verified_user_outlined,
                                                        ),
                                                        title: Text(
                                                          settings.isArabic
                                                              ? 'توثيق المصدر'
                                                              : 'Source & Provenance',
                                                        ),
                                                        onTap: () {
                                                          Navigator.of(
                                                            sheetCtx,
                                                          ).pop();
                                                          showQuoteProvenanceSheet(
                                                            context,
                                                            details: homeState
                                                                .currentQuote!,
                                                            resolved:
                                                                featuredResolved,
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                          icon: Icon(
                                            Icons.more_horiz_rounded,
                                            size: 20,
                                            color: context.qColors.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                            ],

                            // 2. Quote of the Day Editorial Banner
                            if (dailyResolved != null) ...[
                              DailyQuoteCard(
                                resolved: dailyResolved,
                                formattedDate: formattedDate,
                                onCopy: () =>
                                    _handleCopy(context, dailyResolved),
                                onShare: () => _handleShare(dailyResolved),
                              ),
                              const SizedBox(height: 24),
                            ],

                            // 3. Unified Cross-Section Discovery (All 7 Verified Sections)
                            const DynamicDiscoveryCard(
                              showSectionSelector: true,
                              showReflectionModes: true,
                            ),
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
    required this.onOpenIslamicLibrary,
    this.offlineCountLabel,
  });

  final bool isArabic;
  final bool isDark;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenDisplayMode;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenIslamicLibrary;
  final String? offlineCountLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final colors = context.qColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.appTitle,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                          color: scheme.primary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: colors.secondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.appTagline,
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.5),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton(
              key: const Key('home_islamic_library_button'),
              tooltip: l10n.islamicLibraryTitle,
              style: IconButton.styleFrom(
                backgroundColor: colors.surfaceElevated,
                side: BorderSide(color: colors.border),
              ),
              onPressed: onOpenIslamicLibrary,
              icon: Icon(
                Icons.menu_book_rounded,
                size: 20,
                color: scheme.primary,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              key: const Key('open_settings_button'),
              tooltip: l10n.settingsTitle,
              style: IconButton.styleFrom(
                backgroundColor: colors.surfaceElevated,
                side: BorderSide(color: colors.border),
              ),
              onPressed: onOpenSettings,
              icon: Icon(
                Icons.settings_outlined,
                size: 20,
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: colors.surfaceElevated,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.border),
          ),
          child: Row(
            children: [
              TextButton.icon(
                key: const Key('language_toggle_button'),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  minimumSize: const Size(0, 34),
                ),
                onPressed: onToggleLanguage,
                icon: Icon(
                  Icons.translate_rounded,
                  size: 15,
                  color: scheme.primary,
                ),
                label: Text(
                  isArabic ? l10n.switchToEnglish : l10n.switchToArabic,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (offlineCountLabel != null) ...[
                Container(
                  width: 1,
                  height: 16,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  color: colors.border,
                ),
                Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.offline_pin_outlined,
                        size: 14,
                        color: colors.secondary,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          offlineCountLabel!,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.textSecondary,
                            fontSize: 11.5,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ] else
                const Spacer(),
              IconButton(
                key: const Key('display_mode_button'),
                visualDensity: VisualDensity.compact,
                tooltip: l10n.displayModeLabel,
                onPressed: onOpenDisplayMode,
                icon: Icon(
                  Icons.tune_rounded,
                  size: 18,
                  color: colors.textSecondary,
                ),
              ),
              IconButton(
                key: const Key('theme_toggle_button'),
                visualDensity: VisualDensity.compact,
                tooltip: isDark ? l10n.themeLight : l10n.themeDark,
                onPressed: onToggleTheme,
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  size: 18,
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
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
