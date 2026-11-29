---
name: anti-vibe-design-system
description: >-
  Complete Anti-Vibe UI & single-source color token system. Derives every color,
  surface, border, text, and semantic status from one central CSS token file
  (src/index.css) with full Dark/Light parity so the entire app can be re-themed
  in one place. Strictly bans generic AI UI tropes.
---

# Anti-Vibe Design System & Single-Source Color Architecture

Build calm, tactile, domain-authentic interfaces — never generic "AI vibe-coded" templates.

## 1. Single-Source Color System (`frontend/src/index.css`)

**Rule #1: Zero hardcoded hexes, `rgb()`, or opacity hacks (`bg-white/[0.02]`, `border-white/[0.08]`, `bg-emerald-500/10`) in components.**
Every single color in the entire application must derive from semantic CSS custom properties defined **once** in `src/index.css` (and mapped in `@theme` for Tailwind v4 or `tailwind.config.js` for v3). Changing the palette in `src/index.css` must re-theme 100% of the app (Light + Dark) without touching a single `.tsx` file.

### Canonical Semantic Token Contract (`src/index.css`)

```css
:root {
  /* Surfaces */
  --color-page: #FBF9F5;           /* Light canvas (e.g., Warm Ivory / Cool Slate) */
  --color-surface: #FFFFFF;        /* Primary card / panel */
  --color-surface-subtle: #F4EFE6; /* Recessed surface, table headers, chips */
  --color-surface-pill: #EAE3D5;   /* Interactive pills & segmented controls */

  /* Borders */
  --color-border-subtle: #E2D9C8;  /* Hairline dividers */
  --color-border-default: #C9BDA8; /* Inputs, active card outlines */

  /* Typography */
  --color-text-primary: #1E293B;
  --color-text-secondary: #475569;
  --color-text-muted: #64748B;

  /* Brand Accent (Swap these 2 values to rebrand the whole app) */
  --color-accent: #0E4D66;
  --color-accent-hover: #0A3A4E;
  --color-text-on-accent: #FFFFFF;

  /* Semantic Status (Meaning-only, never decorative) */
  --color-status-success: #15803D;
  --color-status-warning: #B45309;
  --color-status-danger: #B91C1C;

  /* Derived Soft Tints (auto-update when base tokens change) */
  --color-accent-soft: color-mix(in srgb, var(--color-accent) 12%, transparent);
  --color-status-success-soft: color-mix(in srgb, var(--color-status-success) 12%, transparent);
  --color-status-warning-soft: color-mix(in srgb, var(--color-status-warning) 12%, transparent);
  --color-status-danger-soft: color-mix(in srgb, var(--color-status-danger) 12%, transparent);
}

.dark {
  --color-page: #050505;
  --color-surface: #111318;
  --color-surface-subtle: #181B22;
  --color-surface-pill: #222630;

  --color-border-subtle: #232834;
  --color-border-default: #333A4A;

  --color-text-primary: #F1F5F9;
  --color-text-secondary: #CBD5E1;
  --color-text-muted: #94A3B8;

  --color-accent: #BFE5F7;
  --color-accent-hover: #D8EFFA;
  --color-text-on-accent: #050505;

  --color-status-success: #4ADE80;
  --color-status-warning: #FBBF24;
  --color-status-danger: #F87171;
}
```

> **Tailwind v4 `@theme` Mapping**: Map the CSS variables once in `src/index.css` so utility classes (`bg-page`, `bg-surface`, `bg-surface-subtle`, `border-border-subtle`, `text-text-primary`, `text-text-muted`, `bg-accent`, `bg-accent-soft`, `text-text-on-accent`, `text-status-success`, etc.) stay 100% in Light/Dark parity:
> ```css
> @theme {
>   --color-page: var(--color-page);
>   --color-surface: var(--color-surface);
>   --color-surface-subtle: var(--color-surface-subtle);
>   --color-surface-pill: var(--color-surface-pill);
>   --color-border-subtle: var(--color-border-subtle);
>   --color-border-default: var(--color-border-default);
>   --color-text-primary: var(--color-text-primary);
>   --color-text-secondary: var(--color-text-secondary);
>   --color-text-muted: var(--color-text-muted);
>   --color-accent: var(--color-accent);
>   --color-accent-hover: var(--color-accent-hover);
>   --color-accent-soft: var(--color-accent-soft);
>   --color-text-on-accent: var(--color-text-on-accent);
>   --color-status-success: var(--color-status-success);
>   --color-status-warning: var(--color-status-warning);
>   --color-status-danger: var(--color-status-danger);
> }
> ```

