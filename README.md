# EASY NOTE

A universal notes, ledger and reminder app for farmers, tractor owners, shopkeepers, wholesalers, traders, teachers, schools and home users.

## Customer app
- Personal notes and records by category: farming/crop sales, tractor and machinery rent, shop/customer dues, wholesale/trade, student tests, attendance, teacher salary, home reminders and other.
- Optional person/contact, details and amount.
- Reminder by date/time or a number of days later.
- Android local notification scheduling through Capacitor Local Notifications.
- Manual WhatsApp reminder sharing when a contact number is saved.

## Important limitations
- Customer records remain cached locally and now sync through the authenticated Cloudflare Worker to the account's D1 database; records are scoped to the signed-in user. Offline edits stay on-device and can sync on reconnect or by using the manual sync control.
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
- Customer notes/records are connected to the authenticated `/sync` route and restore from the account on login, including read-only restore after trial expiry. Cloud deletes use reversible tombstones; offline edits remain local until the next sync. Reminder schedules remain device-local and are cancelled after trial expiry. The Admin app has a server-enforced Owner account restricted to `choudharylumba51@gmail.com`, separate Create Account/Login screens and a live overview-count endpoint. Subscription approval, detailed customer/payment/referral lists, payout processing and employee roles are still pending. Do not treat a payment reference as verified payment.
- Customer onboarding collects the customer's UPI ID and a QR image. Saving those details starts a one-time five-day trial. After expiry, the app remains readable but record creation, editing, deletion, report sharing, backup import and reminder creation are blocked unless a verified subscription with a valid end date exists.
- No Firebase dependency has been added.
