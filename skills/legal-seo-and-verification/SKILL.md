---
name: legal-seo-and-verification
description: >-
  Enforces app-specific Privacy Policy and Terms of Service in both backend
  (crawler-readable static HTML at /privacy and /terms) and frontend (public
  React routes), requires user review before finalizing legal text, and sets
  up Google OAuth verification and search-indexing (robots.txt, sitemap.xml,
  canonical & OpenGraph meta).
---

# Legal, Google Verification & Search Indexing

Ensures every app ships with accurate, app-specific legal pages (dual backend + frontend), passes Google OAuth / Search Console verification, and is properly configured for search indexing.

---

## 1. App-Specific Legal Content + Mandatory User Review Gate

Legal content is **never** copy-pasted blindly across apps. Before writing or updating Privacy Policy and Terms of Service:

1. **Audit the App's Real Data Footprint**:
   - Inspect `backend/app/core/config.py`, `models.py`, `router.py`, auth flows (Google OAuth scopes, OTP, Passkeys), third-party APIs (Mailbrix, LLM providers, storage bridges), and frontend analytics/localStorage.
   - List exactly: what data is collected, where it is stored (local SQLite, Postgres, Google Sheets, etc.), what third-party processors receive it, and how users can export or delete their data.
2. **Draft Tailored Legal Pages**:
   - Include app name, domain, contact email, effective date, data retention/deletion policy, and—if using Google OAuth scopes—the **Google API Services User Data Policy (Limited Use)** disclosure.
3. **Mandatory User Review Gate**:
   - **STOP and present a concise summary of data practices + the drafted Privacy Policy and Terms** to the user for review and explicit approval before marking the task done or deploying.

---

## 2. Dual Backend + Frontend Presence (Google Crawler Ready)

Google OAuth verification bots and automated compliance checkers often fetch `/privacy` and `/terms` **without executing client-side JavaScript**. Both layers must serve them:

### Backend (`FastAPI`)
- Serve standalone, self-contained static HTML at `GET /privacy` and `GET /terms` (`backend/static/privacy.html`, `backend/static/terms.html`) with `FileResponse`.
- Expose `"privacy_policy": "/privacy"` and `"terms_of_service": "/terms"` in the root `GET /` metadata JSON.
- Both routes must be **unauthenticated** (`200 OK`).

### Frontend (`React + Vite`)
- Expose public, unauthenticated routes `/privacy` and `/terms` (`frontend/src/pages/Privacy.tsx`, `frontend/src/pages/Terms.tsx`) styled with single-source CSS tokens (`src/index.css`).
- Link both `/privacy` and `/terms` on the **public landing / sign-in screen** (not hidden behind login) and in the footer if applicable.

---

## 3. Google Verification & Search Indexing (`SEO`)

### A. `frontend/public/robots.txt`
- **Never** ship `Disallow: /` on a public or OAuth-verified app (it blocks Googlebot from crawling `/`, `/privacy`, and `/terms`).
- Allow public/legal routes and block private/API paths:
  ```txt
  User-agent: *
  Allow: /
  Allow: /privacy
  Allow: /terms
  Disallow: /api/
  Disallow: /admin/

  Sitemap: https://<your-domain>/sitemap.xml
  ```

### B. `frontend/public/sitemap.xml`
- Include all public, indexable routes (`/`, `/privacy`, `/terms`) with `<loc>` and `<lastmod>`.

### C. `frontend/index.html` Head Tags
- `<title>` and `<meta name="description" content="..." />`
- `<link rel="canonical" href="https://<your-domain>/" />`
- `<meta name="robots" content="index, follow" />` (use `noindex, nofollow` only for private internal tools)
- `<meta name="google-site-verification" content="<token>" />` (for Google Search Console)
- OpenGraph (`og:title`, `og:description`, `og:type`, `og:url`, `og:image`) + Twitter card tags
- Optional JSON-LD (`SoftwareApplication` / `WebApplication`) for rich search snippets

---

## 4. Google OAuth Verification Checklist

- [ ] App name, logo, domain, and support email match across Google Cloud Console, `index.html`, `/privacy`, and `/terms`.
- [ ] Privacy Policy & Terms links are visible and clickable on the **unauthenticated homepage / sign-in screen**.
- [ ] Backend `/privacy` and `/terms` return `200 OK` static HTML without JS.
- [ ] `robots.txt` does **not** block `/`, `/privacy`, or `/terms`.
- [ ] Account/data deletion instructions (or self-serve delete endpoint) are clearly stated in the Privacy Policy.
- [ ] User has reviewed and approved the final Privacy Policy and Terms content.
