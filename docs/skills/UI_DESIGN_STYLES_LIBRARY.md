# UI Design Styles Library & Engineering Reference

**Phase:** 10 — UI Design Styles Library & Integration  
**Scope:** Reusable design reference for Flutter, React/Web, and multi-script (Arabic RTL, English LTR, Hindi LTR) applications.  
**Linked Installed Skills:** `ui-ux-pro-max`, `design-taste-frontend`, `better-ui`, `better-colors`, `better-accessibility`, `figma-generate-library`, `stitch-generate-design`, plus local style skills (`skeuomorphism`, `neumorphism`, `glassmorphism`, `claymorphism`, `minimalism`, `maximalism`, `brutalism`, `swiftui-liquid-glass`, `bento-ui`, `spatial-computing-ui`).

---

## Selection Governance Rule

When designing or improving any application:
1. Evaluate all 10 styles against the product's domain, reading density, platform performance budget, and accessibility requirements.
2. Select **one primary style** that establishes the visual identity.
3. Permit **at most 1–2 restrained secondary styles** only where they demonstrably improve hierarchy or usability (e.g., *Minimalism* primary + *Bento Grid* on Discover + subtle *Glassmorphism* on floating modals).
4. **Never** mix all 10 styles indiscriminately. Every surface must preserve WCAG AA contrast (`>= 4.5:1` body text, `>= 3:1` large text/UI controls) and `prefers-reduced-motion` / `MediaQuery.disableAnimationsOf(context)`.

---

## Quick Comparison Matrix (All 10 Styles)

| # | Style | Primary Visual Signature | GPU / Perf Cost | Accessibility Risk | Light / Dark Readiness | Arabic RTL Fit | Local Style Skill |
|---|---|---|---|---|---|---|---|
| 1 | **Skeuomorphism** | Tactile real-world textures, stitched leather/paper, directional highlights | Medium–High (textures/shadows) | Medium (busy textures hurt legibility) | Good (warm parchment / dark walnut) | High (classic book/manuscript feel) | `skeuomorphism` |
| 2 | **Neumorphism** | Soft extruded monochrome surfaces with dual opposite shadows | Low–Medium | **High** (low border contrast) | Fragile in pure dark; needs elevated tint | Medium (directional light flips with RTL) | `neumorphism` |
| 3 | **Glassmorphism** | Translucent frosted blur (`BackdropFilter`), hairline luminous borders | **High** (real-time Gaussian blur) | Medium–High (text over busy backgrounds) | Strong (high-contrast dark glass excels) | High (symmetric framing) | `glassmorphism` |
| 4 | **Claymorphism** | Inflated 3D pastel pills, soft inner + outer drop shadows, chunky radii | Low–Medium | Medium (pastel text contrast) | Better in Light; needs saturated accents in Dark | High (friendly cards/chips) | `claymorphism` |
| 5 | **Minimalism** | Generous whitespace, typographic hierarchy, restrained palette, crisp borders | **Very Low** | **Very Low** (best readability) | Excellent in both Light & Dark | **Excellent** (ideal for Arabic calligraphy/editorial) | `minimalism` |
| 6 | **Maximalism** | Rich layering, bold display type, dense expressive color & pattern | Medium–High | High (cognitive load & contrast) | Strong with dark jewel-tone grounds | Medium (requires strict line-height for diacritics) | `maximalism` |
| 7 | **Brutalism** | Raw 2–3px solid borders, zero blur, hard offset shadows, high-contrast mono/display | **Very Low** | Low–Medium (high contrast, harsh motion) | Strong (cream/black or pure black/neon) | High (bold editorial impact) | `brutalism` |
| 8 | **Liquid Glass** | Dynamic refractive specular rim highlights, optical depth, fluid pill morphing (iOS 26 / Vision-inspired) | **Very High** (shaders + multi-pass blur) | Medium–High (requires adaptive scrim) | Excellent (specular edges pop in Dark) | High (floating nav bars/overlays) | `swiftui-liquid-glass` |
| 9 | **Bento Grid** | Modular asymmetric rounded cards in an aligned grid with clear information density | **Very Low** | **Low** (scannable, structured) | Excellent in both Light & Dark | **Excellent** (mirrors cleanly via `Directionality`) | `bento-ui` |
| 10 | **Spatial UI** | Depth planes (`z`-elevation), gaze/hover parallax, ambient translucent panels, 3D hierarchy | High (3D transforms + blur) | Medium (motion sensitivity) | Best on Dark/ambient backdrops | High (depth is direction-agnostic) | `spatial-computing-ui` |

