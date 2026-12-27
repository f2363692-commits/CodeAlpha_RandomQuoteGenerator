import 'package:flutter/material.dart';
import 'package:quotely/core/theme/quotely_tokens.dart';

/// Signature editorial surface card with soft ambient shadow in Light mode,
/// luminous hairline border in Dark mode, and optional top gold/teal accent.
class QuotelyEditorialCard extends StatelessWidget {
  const QuotelyEditorialCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.accentColor,
    this.gradient,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? accentColor;
  final Gradient? gradient;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.qColors;
    final radius = BorderRadius.circular(QuotelySpacing.cardRadius);

    final decoration = BoxDecoration(
      color: gradient == null ? colors.card : null,
      gradient: gradient,
      borderRadius: radius,
      border: Border.all(
        color: gradient != null
            ? Colors.white.withValues(alpha: isDark ? 0.14 : 0.18)
            : colors.border,
        width: 1,
      ),
      boxShadow: isDark
          ? null
          : [
              BoxShadow(
                color: colors.primary.withValues(alpha: 0.065),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
    );

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (accentColor != null)
          Container(
            height: 3.5,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(QuotelySpacing.cardRadius),
              ),
            ),
          ),
        Padding(padding: padding, child: child),
      ],
    );

    return DecoratedBox(
      decoration: decoration,
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: onTap != null
            ? InkWell(borderRadius: radius, onTap: onTap, child: content)
            : content,
      ),
    );
  }
}

/// Editorial top masthead header with eyebrow label, bold title, and optional
/// subtitle & trailing badge.
class QuotelyScreenHeader extends StatelessWidget {
  const QuotelyScreenHeader({
    super.key,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.qColors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (eyebrow != null) ...[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: colors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      eyebrow!,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.secondary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
              ],
              Text(
                title,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                  height: 1.25,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: QuotelySpacing.md),
          trailing!,
        ],
      ],
    );
  }
}

/// Modular Bento Grid tile with tinted icon squircle, title, and count pill.
class QuotelyBentoTile extends StatelessWidget {
  const QuotelyBentoTile({
    super.key,
    required this.icon,
    required this.title,
    this.badgeText,
    this.subtitle,
    this.accentColor,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? badgeText;
  final String? subtitle;
  final Color? accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.qColors;
    final tint = accentColor ?? colors.primary;

    return QuotelyEditorialCard(
      padding: const EdgeInsets.all(14),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: tint.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: tint, size: 20),
              ),
              const Spacer(),
              if (badgeText != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceElevated,
                    borderRadius: BorderRadius.circular(
                      QuotelySpacing.pillRadius,
                    ),
                    border: Border.all(color: colors.border),
                  ),
                  child: Text(
                    badgeText!,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                ),
              ),
              if (subtitle != null && subtitle!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Shared primary pill button using Quotely design tokens.
class QuotelyPrimaryButton extends StatelessWidget {
  const QuotelyPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final style = FilledButton.styleFrom(
      minimumSize: const Size(48, 48),
      padding: const EdgeInsets.symmetric(
        horizontal: QuotelySpacing.xl,
        vertical: QuotelySpacing.md,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(QuotelySpacing.pillRadius),
      ),
    );
    if (icon != null) {
      return FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: style,
      );
    }
    return FilledButton(onPressed: onPressed, style: style, child: Text(label));
  }
}

/// Reduced-motion-safe content switcher for quote cards and tab views.
class QuotelyAnimatedSwap extends StatelessWidget {
  const QuotelyAnimatedSwap({super.key, required this.child, this.duration});

  final Widget child;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    final effectiveDuration = QuotelyMotion.of(
      context,
      duration ?? QuotelyMotion.normal,
    );
    return AnimatedSwitcher(
      duration: effectiveDuration,
      switchInCurve: QuotelyMotion.curve,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: child,
    );
  }
}

/// Accessible favorite toggle button with subtle reduced-motion-safe pulse.
class QuotelyFavoriteIconButton extends StatelessWidget {
  const QuotelyFavoriteIconButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
    this.tooltip,
  });

  final bool isFavorite;
  final VoidCallback onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final colors = context.qColors;
    final duration = QuotelyMotion.of(context, QuotelyMotion.fast);
    return IconButton(
      tooltip: tooltip,
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      onPressed: onPressed,
      icon: AnimatedScale(
        scale: isFavorite ? 1.12 : 1.0,
        duration: duration,
        curve: QuotelyMotion.curve,
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
          color: isFavorite ? colors.error : colors.textSecondary,
        ),
      ),
    );
  }
}

/// Consistent section header with optional trailing action.
class QuotelySectionHeader extends StatelessWidget {
  const QuotelySectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.qColors;
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            child: Text(
              actionLabel!,
              style: TextStyle(
                color: colors.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

/// Standardized search input field across Search, Favorites, Discover, and
/// Islamic Library screens.
class QuotelySearchField extends StatelessWidget {
  const QuotelySearchField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onChanged,
    this.onClear,
    this.fieldKey,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;
  final Key? fieldKey;

  @override
  Widget build(BuildContext context) {
    final colors = context.qColors;
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        return TextField(
          key: fieldKey,
          controller: controller,
          onChanged: onChanged,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: Icon(Icons.search_rounded, color: colors.textSecondary),
            suffixIcon: value.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () {
                      controller.clear();
                      onClear?.call();
                      onChanged('');
                    },
                  )
                : null,
          ),
        );
      },
    );
  }
}

/// Consistent loading indicator state.
class QuotelyLoadingState extends StatelessWidget {
  const QuotelyLoadingState({super.key, this.message});
  final String? message;

  @override
  Widget build(BuildContext context) {
    final colors = context.qColors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(QuotelySpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator.adaptive(
              valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
            ),
            if (message != null) ...[
              const SizedBox(height: QuotelySpacing.lg),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Consistent empty state card with tonal icon badge and optional action.
class QuotelyEmptyState extends StatelessWidget {
  const QuotelyEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.qColors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(QuotelySpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: colors.surfaceElevated,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: colors.border),
              ),
              child: Icon(icon, size: 32, color: colors.secondary),
            ),
            const SizedBox(height: QuotelySpacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: QuotelySpacing.sm),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: QuotelySpacing.xl),
              QuotelyPrimaryButton(label: actionLabel!, onPressed: onAction),
            ],
          ],
        ),
      ),
    );
  }
}

/// Consistent error state with tonal badge and retry action.
class QuotelyErrorState extends StatelessWidget {
  const QuotelyErrorState({
    super.key,
    required this.message,
    this.retryLabel,
    this.onRetry,
  });

  final String message;
  final String? retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.qColors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(QuotelySpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: colors.error.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: 32,
                color: colors.error,
              ),
            ),
            const SizedBox(height: QuotelySpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
            ),
            if (retryLabel != null && onRetry != null) ...[
              const SizedBox(height: QuotelySpacing.lg),
              QuotelyPrimaryButton(label: retryLabel!, onPressed: onRetry),
            ],
          ],
        ),
      ),
    );
  }
}
