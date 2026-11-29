---
name: project-folder-structure
description: >-
  Standardized repository and folder topology for Amit's full-stack projects:
  specs-first layout, FastAPI backend with vertical feature slices, React/Vite/Tailwind
  frontend, CI/CD for Vercel + Hugging Face Spaces, and .agents/ harness.
---

# Project Folder Structure

Use this canonical directory layout whenever scaffolding a new full-stack or web project.

## Canonical Topology

```text
<project-root>/
├── README.md                        # Value prop, Mermaid architecture, setup, creator footer
├── .gitignore
├── .graphifyignore                  # Exclude node_modules, dist, .venv, __pycache__, graphify-out
├── .env.example                     # Documented environment contract (never commit .env)
├── specs/                           # Spec-driven development artifacts
│   └── 001-<feature-name>/
│       ├── spec.md                  # Problem, scope boundaries, acceptance criteria
│       └── plan.md                  # Data model, API contracts, UI state machine
├── .github/
│   └── workflows/
│       └── deploy-hf.yml            # Test + deploy backend to Hugging Face Spaces
├── .agents/                         # Agent rules and skills
│   ├── rules/
│   │   └── graphify.md              # Always-on rule to query graphify-out/ first
│   └── skills/                      # Project-specific + copied workspace skills
├── backend/
│   ├── Dockerfile                   # Python 3.11/3.12, non-root UID 1000, port 7860 (HF Spaces)
│   ├── pyproject.toml               # Managed by uv (no legacy requirements.txt unless required)
│   ├── .env.example
│   ├── app/
│   │   ├── main.py                  # FastAPI entrypoint, lifespan, CORS, exception handlers
│   │   ├── core/                    # Cross-cutting infrastructure (zero business logic)
│   │   │   ├── config.py            # pydantic-settings BaseSettings
│   │   │   ├── database.py          # Async engine/session (SQLite/aiosqlite or Postgres)
│   │   │   ├── security.py          # JWT, password/key hashing, auth dependencies
│   │   │   ├── middleware.py        # Request ID, rate limiting, security headers
│   │   │   ├── logging_config.py    # Structured logging + PII sanitization
│   │   │   └── email.py             # Mailbrix / Mailbridge async client
│   │   └── features/                # Vertical domain slices (one folder per domain)
│   │       └── <domain>/
│   │           ├── router.py        # FastAPI APIRouter (HTTP only)
│   │           ├── service.py       # Business logic & orchestration
│   │           ├── repository.py    # Data access / persistence queries
│   │           ├── models.py        # SQLAlchemy ORM / entity definitions
│   │           └── schemas.py       # Pydantic v2 request/response DTOs
│   └── tests/
│       ├── conftest.py              # Isolated test DB + mocked HTTP/email transports
│       └── test_<domain>.py
└── frontend/
    ├── package.json                 # React + Vite + TypeScript + Tailwind + Zustand + Lucide
    ├── vite.config.ts               # Vite + vite-plugin-pwa (Workbox + manifest)
    ├── vercel.json                  # SPA fallback rewrites + security headers
    ├── index.html
    └── src/
        ├── index.css                # SINGLE SOURCE OF TRUTH for all color/theme tokens
        ├── main.tsx
        ├── App.tsx                  # Shell, routing, theme provider, Creator Footer
        ├── api/                     # Typed apiFetch client + domain API functions
        ├── store/                   # Zustand stores
        ├── types/                   # Shared TypeScript interfaces
        ├── components/              # Reusable UI primitives (Footer, BottomSheet, etc.)
        ├── layouts/                 # AppShell (desktop rail + mobile bottom nav)
        └── features/ (or screens/)  # Domain views & feature-specific widgets
```

## Rules

1. **Feature-slice isolation**: Never dump all routes into `routes.py` or all models into `models.py`. Every domain gets its own folder under `backend/app/features/<domain>/` and `frontend/src/features/<domain>/`.
2. **Core stays generic**: `backend/app/core/` holds only infrastructure (`config`, `database`, `security`, `logging`, `email`, `middleware`). It must never import from `app/features/`.
3. **Zero-cost deployment ready**: Include `frontend/vercel.json` and `backend/Dockerfile` (non-root UID 1000, port `7860`) from day one.
4. **No secret leaks**: `.env` is always gitignored; `.env.example` documents every required variable with safe placeholder values.
