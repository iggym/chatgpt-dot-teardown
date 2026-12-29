# AGY Execution Prompt & Contingencies

## /goal Prompt
Read `AGENTS.md`, `docs/content-data.md`, and `.agent/skills/editorial-ui.md`.
Generate a complete, single-file, zero-build `index.html` presenting the OpenAI Dots Security Teardown.
Include:
1. Hero & Executive Brief (launch date, runtime, top 3 audit gaps).
2. Keyboard-accessible domain filter tabs (All, Security, Autonomy, Economics, Multi-Agent).
3. Trust-Boundary Matrix cards populated verbatim from `docs/content-data.md`.
4. Responsive Pricing & Margin Table matching all 6 tiers exactly.
5. Interactive 8-item Evaluator Audit Checklist persisted in `localStorage` with progress bar and reset button.
Run `.agent/hooks/pre-commit.sh` and confirm zero errors before finishing.

## Plan A-D Contingencies
- **Plan A (Primary):** Run `agy --remote-agent` to generate `index.html`, push to `main`, and deploy to Cloudflare Pages static root (`/`).
- **Plan B (CDN Blocked):** Strip GSAP/ScrollTrigger CDN scripts and rely solely on pure CSS transitions and `IntersectionObserver`.
- **Plan C (Token Limit):** Split generation into two passes: Pass 1 writes HTML structure + CSS design tokens; Pass 2 populates data cards, pricing table, and inline JS state.
- **Plan D (Hosting Fallback):** Enable GitHub Pages from `main` root (`/`) as an instant zero-config mirror if Cloudflare Pages hits a limit.
