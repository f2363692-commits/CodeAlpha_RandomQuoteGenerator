# Quotely — Design Direction (Phase 5 + Phase 10 Evaluation)

**Reference:** `docs/skills/UI_DESIGN_STYLES_LIBRARY.md` + `ui-ux-pro-max` (`Swiss Modernism 2.0` / Editorial Reading) + `design-taste-frontend`.

## Evaluation of All 10 UI Design Styles for Quotely

| Style | Suitability | Decision for Quotely |
|---|---|---|
| **Minimalism** | **Highest** — Best readability for Arabic Harakat, English serif/sans, and Hindi Devanagari; zero GPU overhead; highest WCAG AA/AAA contrast in Light & Dark. | **PRIMARY STYLE** (Core reading, Home, Quote Cards, Quran/Tafsir, Favorites, Search, Settings) |
| **Bento Grid** | **High** — Clean asymmetric modular discovery cards that scale effortlessly from 2-col phone to 3–4 col tablet and mirror naturally in RTL. | **SECONDARY STYLE** (Discover Hub, Category Grid, Islamic Library Hub) |
| **Glassmorphism / Liquid Glass** | **Scoped** — Translucent depth works well on floating Lock Screen Overlays and modal sheets, but hurts performance in scrolling lists. | **SCOPED ACCENT** (Lock Screen Overlay & modal surface treatment only, with high-contrast scrim) |
| **Skeuomorphism** | Warm bookish feel, too heavy for global chrome. | **Image Studio Template Only** (Parchment/Editorial poster) |
| **Maximalism** | High visual energy, fatiguing for daily reading. | **Image Studio Template Only** (Artistic shareable poster) |
| **Brutalism** | High contrast, too harsh for spiritual/literary wisdom. | **Image Studio Template Only** (Bold poster option) |
| **Neumorphism** | Poor boundary contrast (accessibility risk). | **Rejected** |
| **Claymorphism** | Playful/childlike tone conflicts with Quranic & philosophical wisdom. | **Rejected** |
| **Spatial UI** | Heavy 3D/GPU motion cost unsuitable for battery-conscious mobile reading. | **Rejected** |

## Approved Visual Identity
- **Warm Editorial Minimalism + Modular Bento Discovery:** Deep Teal (`#1F3A3D`) & Antique Gold (`#B38642`) on Warm Parchment (`#F9F6F0`) in Light Mode; Warm Gold (`#D6AD60`) & Muted Sage (`#6B9E9B`) on Deep Obsidian (`#111315`) with tonal elevated cards (`#1A1D21` / `#1E2228`) in Dark Mode.
- **Zero visual clutter:** Generous breathing room, crisp `1px` low-opacity hairline borders, concentric radii, and calm `180–240ms` reduced-motion-safe transitions.
