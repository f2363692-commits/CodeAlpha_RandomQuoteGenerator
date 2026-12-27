# Unified UI/UX Skills Orchestration Workflow

**Scope:** Connects all verified Agent Skills, MCP integrations, and the **Phase 10 UI Design Styles Library** (`UI_DESIGN_STYLES_LIBRARY.md`) into a single disciplined 10-agent engineering workflow.

---

## 1. Ten-Agent Orchestration Pipeline

| # | Agent Role | Primary Responsibility | Invoked Skills & References |
|---|---|---|---|
| 1 | **Project Discovery Agent** | Inspect framework (Flutter/React), routes, tokens, localization (RTL/LTR), and constraints | `archify` (Code Analysis), `site-md` |
| 2 | **UI/UX Audit Agent** | Identify UX friction, missing edge states, async lifecycles, and visual inconsistencies | `better-interface`, `interface-review`, `feature-completeness`, `interface-states`, `async-interactions` |
| 3 | **Design Intelligence Agent** | Query domain/stack heuristics and evaluate all 10 mandatory UI design styles | `ui-ux-pro-max` (`scripts/search.py --domain style --stack <stack>`), `UI_DESIGN_STYLES_LIBRARY.md` |
| 4 | **Visual Design Agent** | Select 1 primary style + optional restrained secondary style; prevent AI slop | `design-taste-frontend`, `better-ui`, `better-typography`, `better-colors`, `hallmark` (web) |
| 5 | **Design System Agent** | Define/audit semantic tokens (Light/Dark/RTL), spacing scales, and `DESIGN.md` | `design-md`, `design-system`, `UI_DESIGN_STYLES_LIBRARY.md` |
| 6 | **Figma Integration Agent** *(Deferred)* | Sync tokens and component libraries to/from Figma Variables & Code Connect | `figma-generate-library`, `figma-use`, `figma-design-to-code`, `figma-code-connect` *(Deferred to later phase — non-blocking)* |
| 7 | **Responsive Engineering Agent** | Audit phone/tablet/foldable breakpoints, safe areas, text scaling, and RTL mirroring | `flutter-responsive-audit` (Flutter), `better-layout` + `viewport-audit` (Web) |
| 8 | **Flutter / Frontend Implementation Agent** | Implement approved UI updates cleanly using target framework idioms | `ui-ux-pro-max` (`--stack flutter` / `react`), `stitch-generate-design`, `stitch-react-components`, `ui-styling` |
| 9 | **Accessibility Agent** | Enforce WCAG 2.2 contrast, touch targets (`>= 44–48dp`), reduced motion, semantics | `better-accessibility`, `reduced-motion`, `better-writing` |
| 10 | **Visual QA Agent** | Verify rendered UI across Light/Dark, AR RTL / EN LTR / HI LTR, and device screenshots | `viewport-audit`, `archify` (architecture/PR diagrams), `diagram-design` |

---

## 2. Verified Task-to-Skill Mapping

| Task | Required Skills | Notes |
|---|---|---|
| **UI/UX assessment & critique** | `ui-ux-pro-max` + `design-taste-frontend` + `better-interface` | Verified offline |
| **Visual design direction & style selection** | `ui-ux-pro-max` + `design-taste-frontend` + `UI_DESIGN_STYLES_LIBRARY.md` | Evaluates all 10 styles; picks 1 primary + restrained secondary |
| **Edge states & async UX completeness** | `interface-states` + `feature-completeness` + `async-interactions` | Covers loading, empty, error, offline, long-text states |
| **Architecture & system diagrams** | `archify` + `diagram-design` | Verified Node & Python CLIs |
| **Figma Design System & Library** | `figma-generate-library` + `figma-use` + `antigravity-plugins-partners/plugin/figma` | Requires user Figma plugin install + OAuth |
| **AI UI generation & `DESIGN.md`** | `design-md` + `stitch-generate-design` + `taste-design` | `design-md`/`taste-design` offline; generation needs Stitch MCP |
| **Flutter responsive & adaptive audit** | `flutter-responsive-audit` + `ui-ux-pro-max --stack flutter` | Verified read-only on Quotely |
| **Frontend polish & micro-interactions** | `better-ui` + `better-typography` + `better-colors` + `better-motion` + `reduced-motion` | Verified offline |
| **Web reference analysis & cloning** | `clone-website` + `hallmark` | Web/Next.js projects only (not Flutter) |
| **Scroll-driven web storytelling** | `scroll-world` | Web only; `ffmpeg` verified, video API key optional |
| **Presentation & pitch deck design** | `frontend-slides` + `slides` | Verified offline (`python-pptx 1.0.2` available) |

---

## 3. Phase 10 Design Style Selection Protocol

Before any UI redesign begins, the **Design Intelligence Agent** and **Visual Design Agent** MUST:
1. Read `docs/skills/UI_DESIGN_STYLES_LIBRARY.md`.
2. Score all 10 styles (`Skeuomorphism`, `Neumorphism`, `Glassmorphism`, `Claymorphism`, `Minimalism`, `Maximalism`, `Brutalism`, `Liquid Glass`, `Bento Grid`, `Spatial UI`) against the target app's domain, reading density, platform GPU budget, Light/Dark requirements, and Arabic RTL needs.
3. Propose **one primary style** and at most **1–2 scoped secondary styles** in `DESIGN.md` / the implementation plan.
4. Obtain explicit user approval before modifying any UI source code.
