# EASY NOTE

A universal notes, ledger and reminder app for farmers, tractor owners, shopkeepers, wholesalers, traders, teachers, schools and home users.

## Customer app
- Personal notes and records by category: farming/crop sales, tractor and machinery rent, shop/customer dues, wholesale/trade, student tests, attendance, teacher salary, home reminders and other.
- Optional person/contact, details and amount.
- Reminder by date/time or a number of days later.
- Android local notification scheduling through Capacitor Local Notifications.
- Manual WhatsApp reminder sharing when a contact number is saved.

## Important limitations
- Current records are stored locally on the device. Secure accounts, cloud backup and multi-device sync are not implemented yet.
- Local notifications are on-device reminders. The app cannot automatically send SMS or WhatsApp messages to another person; those services require the user's manual action or separately approved integrations.
- No Firebase, paid APIs, payment gateway or billing-required services are included.

## Build
GitHub Actions builds Customer and Admin debug APKs in parallel. Customer uses capacitor.config.json. Admin copies capacitor.admin.config.json over the standard config inside its isolated job before building.


## Subscription QR
The subscription payment QR is intentionally not embedded yet. Add the owner's QR image after it is supplied. Payment report sharing uses a payment mobile number and/or UPI ID; ordinary information reports do not include payment details.

## Current prototype limits
The customer app stores records locally on the device. The admin APK is a UI prototype and does not yet authenticate an owner or receive live customer/subscription/referral data. Debug APKs are for testing, not production distribution.

## Database status
- The Cloudflare D1 database `easy-note-live` now contains the initial application schema: users, subscriptions, referral commissions, payout requests, customer records, reminders, customer settings, admin sessions, admin audit logs, payment events, referral events and data-export jobs.
- The matching SQL is maintained in `backend/schema.sql`.
- The `easy-note-api` Cloudflare Worker is deployed with the D1 `DB` binding and workers.dev endpoint. Customer registration/login/logout is wired to its authentication endpoints in the app source. Existing local-only profiles are not automatically migrated. The customer app also has a private referral tab: each account receives a unique code, can share its referral code, and can see its own registered referrals. A public invite URL is deferred until the app has a stable public download/web address. Registration records the referrer and a `registered` event; commission, payout and subscription-verification workflows are not active.
- Customer notes/records and reminders are still stored locally in the app; the new API routes exist, but record sync is not yet connected to the UI. The Admin panel still has no live customer/payment/referral data or secure owner login. Do not treat a payment reference as verified payment.
- No Firebase dependency has been added.