---

## Detailed Specifications for the 10 UI Design Styles

### 1. Skeuomorphism
- **Visual Principles:** Mimics physical materials (woven paper, embossed gold foil, book spines, physical switches) with realistic light direction, bevels, and subtle noise textures.
- **Strengths:** Immediate emotional warmth, strong affordance, memorable editorial/bookish character.
- **Weaknesses:** Heavy asset weight, dates quickly if overdone, harder to scale across dynamic responsive breakpoints.
- **Accessibility & Performance:** Keep background grain opacity `< 4%` so body text stays `>= 7:1` contrast; prefer procedural gradients/thin borders over large raster textures.
- **Light & Dark Mode:** Light uses warm parchment (`#FAF6EE`) + subtle paper shadow; Dark uses deep espresso/slate (`#171513`) + muted brass highlights.
- **Arabic RTL Compatibility:** High—mirrors book/manuscript heritage naturally; ensure directional light angles stay consistent across RTL/LTR.
- **Flutter Technique:** `DecoratedBox` with multi-stop `LinearGradient`, stacked `BoxShadow` (top inner highlight + bottom drop shadow), optional tiled subtle `DecorationImage`.
- **React Technique:** CSS layered `box-shadow` (`inset 0 1px 0 rgba(255,255,255,.6), 0 8px 20px rgba(0,0,0,.14)`) + subtle SVG `<feTurbulence>` noise overlay.
- **Recommended Use Cases:** Quote-of-the-Day collectible cards, Image Studio templates, reading/journal covers.

### 2. Neumorphism (Soft UI)
- **Visual Principles:** Elements appear extruded from or pressed into the same-colored background using two opposing soft shadows (light top-left, dark bottom-right).
- **Strengths:** Calm, tactile, futuristic hardware feel for toggles, dials, and audio/timer controls.
- **Weaknesses:** Poor boundary definition for users with low vision; breaks down in complex data-dense screens.
- **Accessibility & Performance:** **Mandatory mitigation:** Always pair soft shadows with a subtle `1px` outline (`>= 3:1` for interactive controls) and clear focus rings.
- **Light & Dark Mode:** Light needs off-white (`#EAECEF`, never pure `#FFFFFF`); Dark needs mid-dark slate (`#1E222A`, never pure `#000000`) so dark shadows remain visible.
- **Arabic RTL Compatibility:** Moderate—in RTL, consider keeping consistent global top-left light source rather than flipping shadow angles mid-screen.
- **Flutter Technique:** `BoxDecoration(color: base, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: light, offset: Offset(-4,-4), blurRadius: 10), BoxShadow(color: dark, offset: Offset(4,4), blurRadius: 10)])`.
- **React Technique:** `box-shadow: -6px -6px 14px var(--neu-light), 6px 6px 14px var(--neu-dark); border: 1px solid var(--neu-border);`.
- **Recommended Use Cases:** Sparingly for settings toggles, meditation/timer controls, or soft audio players.

### 3. Glassmorphism
- **Visual Principles:** Semi-transparent frosted surfaces (`10–25%` tint), background Gaussian blur (`12–24px`), crisp `1px` translucent white/gold border, floating over rich gradients or photography.
- **Strengths:** Establishes clear foreground/background depth for overlays, bottom sheets, and lock-screen cards.
- **Weaknesses:** Expensive GPU overdraw if stacked in scrolling lists; low legibility over high-frequency backgrounds.
- **Accessibility & Performance:** Never place `BackdropFilter` inside every `ListView` item; cap blur radius (`sigmaX/Y: 14–18`) and back with an adaptive opacity scrim (`>= 0.72` in light mode, `>= 0.65` in dark mode) plus `disableAnimations` / reduced-transparency fallback.
- **Light & Dark Mode:** Light uses `rgba(255,255,255,0.72)` + subtle dark border; Dark uses `rgba(24,28,38,0.68)` + `rgba(255,255,255,0.14)` hairline rim.
- **Arabic RTL Compatibility:** High—symmetric glass cards frame Arabic/English/Hindi typography equally well.
- **Flutter Technique:** `ClipRRect(borderRadius: ..., child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16), child: Container(decoration: BoxDecoration(color: surface.withValues(alpha: 0.72), border: Border.all(color: Colors.white.withValues(alpha: 0.22))))))`.
- **React Technique:** `backdrop-filter: blur(16px) saturate(160%); background: rgba(255,255,255,0.72); border: 1px solid rgba(255,255,255,0.28);`.
- **Recommended Use Cases:** Lock Screen Quote Overlay, modal bottom sheets, floating mini-bars, Image Studio glass template.

