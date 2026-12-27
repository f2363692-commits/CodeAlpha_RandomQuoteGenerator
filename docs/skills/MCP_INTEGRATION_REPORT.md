# MCP & External Integrations Report

**Date:** 2026-12-12  
**Agent:** Google Antigravity (AGY)  
**Security Note:** No tokens, API keys, or credentials were created, modified, or printed.

---

## 1. Currently Configured MCP Servers

Inspected from Antigravity configuration (`C:\Users\ASUS\.gemini\config\mcp_config.json`, `C:\Users\ASUS\.gemini\antigravity\mcp_config.json`, and active session tool declarations):

| MCP Server | Source | Connection Status | Relevance to UI/UX Skills |
|---|---|---|---|
| `chrome-devtools-mcp` / `chrome-devtools-plugin` | Antigravity Plugin | Installed | Supports web UI visual inspection, `clone-website`, `viewport-audit`, and `archify` browser checks |
| `dart-mcp-server` | Antigravity Config | Configured | Supports Flutter/Dart analysis alongside `flutter-responsive-audit` |
| `firebase-mcp-server` | Antigravity Config | Active (Lazy tools) | Not used for Quotely (Offline-First constraint) |
| `github-mcp-server` | Antigravity Config | Configured | Repository & PR workflows (`archify-pr`) |
| `supabase`, `powerbi`, `rea`, `video-analyzer`, `wordpress`, `TestSprite`, `clickhouse`, `scientific-literature_*`, `structural-biology_*` | Global / Plugin | Configured | Outside UI/UX design scope |

---

## 2. Figma Integration Status — **DEFERRED (Non-Blocking)**

- **Project Decision:** All Figma plugin installation, OAuth sign-in, and MCP server configuration are **formally deferred to a later phase** per user directive. Figma unavailability does **not** block the Quotely UI/UX improvement workflow.
- **Claude Code Plugin (`figma@claude-plugins-official`):** `NOT COMPATIBLE` with Google Antigravity.
- **Official Antigravity Figma Plugin (`antigravity-plugins-partners/plugin/figma`):** Available in Antigravity Marketplace (`Not Configured — Deferred`).
- **Installed Companion Skills Kept Ready:** All 12 official Figma Agent Skills (`figma-generate-library`, `figma-use`, `figma-design-to-code`, `figma-code-connect`, `figma-generate-design`, `figma-generate-diagram`, `figma-spec`, `figma-create-new-file`, `figma-add-prototyping`, `figma-code-workflows`, `figma-use-figjam`, `figma-use-slides`) remain installed in `C:\Users\ASUS\.gemini\config\skills\` and marked `PARTIALLY VERIFIED` / `Pending Configuration (Deferred)`.
- **Future Activation (When Resumed Later):** Install `antigravity-plugins-partners/plugin/figma` from the Antigravity Marketplace and sign in via Figma OAuth.

---

## 3. Google Stitch Integration Status

- **Installed Skills:** All 16 official Stitch skills from `google-labs-code/stitch-skills` (`953d8f8`) are installed in `C:\Users\ASUS\.gemini\config\skills\`.
- **Offline-Ready Stitch Skills:** `design-md`, `site-md`, `enhance-prompt`, `taste-design`, `stitch-react-components`, `stitch-react-native`, `stitch-shadcn-ui`, `react-vite-dashboard`.
- **MCP-Dependent Stitch Skills:** `stitch-generate-design`, `stitch-code-to-design`, `stitch-upload-to-stitch`, `stitch-extract-design-md`, `stitch-manage-design-system`, `stitch-loop` require a Google Stitch MCP server endpoint and user Stitch credentials (not currently configured in `mcp_config.json`).

---

## 4. Missing Credentials / Authorizations Summary

| Integration | Missing Requirement | Impact |
|---|---|---|
| **Figma MCP** | User install of `antigravity-plugins-partners/plugin/figma` + Figma OAuth | Live Figma read/write & `figma-generate-library` execution |
| **Google Stitch MCP** | Stitch MCP server registration + Google Stitch auth | Live remote Stitch UI generation |
| **Scroll World Video Gen** | User API key (Kie AI / Higgsfield) | AI video clip generation (local `scrub-engine.js` and `ffmpeg` already work) |
