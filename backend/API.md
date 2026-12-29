# EASY NOTE API

Cloudflare Worker: `easy-note-api`
D1 binding: `DB` → `easy-note-live`
Base URL: `https://easy-note-api.choudharylumba51.workers.dev`

## Routes

- `GET /health` — service and database binding health.
- `POST /admin/register` — one-time Owner account creation; accepts only `choudharylumba51@gmail.com`, name, 10-digit mobile and password (8–128 chars). Registration never auto-logs in.
- `POST /admin/login` — Owner Gmail + password; creates a 30-day admin session.
- `POST /admin/logout` — revokes the current admin session.
- `GET /admin/overview` — admin-session protected customer, verified-plan, pending-payment, payout and referral counts. Only the allowlisted Owner can call it.
- `POST /auth/register` — JSON: `{name,mobile,password,referralCode?}`; password 8–128 chars, mobile 10 digits.
- `POST /auth/login` — JSON: `{mobile,password}`; returns an opaque bearer token (30-day session).
- `POST /auth/logout` — bearer token; revokes the current session.
- `GET /me` — bearer token; returns customer profile, QR/UPI setup status, five-day trial dates and access state.
- `POST /me/setup` — bearer token; saves UPI ID and QR PNG, and starts the five-day trial on the first successful setup.
- `GET /referrals` — bearer token; returns only the authenticated customer's referral code, total referrals, and each referred account's display name, registration date, and subscription state (`pending` or `successful`). It does not expose referred users' mobile numbers.
- Unexpected database/API failures are returned as a generic JSON 500 response; client network failures show a clear offline/retry message.
- `PUT /me` — bearer token; updates the authenticated customer's display name.
- `GET /records` — bearer token; lists only the authenticated user's records.
- `POST /records` — bearer token; creates a record with amount and paid amount in paise.
- `GET /sync` — bearer token; read-only restore of the signed-in customer's records, including after trial expiry.
- `POST /sync` — bearer token; owner-scoped upsert of customer records, allowed only while trial/subscription access is active.
- `PUT /records/:uuid` — bearer token; updates only a record owned by that user.
- `DELETE /records/:uuid` — bearer token; deletes only a record owned by that user.
- `GET /reminders` — bearer token; lists only that user's reminders.
- `POST /reminders` — bearer token; creates a reminder.

## Security notes

- Passwords are PBKDF2-SHA-256 hashed with a per-account random salt (210,000 iterations); plaintext passwords are never stored.
- Session tokens are random 256-bit values; only SHA-256 token hashes are stored in D1.
- Every record/reminder query is scoped to the authenticated user ID; client-supplied owner IDs are ignored.
- SQL statements use D1 prepared statements and bound parameters.
- API responses are marked `Cache-Control: no-store`.
- CORS currently allows cross-origin requests for the mobile app. Restrict origins if a browser-only public deployment is introduced.

## Important current boundary

The Worker is deployed and bound to D1. Customer registration/login/logout is connected from the Customer UI source. Existing local-only profiles are not automatically migrated, and customer records/reminders remain local until their sync endpoints are connected to the UI. Admin endpoints, owner bootstrap, payment verification, subscription enforcement and referral commission workflows are not implemented. Do not use this API as an admin or payment approval system.
