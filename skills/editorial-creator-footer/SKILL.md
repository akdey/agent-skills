---
name: editorial-creator-footer
description: >-
  Implements a clean, understated editorial creator footer
  ("‹App Name› • Engineered by AMIT KUMAR DEY") across any web application UI,
  README.md, and transactional email without corporate boilerplate or mobile
  bottom-nav overlap.
---

# Editorial Creator Footer

Add a consistent, minimal creator attribution footer to every web app, transactional email, and `README.md`.

## Rules

1. **Exact wording**: `‹App Name› • Engineered by AMIT KUMAR DEY`
   Never use "Built by", "Made by", "Developed by", or `© 20xx`.
2. **Link target**: `https://portfolio.akdey.vercel.app/`
3. **UI placement**: Render at the bottom of the main layout (`mt-auto`), above any fixed/sticky mobile bottom nav, with bottom clearance (`pb-20 md:pb-6`).
4. **Tokenized colors**: Use single-source semantic tokens (`border-border-subtle`, `text-text-muted`, `text-text-secondary`, `hover:text-accent`) so Light and Dark modes stay in parity automatically.
5. **Never add**: version numbers, copyright symbols, "All rights reserved", social icons, or analytics trackers.

## Implementation Patterns

### React / Tailwind CSS (`frontend/src/components/Footer.tsx`)

```tsx
export function Footer({ appName }: { appName: string }) {
  return (
    <footer className="w-full border-t border-border-subtle mt-auto pt-4 pb-20 md:pb-6">
      <p className="text-center text-[10px] text-text-muted tracking-wide select-none">
        {appName} <span className="mx-1 opacity-50">&bull;</span> Engineered by{' '}
        <a
          href="https://portfolio.akdey.vercel.app/"
          target="_blank"
          rel="noopener noreferrer"
          className="font-semibold text-text-secondary hover:text-accent underline underline-offset-2"
        >
          AMIT KUMAR DEY
        </a>
      </p>
    </footer>
  );
}
```

### Transactional Email (Inline HTML for Mailbrix)

*(Email clients do not reliably support CSS custom properties, so inline hexes are used here only.)*

```html
<p style="margin-top:24px; padding-top:16px; border-top:1px solid #E2D9C8;
          font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',sans-serif;
          font-size:12px; color:#64748B; text-align:center;">
  ‹App Name› &bull; Engineered by
  <a href="https://portfolio.akdey.vercel.app/"
     style="color:#1E293B; font-weight:600; text-decoration:underline;">
    AMIT KUMAR DEY
  </a>
</p>
```

### `README.md`

```markdown
---

‹App Name› • Engineered by [AMIT KUMAR DEY](https://portfolio.akdey.vercel.app/)
```
