# Quotely — Project Integration Plan (Non-Destructive)

**Target Project:** `E:\CodeAlpha_RandomQuoteGenerator` (**Quotely** — Offline-First Flutter App: Arabic RTL, English LTR, Hindi LTR; 5,582 quotes + full 6,236-ayah Quran & Islamic Library; Android Release Signed APK).  
**Status:** Read-only assessment complete. **No application source code was modified.**

---

## 1. Skill Applicability Matrix for Quotely

### A. Directly Applicable & Ready Now (Zero External Auth Needed)
| Skill / Resource | Concrete Role in Quotely |
|---|---|
| `flutter-responsive-audit` | Full read-only audit of all 18 `Scaffold` screens, 18 hardcoded `>= 300px` dimension candidates, `LayoutBuilder` tablet/foldable support, and `TextScaler` accessibility scaling. |
| `ui-ux-pro-max` (`--stack flutter`) | Flutter 3.41+ layout, contrast, touch target, and typography guidelines via local Python BM25 search. |
| `UI_DESIGN_STYLES_LIBRARY.md` (Phase 10) | Guides style coherence: **Minimalism (Warm Editorial)** primary + **Bento Grid** (Discover/Categories/Islamic Hub) + scoped **Glassmorphism/Liquid Glass** (Lock Screen Overlay) + optional Image Studio poster templates (**Skeuomorphism / Maximalism / Brutalism**). |
| `design-taste-frontend` + `better-ui` + `better-typography` + `better-colors` | Refines visual hierarchy, multi-script Arabic/English/Hindi typography spacing, and Light/Dark token contrast in `QuotelyColors`. |
| `better-accessibility` + `reduced-motion` + `interface-states` + `feature-completeness` | Audits WCAG AA contrast, semantic labels, empty/offline/error states, and `MediaQuery.disableAnimationsOf(context)`. |
| `design-md` | Extracts and formalizes Quotely's `QuotelyColors` + `QuotelySpacing` into a versioned `DESIGN.md` source of truth. |
| `archify` + `diagram-design` | Generates clean, code-backed architecture diagrams for Quotely's Dual-DB (`quotely.db` + `islamic_library.db`), FTS5 pipeline, and Android Lock Screen Overlay flow. |
| `frontend-slides` / `slides` | Generates project showcase / CodeAlpha internship presentation decks directly from Quotely's metrics. |

### B. Deferred / Optional Integrations (Non-Blocking for Current Phase)
| Skill / Resource | Status | Value for Quotely |
|---|---|---|
| `figma-generate-library` + `figma-use` + `figma-spec` | **Deferred to Later Phase** (installed locally, MCP/OAuth pending) | Future export of `QuotelyColors` / `QuotelySpacing` and core cards into a structured Figma Design System library. |
| `stitch-generate-design` + `stitch-manage-design-system` | **Not Configured** (Stitch MCP optional) | Future rapid visual ideation for new screens; `design-md`, `site-md`, and `taste-design` already work offline. |

### C. Not Applicable / Redundant for Quotely (Flutter Mobile)
- `clone-website`, `hallmark`, `scroll-world`, `stitch-react-components`, `stitch-react-native`, `react-vite-dashboard`, `stitch-shadcn-ui`, `ui-styling` (Tailwind/shadcn), `viewport-audit` (CSS/web-focused): **Keep globally installed for future React/Next.js web projects**, do **not** invoke on Quotely's Flutter codebase.

---

## 2. Proposed Execution Plan (Awaiting Explicit Approval Before Any Code Edits)

1. **Step 1 — Formalize `DESIGN.md` (`design-md` + `UI_DESIGN_STYLES_LIBRARY.md`):** Document Quotely's existing `QuotelyColors`, `QuotelySpacing`, and lock in **Minimalism (Primary) + Bento Grid (Discover/Islamic Hub) + Scoped Glassmorphism (Lock Screen Overlay)**.
2. **Step 2 — Complete Full `AUDIT_RESPONSIVE.md` (`flutter-responsive-audit`):** Inspect the 18 hardcoded `>= 300px` candidates, `LayoutBuilder` tablet support, and `TextScaler` behavior across AR RTL, EN LTR, and HI LTR (still read-only).
3. **Step 3 — Edge-State & Accessibility Pass (`interface-states` + `better-accessibility` + `reduced-motion`):** Audit every interactive screen for WCAG contrast, touch targets, and reduced-motion compliance.
4. **Step 4 — Regression, Offline & Device QA Gates (Mandatory for Any Future UI Change):**
   - Preserve Quotely's 5-tab navigation shell (`app_router.dart`), Dual-DB architecture (`quotely.db` + `islamic_library.db`), 5,582 quotes + 6,236 verbatim Quran verses, offline-first guarantee, Package ID (`com.quotely.quotely`), and Release Signing config.
   - Verify native Android Lock Screen Quote Overlay (`LockScreenOverlayService.kt`) visual consistency with updated `QuotelyColors` tokens.
   - Verify Arabic RTL (Harakat diacritics), English LTR, and Hindi Devanagari LTR typography across Light & Dark modes and `1.3x–2.0x` system text scaling.
   - Pass `dart format --set-exit-if-changed .`, `flutter analyze --no-pub`, `flutter test --no-pub` (97/97 baseline), signed Release APK verification (`apksigner`), and real-device QA on Samsung Galaxy S24 Ultra (`R5CWC4KJJ2F`).
5. **Step 5 — Deferred Figma Library Sync (Later Phase):** Re-enable only when the user chooses to install the Figma plugin and connect Figma OAuth.
