---
name: graphify-and-doc-sync
description: >-
  Install and use graphify knowledge graphs in every project, and enforce
  automatic synchronization of README.md, specs/, and .env.example whenever
  features, APIs, schemas, or configs change.
---

# Graphify & Living Documentation Sync

Every project maintains a live knowledge graph (`graphify-out/`) and synchronized documentation (`README.md`, `specs/`).

## 1. Installing & Configuring `graphify` in a New Project

### Step A: Install `graphify` (if not already installed)
```bash
uv tool install --upgrade graphifyy
```

### Step B: Create `.graphifyignore` at Project Root
Prevent noise from build artifacts, dependencies, and caches:
```gitignore
node_modules/
dist/
build/
.venv/
__pycache__/
.pytest_cache/
graphify-out/
*.lock
*.tsbuildinfo
```

### Step C: Add Always-On Rule (`.agents/rules/graphify.md`)
```markdown
---
trigger: always_on
description: Consult the graphify knowledge graph at graphify-out/ for codebase and architecture questions.
---

## graphify

This project has a graphify knowledge graph at `graphify-out/`.

Rules:
- When `graphify-out/graph.json` exists, first run `graphify query "<question>"` (or `graphify path "<A>" "<B>"` / `graphify explain "<concept>"`) before grepping raw files.
- Read `graphify-out/GRAPH_REPORT.md` for broad architecture review, god nodes, and import-cycle checks.
- After modifying code files in a session, run `graphify update .` (AST-only, zero API cost) to keep the graph current.
```

### Step D: Initial Build & Maintenance
- Build initial graph: run `/graphify .` (or `graphify` skill pipeline).
- After code edits: `graphify update .` (no LLM/API cost for code AST updates).
- Verify `Import Cycles: None detected` in `graphify-out/GRAPH_REPORT.md`.

---

## 2. Mandatory Documentation Sync (`README.md` & `specs/`)

Whenever any feature, API endpoint, database schema, AI pipeline, dependency, or environment variable is added, modified, or removed, **update documentation before concluding the task**.

### Targets to Audit & Synchronize
1. **Root `README.md`**:
   - **Features**: Keep capability bullets accurate to actual implemented code.
   - **Architecture Diagram**: Keep Mermaid `flowchart LR` / `flowchart TD` aligned with actual services, DBs, and external relays (e.g., Mailbrix).
   - **Tech Stack**: Match `backend/pyproject.toml` and `frontend/package.json`.
   - **Environment & Setup**: Match `.env.example` and `backend/app/core/config.py`.
   - **Creator Footer**: End `README.md` with `---` and `‹App Name› • Engineered by [AMIT KUMAR DEY](https://portfolio.akdey.vercel.app/)`.
2. **`specs/`**: Update `spec.md` / `plan.md` if data contracts or scope boundaries changed.
3. **`.env.example`**: Add any new env vars with safe placeholders; never document secrets.

### Strict Rules
- **Verify against source code**: Read `config.py`, `models.py`, `router.py`, and `package.json` before writing docs—never guess endpoints or columns.
- **Surgical updates**: Preserve existing editorial tone, badges, and architecture context.
