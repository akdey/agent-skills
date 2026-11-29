---
name: responsive-pwa-craft
description: >-
  Mobile-first responsive engineering and installable PWA standards: 6 mandatory
  viewports, 44x44px touch targets, thumb-zone bottom navigation, bottom-sheet
  drawers, vite-plugin-pwa Workbox caching, and Vercel SPA deployment.
---

# Responsive & PWA Engineering Craft

Every web app must feel native on mobile, crisp on desktop, and installable offline-first as a Progressive Web App (PWA).

## 1. Six Mandatory Responsive Viewports

Verify every screen across these 6 viewports with **zero horizontal overflow** (`scrollWidth <= innerWidth`) and **zero clipped controls**:

1. **Small Mobile (`320x720`)**: Compact 2-column or single-column stack, collapsible search/filters, sticky bottom nav.
2. **Typical Mobile (`390x844`)**: Primary thumb-zone ergonomics, bottom-sheet modals, 1-tap quick actions.
3. **Tablet Portrait (`768x1024`)**: Left rail navigation or expanded grid, slide-over detail drawers.
4. **Small Laptop (`1024x768`)**: Persistent filter bar, multi-column split views.
5. **Laptop (`1366x768`)**: Persistent sidebar + summary strip, full data density.
6. **Wide Desktop (`1600x900`)**: Centered `max-w-7xl mx-auto` container, side-by-side inspection panels.

## 2. Thumb-Zone Mobile Ergonomics

- **Sticky Bottom Navigation (`<768px`)**: `h-16` with `pb-[env(safe-area-inset-bottom)]` for iOS notch/home indicator safety, max 5 core destinations.
- **Minimum Touch Targets**: Every clickable button, filter pill, stepper, and nav item must be at least `44x44px` (`min-h-[44px] min-w-[44px]`).
- **Bottom-Sheet Drawers on Mobile**: Use bottom sheets for quick-loggers, scanners, and forms on `<768px` so virtual keyboards never obscure inputs; convert to centered modals or slide-over drawers on `md:`+.
- **Footer Clearance**: Content above the bottom nav must include `pb-20 md:pb-6` so the creator footer is never hidden behind the mobile nav bar.

## 3. Installable PWA (`vite-plugin-pwa`)

Configure `vite.config.ts` with `VitePWA`:
- **Manifest (`manifest.webmanifest`)**:
  - `display: "standalone"`
  - `orientation: "portrait"` (or `"any"` for tablet/desktop tools)
  - `theme_color` and `background_color` matching `--color-page`
  - Icons: `192x192`, `512x512`, and `maskable` icon in `public/`
- **Workbox Runtime Caching**:
  - `StaleWhileRevalidate` for read-heavy API routes (e.g., `/api/v1/...`) so the app renders instantly offline.
  - `CacheFirst` (30-day expiration, capped entries) for external images/covers/assets.
  - `NetworkOnly` for auth, mutations (`POST`/`PUT`/`DELETE`), and health checks.

## 4. Vercel Deployment (`frontend/vercel.json`)

Always include SPA fallback rewrites so deep links never 404 on refresh:

```json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```