### 4. Claymorphism
- **Visual Principles:** Soft, inflated 3D "clay" shapes with large corner radii (`24–36px`), double inner shadows (bright top-left, tinted bottom-right), and soft floating drop shadows.
- **Strengths:** Playful, approachable, friendly onboarding and empty-state illustrations.
- **Weaknesses:** Can feel juvenile for serious literary, religious, or scholarly content if used globally.
- **Accessibility & Performance:** Avoid pastel-on-pastel text; enforce dark ink (`#1A1D24`) on pastel clay surfaces. Very fast to render (pure CSS/Flutter shadows).
- **Light & Dark Mode:** Thrives in Light mode; in Dark mode, shift to deep muted clay tones with subtle inner specular edge.
- **Arabic RTL Compatibility:** High for category badges and onboarding cards.
- **Flutter Technique:** Layered `Container` with large `BorderRadius.circular(28)`, tinted `BoxShadow`, and `LinearGradient` top-to-bottom highlight simulation.
- **React Technique:** `border-radius: 28px; box-shadow: 0 16px 32px rgba(0,0,0,.12), inset 0 -6px 12px rgba(0,0,0,.08), inset 0 6px 12px rgba(255,255,255,.55);`.
- **Recommended Use Cases:** Gamified onboarding, playful streak badges, educational flashcards.

### 5. Minimalism
- **Visual Principles:** Content-first editorial clarity, deliberate negative space, 1–2 disciplined font families, semantic color restraint (1 primary + 1 accent), `1px` subtle dividers.
- **Strengths:** Fastest rendering, highest reading comfort, timeless longevity, effortless multi-script scaling.
- **Weaknesses:** Can feel sterile or generic if typography, spacing rhythm, and micro-details lack craft.
- **Accessibility & Performance:** Gold standard—lowest GPU cost, maximum text legibility, cleanest screen-reader semantics.
- **Light & Dark Mode:** Light uses warm off-white paper (`#FAF9F6`) + rich charcoal ink (`#171A1F`); Dark uses deep ink-slate (`#101216`) + soft ivory text (`#F2EFE9`).
- **Arabic RTL Compatibility:** **Best-in-class**—gives generous `height: 1.7–1.9` line spacing for Arabic Harakat/diacritics and Devanagari matras.
- **Flutter Technique:** Tokenized `ThemeExtension<QuotelyColors>`, `QuotelySpacing` 4pt/8pt scale, `Card` with `elevation: 0` and `BorderSide(color: colors.border)`.
- **React Technique:** CSS custom properties (`--bg`, `--surface`, `--ink`, `--border`), fluid `clamp()` typography, Tailwind spacing discipline.
- **Recommended Use Cases:** Reading-heavy apps (**Primary style for Quotely**—Home, Quran Reader, Tafsir, Quote Details, Settings).

### 6. Maximalism
- **Visual Principles:** Expressive visual richness—layered typography, saturated jewel tones, ornamental motifs, bold framing, high visual energy.
- **Strengths:** Standout brand identity for posters, shareable quote cards, and cultural/artistic campaigns.
- **Weaknesses:** High cognitive load for daily utility screens; fatiguing during long-form reading.
- **Accessibility & Performance:** Always isolate text inside high-contrast solid or scrim panels; keep decorative patterns `ExcludeSemantics` / `aria-hidden="true"`.
- **Light & Dark Mode:** Excels in Dark jewel palettes (emerald, indigo, antique gold).
- **Arabic RTL Compatibility:** Strong for artistic Islamic/calligraphic shareable posters when diacritics have sufficient vertical padding.
- **Flutter Technique:** `Stack` with `CustomPainter` geometric/ornamental motifs + high-contrast foreground typography card (`RepaintBoundary` for image export).
- **React Technique:** CSS Grid overlapping layers, `mix-blend-mode`, bold variable display fonts.
- **Recommended Use Cases:** Optional **Image Studio** artistic share templates and curated seasonal featured banners (never full-app chrome).

