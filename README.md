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
- Important: the tables are deployed, but the Customer and Admin apps are not yet connected to a secure API. The customer app still saves records locally, and the Admin panel still has no live customer/payment/referral data. Do not treat local signup or a payment reference as verified account/payment authentication.
- No Firebase dependency has been added.
