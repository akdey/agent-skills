# Agent Skills

> **Personal Engineering Playbook** — These skills are built specifically for **Amit Kumar Dey's** personal taste, architectural standards, and preferred way of working. They are intentionally opinionated and tailored to my own stack and workflow rather than a generic one-size-fits-all template.

This suite bootstraps any new project with consistent folder topology, vertical feature-slice architecture, single-source anti-vibe UI tokens, responsive PWA craft, `graphify` + living docs, AI guardrails, creator attribution, and Mailbrix email integration.

---

## Quick Setup (All Skills at Once)

Run this inside any new or existing project directory to install all 10 skills into `.agents/skills/`:

```bash
curl -fsSL https://raw.githubusercontent.com/akdey/agent-skills/main/setup.sh | bash
```

Or target a specific project folder:

```bash
curl -fsSL https://raw.githubusercontent.com/akdey/agent-skills/main/setup.sh | bash -s -- /path/to/your-project
```

If you already cloned this repo locally:

```bash
./setup.sh /path/to/your-project
```

---

## Included Skills

| Skill | What It Enforces |
| :--- | :--- |
| `project-kickstart` | Spec-first "Read-Update" workflow and Day-0 scaffolding orchestrator |
| `project-folder-structure` | Canonical layout (`specs/`, `backend/app/core/` + `features/`, `frontend/src/`, `.agents/`, `.github/`) |
| `fastapi-react-architecture` | Vertical feature-slice FastAPI (`uv`, Pydantic v2) + React/TypeScript/Zustand, zero import cycles |
| `anti-vibe-design-system` | Single-source CSS color tokens (`src/index.css` + `@theme`), Dark/Light parity, No AI UI, mandatory button/component feedback |
| `responsive-pwa-craft` | 6 mandatory viewports (`320px`–`1600px`), `44x44px` touch targets, `vite-plugin-pwa`, Vercel SPA rewrites |
| `graphify-and-doc-sync` | Installing/querying/updating `graphify` + mandatory `README.md`, `specs/`, and `.env.example` sync |
| `ai-guards-and-guardrails` | PII sanitization, local-first AI fallbacks, formula-injection guards, `asyncio.Lock()`, CORS/upload hardening |
| `editorial-creator-footer` | `‹App Name› • Engineered by AMIT KUMAR DEY` footer for React UI, transactional emails, and `README.md` |
| `mailbrix-email-service` | Self-hosted Mailbrix / Mailbridge HTTP-to-SMTP relay (`POST /send`, HMAC-SHA256 signing, async `httpx`, mocked tests) |
| `legal-seo-and-verification` | App-specific Privacy & Terms (backend static HTML + frontend routes, user review gate), Google verification, `robots.txt` & `sitemap.xml` |

---

## Repository Structure

```text
agent-skills/
├── README.md
├── setup.sh
└── skills/
    ├── ai-guards-and-guardrails/SKILL.md
    ├── anti-vibe-design-system/SKILL.md
    ├── editorial-creator-footer/SKILL.md
    ├── fastapi-react-architecture/SKILL.md
    ├── graphify-and-doc-sync/SKILL.md
    ├── legal-seo-and-verification/SKILL.md
    ├── mailbrix-email-service/SKILL.md
    ├── project-folder-structure/SKILL.md
    ├── project-kickstart/SKILL.md
    └── responsive-pwa-craft/SKILL.md
```

---