### 7. Brutalism (and Neo-Brutalism)
- **Visual Principles:** Honest, unpolished structure—thick `2–3px` solid ink borders, zero blur, hard `4px 4px 0` offset shadows, bold geometric or monospace type, stark contrast.
- **Strengths:** Unmistakable visual punch, ultra-fast rendering, high-contrast scannability.
- **Weaknesses:** Can feel harsh or aggressive for serene/spiritual reading experiences.
- **Accessibility & Performance:** Near-zero GPU cost; very high contrast (`>= 10:1` easily achieved). Keep click/tap press offsets gentle (`2px`) for reduced motion.
- **Light & Dark Mode:** Light uses cream (`#FFFDF5`) + `#000000` borders; Dark uses `#0E0E0E` + `#F5F5F5` borders + single electric accent.
- **Arabic RTL Compatibility:** High—mirror horizontal shadow offset (`Offset(-4, 4)` in RTL vs `Offset(4, 4)` in LTR) if desired.
- **Flutter Technique:** `BoxDecoration(color: surface, border: Border.all(color: ink, width: 2.5), boxShadow: [BoxShadow(color: ink, offset: Offset(4, 4), blurRadius: 0)])`.
- **React Technique:** `border: 2.5px solid #111; box-shadow: 4px 4px 0 #111; border-radius: 6px;`.
- **Recommended Use Cases:** Bold editorial poster template in Image Studio, developer dashboards, architectural/editorial landing pages.

### 8. Liquid Glass
- **Visual Principles:** Next-generation optical glass (iOS 26 / spatial-inspired): refractive translucent capsules, dynamic specular edge gradients, subtle inner glow, fluid morphing transitions between controls.
- **Strengths:** Ultra-premium modern native feel for floating navigation capsules, media controls, and lock-screen overlays.
- **Weaknesses:** Highest GPU cost; requires custom fragment shaders or multi-layer blur/gradient compositing on Android/Flutter.
- **Accessibility & Performance:** Provide an automatic high-contrast opaque fallback when `MediaQuery.highContrastOf(context)` or low-end GPU mode is active.
- **Light & Dark Mode:** Specular top-edge rim (`rgba(255,255,255,0.55)`) + subtle tinted bottom rim shine best over rich Dark or warm gradient backdrops.
- **Arabic RTL Compatibility:** High—pill capsules and floating sheets mirror cleanly.
- **Flutter Technique:** `ClipRRect` + `BackdropFilter(sigmaX: 20, sigmaY: 20)` + `CustomPainter` / `ShaderMask` specular rim gradient (or Impeller `FragmentProgram` shader for refraction).
- **React Technique:** Multi-layered `backdrop-filter: blur(22px) saturate(180%)` + `::before` radial specular highlight + `inset 0 1px 1px rgba(255,255,255,0.45)`.
- **Recommended Use Cases:** Floating Lock Screen Quote card polish, floating action pills, premium bottom navigation capsule (with performance guard).

### 9. Bento Grid
- **Visual Principles:** Asymmetric modular grid of rounded tiles (`12–20px` radius) with consistent gutters (`12–16px`), each tile owning one crisp metric, category, or quick action.
- **Strengths:** Maximizes scannability and discovery without visual clutter; scales effortlessly from mobile (2-col) to tablet/desktop (3–4 col).
- **Weaknesses:** Can feel boxy if every tile has identical height/weight; avoid cramming long paragraphs into narrow Bento cells.
- **Accessibility & Performance:** Very low GPU cost; logical reading order (`FocusTraversalGroup` / semantic DOM order).
- **Light & Dark Mode:** Crisp tonal surface separation (`surfaceContainerLow` vs `surfaceContainerHigh`) works identically in Light and Dark.
- **Arabic RTL Compatibility:** **Excellent**—Flutter `GridView` / `Row` and CSS Grid (`dir="rtl"`) mirror column order automatically.
- **Flutter Technique:** `LayoutBuilder` responsive column count (`2` on phone, `3–4` on tablet) with `CustomScrollView` + `SliverGrid` or `Wrap`/asymmetric `Row` Bento pairs.
- **React Technique:** CSS Grid `grid-template-columns: repeat(auto-fit, minmax(160px, 1fr))` with `grid-column: span 2` hero tiles.
- **Recommended Use Cases:** **Secondary style for Quotely** — Discover Hub, Islamic Library Home, Category Hub, Stats/Library overview.