---

## 2. Anti-Vibe Rules (Strictly Prohibited)

| Forbidden Pattern | Why It Is Banned | Do This Instead |
|---|---|---|
| Neon gradients (`from-indigo-500 to-purple-600`), glowing cyan borders | Classic "AI-generated template" tell | Single restrained `--color-accent` + solid/hairline surfaces |
| Indiscriminate `backdrop-blur` glassmorphism on every card | Kills readability & performance | Solid `--color-surface` with `border-border-subtle` |
| Generic chat-bubble UI for non-bot apps ("No AI UI" rule) | Lazy ergonomics | Build Command Centers, Review Matrices, Data Grids, or Steppers |
| Giant marketing hero banners pushing core tools below the fold | Wastes viewport space | Put the primary workspace/KPIs/actions above the fold |
| Fake/unwired filter chips, mock activity feeds, or placeholder buttons | Breaks trust | Every visible control must be wired to real Zustand / API state |
| Random icon sizes (`11px`, `13px`, `17px`) | Visual jitter | Use the 4-tier scale: `12px`, `16px`, `20px`, `24px` |
| Micro-text (`text-[7px]`, `text-[8.5px]`) | Unreadable | Minimum `text-[10px]` (eyebrows) or `text-xs` |

---

## 3. Typography & Numeric Discipline

- **Eyebrows / Overlines**: `text-[10px] font-semibold uppercase tracking-wider text-text-muted`
- **Body / Controls**: `text-sm text-text-primary`
- **Card Headers**: `text-base font-semibold text-text-primary`
- **KPI / Financial / Streak Figures**: `text-xl` or `text-2xl font-bold tabular-nums` — **always pair numbers, prices, counts, and timestamps with `tabular-nums`** so columns and live counters never jitter.
- **Media & Cards**: Lock cover/thumbnail aspect ratios (e.g., `aspect-[2/3]` or `aspect-video`) to guarantee `CLS = 0.00`.

---

## 4. Interactive Feedback & Micro-States (Mandatory)

**Zero dead clicks.** Every button, toggle, input, row, and async action must give immediate, unmistakable feedback using semantic tokens:

1. **Pointer, Press & Keyboard Focus States**:
   - Every clickable element must define distinct `hover:`, tactile `active:` (e.g., `active:scale-[0.98]`), and keyboard `focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-accent` states.
   - Use `cursor-pointer` on enabled interactive elements and `disabled:opacity-50 disabled:cursor-not-allowed disabled:pointer-events-none` on disabled ones.
2. **Async Action & Double-Submit Protection**:
   - Any button triggering an API/async action must immediately switch to a pending state (`disabled` + inline spinner + clear verb like `Saving…` / `Sending…`) until settled.
   - Never fail silently or succeed silently: show inline status, a badge update, or a non-blocking toast using `--color-status-success` / `--color-status-danger`.
   - Roll back optimistic UI updates cleanly if the request fails, and surface an actionable retry/error message.
3. **Form, Toggle & Transient Feedback**:
   - Validate inputs inline (`border-status-danger` + concise helper text below the field) — never use `window.alert()`.
   - Copy, share, and quick-increment actions must show transient confirmation (e.g., `Copied ✓` or `+10p logged` for ~1.5s) before resetting.
   - Destructive actions (delete, reset, revoke) require explicit confirmation (inline two-step confirm or modal) before executing.
4. **Loading & Motion Discipline**:
   - Use layout-matched skeletons (`animate-pulse bg-surface-subtle`) during initial loads instead of blank containers.
   - Respect `prefers-reduced-motion: reduce` for all transitions and micro-animations.
