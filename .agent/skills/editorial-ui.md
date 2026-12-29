# Editorial UI & Accessibility Skill

## Design Tokens (`:root`)
- `--bg-page: #f8f7f4;`
- `--bg-surface: #ffffff;`
- `--bg-subtle: #efede8;`
- `--text-primary: #1a1a18;`
- `--text-secondary: #52524c;`
- `--border-hairline: #dcdad3;`
- `--accent-primary: #1d4ed8;`
- `--accent-warn: #b45309;`
- `--accent-risk: #b91c1c;`
- `--accent-ok: #15803d;`

## Layout & Responsiveness
- Use CSS Grid and Flexbox with max-width `1120px` centered container.
- Responsive breakpoints at `768px` (stack multi-column cards) and `1024px` (2-column matrix).
- Generous editorial whitespace, crisp hairline borders, subtle elevation only on interactive cards.

## Motion & Fallback
- Load GSAP + ScrollTrigger via pinned HTTPS CDN if used.
- Wrap all animations in a feature check with pure CSS transitions and `IntersectionObserver` fallback.
- Respect `prefers-reduced-motion: reduce`.

## Script & Accessibility
- Single inline `<script>` block hydrating tabs, checklist `localStorage`, and reset button.
- Every tab, checkbox, and button must support keyboard focus (`:focus-visible`) and include proper ARIA attributes (`role="tablist"`, `aria-selected`, `aria-controls`).
