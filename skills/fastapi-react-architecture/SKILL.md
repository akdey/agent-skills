---
name: fastapi-react-architecture
description: >-
  Code structure and architectural patterns for Amit's stack: vertical feature-slice
  FastAPI + uv + Pydantic v2 backend, React + TypeScript + Zustand + Tailwind frontend,
  zero import cycles, and local-first zero-billing persistence.
---

# FastAPI + React Architectural Patterns

Enforces clean, modular, cycle-free code structure across backend and frontend.

## 1. Backend Architecture (Python 3.11+ / FastAPI / `uv`)

### Dependency Management
- Always initialize and manage dependencies with `uv` (`pyproject.toml` + `uv.lock`).
- Core stack: `fastapi`, `uvicorn`, `pydantic>=2`, `pydantic-settings`, `httpx`, `sqlalchemy[asyncio]` / `aiosqlite` (or `asyncpg` for Postgres).

### Strict Layering Inside Each Feature Slice
```text
router.py (HTTP) ──▶ service.py (Business Logic) ──▶ repository.py (DB/Sheets/External)
     │                        │                             │
     ▼                        ▼                             ▼
 schemas.py              schemas.py                    models.py / entity.py
```
- **`router.py`**: Parses HTTP requests, injects dependencies (`Depends(get_current_user)`, `Depends(get_db)`), calls `service.py`, returns Pydantic `schemas.py` models. Zero SQL or business math here.
- **`service.py`**: Pure business logic, orchestration, state transitions, and validation. Calls `repository.py` or `core/` services.
- **`repository.py`**: All database queries, Google Sheets bridge calls, or external API calls. Owns `asyncio.Lock()` for write serialization if using file/sheet storage.
- **`models.py` / `entity.py`**: ORM tables or storage entities.
- **`schemas.py`**: Pydantic v2 `BaseModel`s (`*Create`, `*Update`, `*Response`).

### Zero Import Cycles
- `core/` must **never** import from `features/`.
- Features should communicate through `service.py` interfaces or shared `core/` primitives, never circularly importing each other's routers.
- Verify with `graphify` (`Import Cycles: None detected`).

## 2. Frontend Architecture (React 18+ / Vite / TypeScript / Zustand)

### State & API Boundaries
- **Centralized `apiFetch` (`src/api/client.ts`)**: Single wrapper handling base URL (`VITE_API_URL`), auth headers, JSON parsing, and typed error normalization. Components never call raw `fetch()` directly.
- **Zustand Stores (`src/store/`)**: Hold client state, optimistic UI updates, loading/error states, and call `src/api/` functions.
- **Visual State Machine**: Every screen/widget explicitly handles:
  - `Loading` (skeletons matching final layout, zero CLS)
  - `Empty` (clear domain action, never blank void)
  - `Data` (real wired controls, `tabular-nums` for figures)
  - `Error` (actionable retry state)

## 3. Local-First & Zero-Billing Default
- Default to zero-cost persistence: SQLite (`aiosqlite`), local/free-tier Postgres, or Google Sheets + Apps Script bridge (with `asyncio.Lock()` and TTL cache invalidation on write).
- Default to deterministic/local computation before paid external APIs.
- Containerize backend for Hugging Face Spaces (port `7860`, non-root user `UID 1000`) and frontend for Vercel.
