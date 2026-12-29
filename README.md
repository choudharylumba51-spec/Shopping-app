# EASY SHOP

A fresh EASY SHOP project. The previous Shopping-app contents were cleared; the Cricket repository was not changed.

## Planned modules
- Shopkeeper workspace: customers, inventory, sales, dues, transactions, reports and SAVE vault.
- Referral companion app: each referrer sees only their own referred accounts, verified subscriptions and payable balance.
- Admin console: global referral lookup, subscription verification and payout approval.

## Referral integrity rules
- A referral is attributed once to a newly registered account.
- Only an independently verified active subscription creates commission eligibility.
- Subscription amount, plan, referral owner and payment verification are stored server-side; dashboard totals are calculated from these records, not client-submitted numbers.
- Payout requests are pending until an admin reviews the referrer ID, eligible referrals, amount and submitted UPI QR. Admin marks paid only after making the transfer.
- Referrers cannot see other referrers' accounts. Admin-only data requires server-side role checks.

## Build
GitHub Actions builds the Customer APK and the separate Admin APK in parallel as two independent jobs. Customer app uses capacitor.config.json; Admin app uses capacitor.admin.config.json and its own app ID. Share APKs only after the matching artifact is produced and verified.

## Free-service constraint
No Firebase, paid telephony, payment gateway or billing-required service is included. Cloudflare D1/Workers may be used within free-plan limits; any limit or billing requirement must be disclosed before enabling it.
