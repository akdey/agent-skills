---
name: project-kickstart
description: >-
  Standardized project scaffolding and development workflow matching Amit's working model:
  enforces spec-first read-update iterations, zero-BS 'No AI UI' domain-specific control surfaces,
  FastAPI (uv) + Vite/React/Tailwind folder structures, and local-first zero-billing architecture.
---

# Project Kickstart & Development Workflow Skill

This skill enforces and accelerates the core engineering workflow established across Amit Kumar Dey's software systems.

---

## ⚡ Core Operational Tenets

### 1. The "Read-Update" Protocol (Strict Requirement)
Before writing or mutating code:
- **Never guess or blindly overwrite**: First read existing specifications, database schemas, and architectural files (`specs/`, `.blueprint/`, `docs/`, `AGENTS.md`, `README.md`).
- **Incremental & Non-Destructive**: Apply updates surgically. Maintain single source of truth across project boundaries.
- **Spec-Driven Phase Transitions**: Always maintain a concise scope and data model document before implementing multi-table backends or complex frontend states.

### 2. The "No AI UI" Principle
Avoid lazy, generic conversational "chat bubble" interfaces for AI applications.
- **Enforce Purpose-Built Ergonomics**:
  - Build **Command Centers & Approval Chains** (e.g., BlueStar voucher workflows, multi-step sign-off modals).
  - Build **Side-by-Side Review Matrices** (e.g., BestTake duplicate media comparison & face winner resolution).
  - Build **Real-Time Data Grids & HUDs** (e.g., ApekStyleHumanoid timeline controls, Alpha Smoke Recon live logs & breakout matrices).
  - Build **Structured Ingestion & Legal/Domain Steppers** (e.g., VerdictLab BNSS FIR records and courtroom objection logs).
- Chat interfaces are strictly reserved for conversational bot projects (e.g., Botster Telegram integration).

### 3. Local-First & Zero-Billing Default
- Default to self-hostable, offline-first, or free-tier primitives:
  - Local database: SQLite (`aiosqlite` / `sqlite3`) or local PostgreSQL.
  - Zero-cost storage: Google Sheets API / Apps Script, local file storage, or ChromaDB.
  - Offline processing: Local embeddings, OpenCV, Format-Preserving Encryption (FPE).
  - Deployable on zero-cost infrastructure: Vercel, Docker Compose, Hugging Face Spaces.

---

## 🏗️ Standard Project Topology & Companion Skills

Follow the canonical layout in [project-folder-structure](file:///Users/amitkumardey/Workspace/Projects/.agents/skills/project-folder-structure/SKILL.md) (`specs/`, `backend/app/core/` + `backend/app/features/<domain>/`, `frontend/src/`, `.agents/`) and apply the companion skills in [.agents/skills/README.md](file:///Users/amitkumardey/Workspace/Projects/.agents/skills/README.md):
- Architecture & Stack: `fastapi-react-architecture`
- UI, Single-Source Colors & Anti-Vibe: `anti-vibe-design-system`
- Mobile & PWA: `responsive-pwa-craft`
- Knowledge Graph & Docs: `graphify-and-doc-sync`
- Security & AI Safety: `ai-guards-and-guardrails`
- Footer & Transactional Email: `editorial-creator-footer` + `mailbrix-email-service`

---

## 🚀 Scaffolding Runbook

### Step 1: Initialize Specification
Create `specs/001-<feature>/spec.md` with:
- Problem statement & core value proposition.
- Domain boundaries (what is in scope vs out of scope).
- Data schemas (inputs, outputs, database tables).

### Step 2: Initialize Backend with `uv`
Run sandboxed:
```bash
cd backend
uv init --python 3.11
uv add fastapi uvicorn pydantic pydantic-settings
```
Ensure `pyproject.toml` is used instead of legacy pip `requirements.txt` where possible.

### Step 3: Initialize Frontend with Vite + Tailwind
```bash
cd frontend
npm create vite@latest . -- --template react-ts
npm install tailwindcss @tailwindcss/vite lucide-react
```

### Step 4: Verify "No AI UI" Compliance
Before writing frontend code, verify:
- Does this interface expose explicit actions, tables, grids, or filters?
- Is there a clear visual state machine (Loading, Empty, Data, Error, Review/Approval)?
- If AI operations exist, are they triggered via explicit buttons with clear audit logs, rather than open-ended text prompts?

