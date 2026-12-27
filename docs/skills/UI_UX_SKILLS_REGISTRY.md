# UI/UX Skills Central Registry

**Agent Platform:** Google Antigravity (AGY)  
**Global Skills Root:** `C:\Users\ASUS\.gemini\config\skills\`  
**Last Verified:** 2026-12-12  

> **Status Vocabulary:** `INSTALLED` · `VERIFIED` · `PARTIALLY VERIFIED` · `FAILED` · `NOT COMPATIBLE` · `NOT AVAILABLE` · `NOT APPLICABLE`

---

## Master Registry Table

| Skill | Type | Repository | Installation Status | Verification Status | Agent Compatibility | Dependencies |
|---|---|---|---|---|---|---|
| **UI UX Pro Max** (`ui-ux-pro-max` + `ui-styling`, `slides`, `banner-design`, `brand`) | Agent Skill + Python BM25 CLI | `https://github.com/nextlevelbuilder/ui-ux-pro-max-skill` (`24355cf`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | Python 3.13 (`scripts/search.py`) |
| **Taste Skill** (`design-taste-frontend`) | Agent Skill | `https://github.com/Leonxlnx/taste-skill` (`952435f`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | None |
| **Archify** (`archify`, `archify-pr`) | Agent Skill + Node CLI | `https://github.com/tt-a1i/archify` (`26a5334`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | Node.js `v22.23.4` (`bin/archify.mjs`) |
| **Diagram Design** (`diagram-design`) | Agent Skill + Python Export Scripts | `https://github.com/cathrynlavery/diagram-design` (`65ed610`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | Python 3.13 (`scripts/export_svg.py`, etc.) |
| **Interface Skills — Visual Craft** (`better-interface`, `better-ui`, `better-typography`, `better-colors`, `better-accessibility`, `better-layout`, `better-motion`, `better-writing`, `interface-review`, `viewport-audit`, `build-design`, `explain-interface`, `state-machine`, `variant`) | Agent Skill Suite (14 skills) | `https://github.com/jakubkrehel/skills` (`db4bc36`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | None |
| **Interface Skills — Edge States** (`async-interactions`, `feature-completeness`, `interface-states`, `reduced-motion`) | Agent Skill Suite (4 skills) | `https://github.com/aviralj02/interface-skills` (`d8244d2`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | None |
| **Flutter Responsive Audit** (`flutter-responsive-audit`) | Agent Skill + Shell Pre-Scanner | `https://github.com/Medlzd/flutter-responsive-audit` (`6a6d500`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | POSIX `sh` (Git Bash) / Flutter project |
| **Official Figma Plugin for Claude Code** (`figma@claude-plugins-official`) | Claude Code Plugin | Anthropic Claude Plugins Official Marketplace | NOT COMPATIBLE | NOT APPLICABLE | Claude Code only (use Antigravity Marketplace plugin `antigravity-plugins-partners/plugin/figma` on AGY) | Claude Code CLI |
| **Antigravity Official Figma Plugin + MCP** (`antigravity-plugins-partners/plugin/figma`) | Antigravity Marketplace Plugin + MCP Server | Antigravity Partner Marketplace | NOT AVAILABLE (awaiting user 1-click install via card) | NOT AVAILABLE | Google Antigravity | User install + Figma OAuth sign-in |
| **Figma Official Skills** (`figma-generate-library`, `figma-use`, `figma-design-to-code`, `figma-code-connect`, `figma-generate-design`, `figma-generate-diagram`, `figma-spec`, `figma-create-new-file`, `figma-add-prototyping`, `figma-code-workflows`, `figma-use-figjam`, `figma-use-slides`) | Agent Skill Suite (12 skills) | `https://github.com/figma/mcp-server-guide` (`68e6bc0`) | INSTALLED | PARTIALLY VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | **Figma MCP Server** (required for live Figma file writes) |
| **Google Stitch Skills** (`design-md`, `enhance-prompt`, `stitch-loop`, `remotion`, `stitch-generate-design`, `stitch-code-to-design`, `stitch-extract-design-md`, `stitch-extract-static-html`, `stitch-manage-design-system`, `stitch-upload-to-stitch`, `site-md`, `taste-design`, `stitch-react-components`, `stitch-react-native`, `react-vite-dashboard`, `stitch-shadcn-ui`) | Agent Skill Suite (16 skills) | `https://github.com/google-labs-code/stitch-skills` (`953d8f8`) | INSTALLED | PARTIALLY VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | **Google Stitch MCP** (required for live Stitch API generation; `design-md`/`site-md`/`taste-design` work offline) |
| **Website Cloner** (`clone-website`) | Next.js Template Repo + Agent Skill | `https://github.com/JCodesMore/ai-website-cloner-template` (`14085f8`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | Browser subagent / Playwright / Next.js (for web cloning) |
| **Hallmark Slides** | Unverified / No standalone official repo | None (official repo is `https://github.com/Nutlope/hallmark` — web design skill, not slides) | NOT AVAILABLE | NOT AVAILABLE | N/A | N/A |
| **Hallmark** (`hallmark`) | Agent Skill (Web Anti-Slop Design) | `https://github.com/Nutlope/hallmark` (`04977e1`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | None (optional Node scripts) |
| **Frontend Slides** (`frontend-slides`) | Agent Skill + Python PPTX Helper | `https://github.com/zarazhangrui/frontend-slides` (`9906a34`) | INSTALLED | VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | Python 3.13 + `python-pptx 1.0.2` (verified installed) |
| **Scroll World** (`scroll-world`) | Agent Skill + Vanilla JS Scrub Engine | `https://github.com/oso95/scroll-world` (`71cc36d`) | INSTALLED | PARTIALLY VERIFIED | Google Antigravity, Claude Code, Codex, Cursor | `ffmpeg` (verified installed) + optional external video-gen API keys (Kie/Higgsfield) |
| **10 UI Design Styles** (`skeuomorphism`, `neumorphism`, `glassmorphism`, `claymorphism`, `minimalism`, `maximalism`, `brutalism`, `swiftui-liquid-glass`, `bento-ui`, `spatial-computing-ui`) | UI Design Styles + Local Agent Skills + `UI_DESIGN_STYLES_LIBRARY.md` | Local `C:\Users\ASUS\.gemini\config\skills\` + `docs/skills/UI_DESIGN_STYLES_LIBRARY.md` | INSTALLED | VERIFIED | Google Antigravity | Flutter / React CSS/Impeller |

---

## Detailed Configuration, Commands & Known Limitations

- **Installation Location (Global):** `C:\Users\ASUS\.gemini\config\skills\<skill-name>\SKILL.md` (automatically discovered by Google Antigravity across all workspaces).
- **Backup Location (Upgraded Skills):** `C:\Users\ASUS\.gemini\antigravity\brain\cbe98177-500d-423d-a502-ec239a854fa1\scratch\skills_backup\` (`ui-ux-pro-max`, `design-taste-frontend`, `frontend-slides`).
- **Invocation Method on Antigravity:** Automatic progressive disclosure via `SKILL.md` frontmatter or explicit instruction (e.g., *"Use `flutter-responsive-audit` to audit Quotely"* or *"Use `ui-ux-pro-max` with `--stack flutter`"*).
- **Known Limitations:**
  1. `figma-*` skills are `PARTIALLY VERIFIED` because their `SKILL.md` instructions are installed and valid, but live Figma file creation/editing requires the user to add `antigravity-plugins-partners/plugin/figma` from the Antigravity Marketplace card and sign in via OAuth.
  2. `stitch-*` generation skills (`stitch-generate-design`, `stitch-upload-to-stitch`, etc.) are `PARTIALLY VERIFIED` because live Stitch screen generation requires a configured Stitch MCP server/account; offline skills (`design-md`, `site-md`, `taste-design`, `enhance-prompt`) work immediately.
  3. `flutter-responsive-audit/scripts/scan_patterns.sh` forks `grep` per `.dart` file in Windows Git Bash, which is slow on large repos; running its exact regex checklist via PowerShell `Select-String` or ripgrep executes in `< 2s`.
  4. `scroll-world` is `PARTIALLY VERIFIED` because `SKILL.md`, `scrub-engine.js`, and `ffmpeg` are verified locally, while AI video generation requires user-supplied third-party video API keys.
