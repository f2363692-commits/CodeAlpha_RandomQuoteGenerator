# Quotely — Quote Image Generator Report

- **Date:** 2026-12-12
- **Files:**
  - `lib/features/sharing/domain/quote_image_template.dart`
  - `lib/features/sharing/data/quote_image_exporter.dart`
  - `lib/features/sharing/presentation/quote_image_generator_screen.dart`

---

## 1. Architecture & Capabilities

- **100% Offline Local Rendering:** Uses Flutter's `RepaintBoundary` (`toImage(pixelRatio: 3.0)`) encoded to PNG bytes locally with zero API or backend dependencies.
- **5 Curated Editorial Templates:**
  1. `Warm Parchment` (Light)
  2. `Obsidian Gold` (Dark)
  3. `Forest Editorial` (Dark)
  4. `Midnight Slate` (Dark)
  5. `Sandstone Rose` (Light)
- **Long Text & Mixed-Language Safety:**
  - `computeAdaptiveQuoteFontSize()` scales down typography smoothly based on character length and secondary text presence.
  - Wrapped in `Flexible` + `FittedBox(fit: BoxFit.scaleDown)` with explicit `Directionality` (`RTL` for Arabic, `LTR` for English) so long Arabic, English, and bilingual quotes never clip or overflow card borders.
- **Typography & Licensing:** Uses `fontFamilyFallback: ['Noto Naskh Arabic', 'Georgia', 'serif', 'sans-serif']` relying on Android's built-in Noto Naskh Arabic / Noto Serif system fonts without bundling proprietary Windows fonts.
- **Local Save & Native Share:** Saves PNG files to `<appDocumentsDir>/quotely_exports/` (no legacy external storage permissions required on Android 13–17) and shares via `SharePlus.instance.share(ShareParams(files: [XFile(...)]))`.

---

## 2. Verification Status

- **Verified Automatically:** `test/unit/phase4_notifications_and_image_test.dart` (template & adaptive font sizing) and `test/widget/phase4_screens_test.dart` (long mixed Arabic+English quote rendering with zero overflow, template switching, Save & Share capture flow).
- **Pending Real Android Device Check:** Visual inspection of exported PNG rendering and native Android Share Sheet image preview on a physical Android device remains pending until signed Release APK installation on the connected phone.
