# Quotely — Production Design System Specification

**Code Implementation:** `lib/core/theme/quotely_tokens.dart`, `lib/core/theme/app_theme.dart`, `lib/core/widgets/quotely_shared_widgets.dart`.

## 1. Color System (`QuotelyColors` ThemeExtension)
| Token | Light Mode (Warm Parchment) | Dark Mode (Deep Obsidian) | Usage |
|---|---|---|---|
| `primary` | `#1F3A3D` (Deep Editorial Teal) | `#D6AD60` (Warm Antique Gold) | Primary actions, active accents, titles |
| `secondary` | `#B38642` (Antique Gold) | `#6B9E9B` (Muted Editorial Sage) | Secondary badges, links, chips |
| `background` | `#F9F6F0` | `#111315` | Scaffold canvas |
| `surface` | `#FFFFFF` | `#1A1D21` | Navigation bars, inputs, sheets |
| `surfaceElevated` | `#F3EEE4` | `#232830` | Tonal pills, chips, nested callouts |
| `card` | `#FFFFFF` | `#1E2228` | Primary quote & Bento cards |
| `textPrimary` | `#1B1917` | `#F4F1EA` | Quote body, headings (`>= 12:1` contrast) |
| `textSecondary` | `#5C564E` | `#A8A297` | Author metadata, captions (`>= 5.5:1` contrast) |
| `border` | `#E4DDD0` | `#2E343C` | `1px` structural hairlines |
| `success` / `warning` / `error` | `#2E7D32` / `#C77700` / `#C62828` | `#66BB6A` / `#FFB74D` / `#EF5350` | Verification badges, snackbars, errors |

## 2. Typography & Multi-Script Line-Height Rules
- **Arabic (RTL):** `quoteHeight = 1.85`, `bodyHeight = 1.70`, `letterSpacing = 0.0` (protects Harakat diacritics).
- **English (LTR) & Hindi (LTR):** `quoteHeight = 1.55` (Hindi `1.70` for Devanagari matras), `bodyHeight = 1.45` (Hindi `1.60`).
- **Scale:** `headlineLarge` (`28/26`), `headlineMedium` (`24/22`), `titleLarge` (`18`), `titleMedium` (`16`), `bodyLarge` (`16`), `bodyMedium` (`14`), `labelLarge` (`14`), `labelMedium` (`12`).

## 3. Spacing, Concentric Radii & Motion (`QuotelySpacing` & `QuotelyMotion`)
- **Spacing Scale:** `xs=4`, `sm=8`, `md=12`, `lg=16`, `xl=24`, `xxl=32`.
- **Concentric Radii:** `cardRadius=22`, `innerRadius=14` (outer `22` − padding `8` = `14`), `chipRadius=12`, `pillRadius=999`.
- **Breakpoints:** Phone `< 600dp` (2-col Bento, `NavigationBar`), Tablet `>= 760dp` (3-col Bento, `NavigationRail`, `maxWidth: 720–920`).
- **Reduced-Motion Helper (`QuotelyMotion`):** Returns `Duration.zero` when `MediaQuery.disableAnimationsOf(context)` is `true`; otherwise `fast=160ms`, `normal=240ms`, `curve=Curves.easeOutCubic`.

## 4. Shared Components (`quotely_shared_widgets.dart`)
`QuotelyPrimaryButton`, `QuotelySectionHeader`, `QuotelySearchField`, `QuotelyActionIconButton` (minimum `48x48dp` touch target + animated press/favorite feedback), `QuotelyLoadingState`, `QuotelyEmptyState`, `QuotelyErrorState`, `QuotelyAnimatedSwap` (reduced-motion-safe `AnimatedSwitcher`).