### 10. Spatial UI
- **Visual Principles:** Layered Z-axis depth planes, subtle perspective/parallax response to hover/tilt, ambient lighting halos, floating translucent chrome separated from content canvas.
- **Strengths:** Immersive focus for hero showcases, interactive storytelling, and tablet/desktop/visionOS experiences.
- **Weaknesses:** Heavy motion/GPU budget; distracting if overused on mobile list screens.
- **Accessibility & Performance:** Strictly gate parallax/3D tilt behind `!MediaQuery.disableAnimationsOf(context)` / `@media (prefers-reduced-motion: no-preference)`.
- **Light & Dark Mode:** Most effective on Dark/ambient canvases where elevation halos are clearly legible.
- **Arabic RTL Compatibility:** High—Z-axis depth is direction-independent; keep X-axis hover tilt symmetric.
- **Flutter Technique:** `Transform(transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateX(...)..rotateY(...))` combined with `AnimatedContainer` elevation transitions.
- **React Technique:** CSS `perspective: 1000px; transform-style: preserve-3d; transform: translateZ(24px);` paired with `scroll-world` / Framer Motion.
- **Recommended Use Cases:** Interactive hero showcases, web presentations (`scroll-world`), desktop/tablet preview canvases.

---

## Integration with Installed Skills Ecosystem

| Ecosystem Skill | How It Uses `UI_DESIGN_STYLES_LIBRARY.md` |
|---|---|
| `ui-ux-pro-max` | Queries local BM25 `styles.csv` (`scripts/search.py --domain style`) and cross-checks against the 10 mandatory styles + Flutter/React stack rules. |
| `design-taste-frontend` | Enforces anti-slop discipline, spacing restraint, and prevents indiscriminate mixing of incompatible styles. |
| `better-ui` / `better-colors` / `better-accessibility` | Validates WCAG contrast, hairline borders, and light/dark token parity for whichever style is chosen. |
| `figma-generate-library` + `figma-use` | Maps chosen style tokens (surface, elevation, blur, radius, border) into Figma Variables & Component Libraries (requires Figma MCP connection). |
| `stitch-generate-design` + `design-md` | Encodes the selected primary + secondary style into `DESIGN.md` before generating Stitch screens. |
| `flutter-responsive-audit` | Ensures Bento Grid, Minimalism, and Glassmorphism overlays adapt safely across phone, tablet, foldable, and RTL viewports. |

---

## Quotely Recommendation (Evaluation of All 10 Styles)

- **Primary Style:** **Minimalism (Warm Editorial)** — best reading comfort for Arabic/English/Hindi quotes, Quran Uthmani script, and Tafsir; zero GPU overhead; highest WCAG contrast.
- **Secondary Style 1:** **Bento Grid** — ideal for **Discover**, **Categories**, and **Islamic Library Home** to present modular entry points cleanly across phone & tablet.
- **Secondary Style 2 (Scoped):** **Glassmorphism / subtle Liquid Glass** — restricted to the **Lock Screen Quote Overlay** and floating sheets (with opaque fallback for low-end devices / high-contrast mode).
- **Optional Template-Only Styles:** **Skeuomorphism**, **Maximalism**, and **Brutalism** — offered exclusively as selectable **Quote Image Studio** poster templates, never mixed into main app navigation.
- **Not Recommended for Core Quotely UI:** **Neumorphism** (contrast risk), **Claymorphism** (conflicts with literary/Quranic tone), **Spatial UI** (excessive mobile GPU/motion cost).
