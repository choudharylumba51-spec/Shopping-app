# Shopping-app

A single reusable multi-shop shopping application. The same customer app can be configured for different shop owners by changing shop branding, catalog, products, and owner access.

## Backend foundation

- Cloudflare Worker API: `shopping-customer-api`
- D1 database: `shopping-customer-db` (APAC)
- Worker URL: https://shopping-customer-api.choudharylumba51.workers.dev
- Public catalog endpoints:
  - `GET /api/catalogs?shop_id=<shop-id>`
  - `GET /api/products?shop_id=<shop-id>`
- Health endpoint: `GET /health`
- Product and catalog responses are configured for a 60-second shared edge cache.
- D1 indexes are included in `backend/schema.sql`.

## Important implementation status

This is the backend foundation, not yet a production-ready ordering system. Authentication, owner authorization, order creation/management, input validation, abuse controls, and end-to-end API tests must be implemented before real customer data or live orders are enabled. Public catalog reads are the only application API routes currently deployed.

No payment gateway is included in the project.

## Free-tier planning

Cloudflare Free has usage limits; it is not unlimited. The current account's billing plan has not yet been independently verified because this connection does not have billing-read permission. No paid plan or payment method has been added or changed by this project work.

## Backend source

- Worker: `backend/src/index.js`
- D1 schema and indexes: `backend/schema.sql`
- Worker configuration: `backend/wrangler.jsonc`
