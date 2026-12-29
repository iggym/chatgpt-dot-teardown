# ChatGPT Dot Security Teardown

## Project Goal
Build a single-file, zero-build interactive web app (`index.html`) presenting a technical security teardown, trust-boundary breakdown, pricing model, and audit checklist for OpenAI Dots (launched September 29, 2026).

## Stack & Environment Constraints
- Pure vanilla HTML5, CSS3, and ES6+ JS in a single `index.html` file.
- Zero build steps: NO npm, React, TypeScript, Vite, or Tailwind.
- CDN-only motion: GSAP + ScrollTrigger (pinned HTTPS URLs) with pure CSS and `IntersectionObserver` fallback.
- Light architectural editorial palette (do not hardcode dark themes).
- Deploy target: Cloudflare Pages static root (`/`).
- Execution target: Remote only (`agy --remote-agent`).

## Context Offloading Map
- Ground-truth teardown data, pricing table, and checklist: `docs/content-data.md`
- UI palette, typography, grid, and accessibility rules: `.agent/skills/editorial-ui.md`
- Pre-commit guardrail hook: `.agent/hooks/pre-commit.sh`
- Execution prompts and Plan A-D contingencies: `agy-prompts.md`

## Required Interactive Modules
1. **Hero & Executive Brief**: Product overview, launch date, and top 3 audit gaps.
2. **Domain Filter Tabs**: Filter teardown findings across Security, Autonomy/Memory, Unit Economics, and Multi-Agent Dynamics.
3. **Trust-Boundary Matrix**: Scannable cards mapping credential injection, VM isolation, egress gaps, and human takeover.
4. **Pricing & Margin Table**: Interactive tier comparison (Free/Plus through Enterprise) highlighting cost-absorption levers.
5. **Interactive Audit Checklist**: Client-side `localStorage`-persisted checklist for evaluators reviewing OpenAI Dots deployments.

## Hard Guardrails
- Keep `AGENTS.md` strictly under 100 lines and 800 tokens.
- Never invent metrics, CVEs, or unverified specs beyond `docs/content-data.md`.
- Pin all external CDN script URLs over HTTPS.
- All controls must be keyboard-accessible with ARIA labels.
