---
name: ai-guards-and-guardrails
description: >-
  Security, privacy, and AI safety guardrails: PII sanitization before LLM/log
  calls, local-first AI fallbacks, formula-injection sanitization, server-only
  secrets, write serialization, and CORS/upload hardening.
---

# AI Guards & Engineering Guardrails

Protect user privacy, prevent data corruption, and keep AI features deterministic, auditable, and cost-free by default.

## 1. PII Sanitization & Logging Guards

- **Sanitize Before Logging or LLM Calls**: Never log or send raw PANs, account numbers, emails, phone numbers, API keys, or bearer tokens to logs or external LLMs.
  - Use a dedicated `PIISanitizingFormatter` in `backend/app/core/logging_config.py` and a `sanitizer` utility before passing unstructured text to any model.
- **Zero Client Secret Exposure**: API keys, JWT secrets, database credentials, and `MAILBRIDGE_API_KEY` / `MAILBRIDGE_SIGNING_SECRET` must live **only** in backend environment variables (`pydantic-settings`), never in `VITE_*` frontend env vars or client bundles.

## 2. AI Execution Guardrails

- **Local / Deterministic First**: Prefer regex, fuzzy matching (e.g., Levenshtein), local embeddings, or on-device models (Web Speech API, Chrome Built-in AI, small local CPU models) before calling paid external LLM APIs.
- **No Unbounded Chat Loops**: Trigger AI operations via explicit user actions (buttons, steppers, batch jobs) with structured Pydantic output schemas and clear audit logs — never open-ended unvalidated prompt injection surfaces.
- **Strict Output Validation**: Parse all LLM outputs through Pydantic v2 models with explicit fallbacks if the model returns malformed JSON or out-of-range values.
- **Circuit Breakers & Rate Limits**: External scrapers/APIs must use timeouts (`httpx.Timeout`), exponential backoff with jitter, and circuit-breaker states on repeated `429`/timeout errors.

## 3. Data & Concurrency Integrity

- **Formula Injection Sanitization**: Any user-supplied string written to CSV exports or Google Sheets starting with `=`, `+`, `-`, `@`, `\t`, or `\r` must be prefixed with a single quote (`'`).
- **Write Serialization**: When mutating file-based stores, SQLite, or Google Sheets bridges, serialize writes with `asyncio.Lock()` and invalidate in-memory TTL caches immediately on write.
- **Timing-Safe Comparisons**: Use `hmac.compare_digest()` for all API key, webhook, and HMAC signature verifications.

## 4. API, CORS & Upload Hardening

- **Strict CORS**: Never use `allow_origins=["*"]` together with `allow_credentials=True`. Drive allowed origins from `settings.cors_origins` in `config.py`.
- **Upload Validation**: Enforce max file size (`content-length` check) and strict MIME/extension allowlists before parsing user uploads.
- **Security Headers**: Attach `X-Content-Type-Options: nosniff` and `X-Frame-Options: DENY` in `middleware.py`.
