---
name: mailbrix-email-service
description: >-
  Use our own Mailbrix / Mailbridge HTTP-to-SMTP email relay service
  (located in /Users/amitkumardey/Workspace/Projects/mailbridge) for all
  transactional emails, OTPs, and notifications. Covers env config, HMAC-SHA256
  signing, async httpx client, and mocked unit tests.
---

# Mailbrix / Mailbridge Email Service

For any transactional email, OTP, verification link, or notification in a new project, **always use our own Mailbrix / Mailbridge HTTP-to-SMTP relay** (`mailbridge/` in this workspace) rather than third-party SaaS SDKs (SendGrid, Resend, SES, etc.).

## 1. Environment Variables (`.env.example`)

```bash
# Mailbrix / Mailbridge HTTP-to-SMTP Email Relay
MAILBRIDGE_URL=https://mailbridge-akdey.vercel.app
MAILBRIDGE_APP_ID=<your-app-id>         # e.g. "grip", "molat", or new app slug
MAILBRIDGE_API_KEY=<your-api-key>
MAILBRIDGE_SIGNING_SECRET=              # Optional HMAC-SHA256 signing secret
```

> Never hardcode keys or secrets. Load them via `pydantic-settings` in `backend/app/core/config.py`.

## 2. API Contract (`POST {MAILBRIDGE_URL}/send`)

### Headers
- `Content-Type`: `application/json`
- `X-API-Key`: `{MAILBRIDGE_API_KEY}`
- `X-App-Id`: `{MAILBRIDGE_APP_ID}`
- When `MAILBRIDGE_SIGNING_SECRET` is configured:
  - `X-Timestamp`: Unix epoch seconds (string)
  - `X-Nonce`: Unique UUIDv4 per request
  - `X-Signature`: `hex(HMAC-SHA256(secret, "{timestamp}.{nonce}.{raw_json_body}"))`

### Payload
```json
{
  "to_email": "user@example.com",
  "subject": "Verify your account",
  "html_content": "<p>...</p>",
  "text_content": "Plain text fallback",
  "from_name": "Optional Sender Name",
  "reply_to": "optional@example.com",
  "cc": [],
  "bcc": [],
  "attachments": []
}
```

> **HMAC Integrity**: Compute the signature over the exact raw JSON bytes (`json.dumps(payload, separators=(",", ":")).encode("utf-8")`) and send those exact `content=` bytes in `httpx.AsyncClient.post(...)`.

## 3. Backend Client (`backend/app/core/email.py`)

- Implement an async `MailbrixClient` using `httpx.AsyncClient` with explicit timeouts (e.g. `10.0s`).
- If `MAILBRIDGE_URL` or `MAILBRIDGE_API_KEY` is unset in local dev, fail gracefully or log a sanitized warning without crashing startup.
- Include the `editorial-creator-footer` HTML snippet at the bottom of every email template.

## 4. Testing Pattern

- Never send real emails in automated tests.
- Mock `httpx.AsyncClient` / `MockTransport` in `backend/tests/test_email.py` to assert:
  - `X-API-Key` and `X-App-Id` headers are present.
  - `X-Timestamp`, `X-Nonce`, and valid `X-Signature` are generated when `MAILBRIDGE_SIGNING_SECRET` is set.
  - Non-2xx responses raise a clean domain `EmailDeliveryError`.
