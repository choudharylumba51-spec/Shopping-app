# Shopping-app

Reusable multi-shop shopping app: one customer app/codebase can be configured for different merchants.

## Cloudflare backend
- Worker: https://shopping-customer-api.choudharylumba51.workers.dev
- D1: shopping-customer-db (APAC)
- No payment gateway or payment collection endpoints.

## API
Public: GET /health, GET /api/catalogs?shop_id=..., GET /api/products?shop_id=..., POST /api/orders.
Owner: POST /api/owner/register {email,password,shop_name}; POST /api/owner/login {email,password}; GET /api/owner/me.
Owner management (Bearer token): POST /api/owner/catalogs; POST /api/owner/products (price_paise is integer paise); GET /api/owner/orders?shop_id=...; PATCH /api/owner/orders/<id> {status}.

## Security
- Owner passwords: PBKDF2-SHA-256, 120,000 iterations, random per-account salt.
- Signed bearer tokens expire after 7 days.
- Owner endpoints verify shop ownership.
- Checkout prices are read from the database, not trusted from the app.
- Stock is checked and decremented server-side; order writes use D1 batch.
- Public product/catalog responses advertise a 60-second shared cache.
- Request bodies and key fields are bounded.
- Guest checkout; no customer password/payment details collected.

## Remaining production hardening
Email verification, password reset, notification delivery, image upload storage, request rate limiting/abuse protection, stronger checkout transaction assertions, allowed-origin restriction, and end-to-end tests require additional setup/testing. Cloudflare Free has finite daily limits.
