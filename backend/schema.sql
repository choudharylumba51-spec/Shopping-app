PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS users (id TEXT PRIMARY KEY, mobile TEXT NOT NULL UNIQUE, email TEXT, name TEXT NOT NULL, password_hash TEXT NOT NULL, role TEXT NOT NULL DEFAULT 'shopkeeper' CHECK(role IN ('shopkeeper','admin','referrer')), referral_code TEXT UNIQUE, referred_by TEXT REFERENCES users(id), created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS subscriptions (id TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id), plan_code TEXT NOT NULL CHECK(plan_code IN ('monthly','yearly')), amount_paise INTEGER NOT NULL CHECK(amount_paise > 0), payment_reference TEXT, status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','verified','rejected','expired')), verified_by TEXT REFERENCES users(id), verified_at TEXT, starts_at TEXT, ends_at TEXT, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS referral_commissions (id TEXT PRIMARY KEY, referrer_id TEXT NOT NULL REFERENCES users(id), referred_user_id TEXT NOT NULL UNIQUE REFERENCES users(id), subscription_id TEXT NOT NULL UNIQUE REFERENCES subscriptions(id), commission_paise INTEGER NOT NULL CHECK(commission_paise >= 0), status TEXT NOT NULL DEFAULT 'eligible' CHECK(status IN ('eligible','requested','paid','reversed')), created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS payout_requests (id TEXT PRIMARY KEY, referrer_id TEXT NOT NULL REFERENCES users(id), amount_paise INTEGER NOT NULL CHECK(amount_paise > 0), upi_qr_object_key TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','approved','paid','rejected')), admin_note TEXT, paid_reference TEXT, reviewed_by TEXT REFERENCES users(id), reviewed_at TEXT, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE INDEX IF NOT EXISTS idx_commission_referrer_status ON referral_commissions(referrer_id,status);
CREATE INDEX IF NOT EXISTS idx_subscription_status ON subscriptions(status);
CREATE INDEX IF NOT EXISTS idx_payout_status ON payout_requests(status);

-- Customer-owned notes and ledger records. The owner_id boundary is enforced by API queries.
CREATE TABLE IF NOT EXISTS records (
  id TEXT PRIMARY KEY,
  owner_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  category TEXT NOT NULL,
  title TEXT NOT NULL CHECK(length(title) BETWEEN 1 AND 120),
  contact_mobile TEXT,
  details TEXT NOT NULL DEFAULT '' CHECK(length(details) <= 2000),
  amount_paise INTEGER NOT NULL DEFAULT 0 CHECK(amount_paise >= 0),
  paid_paise INTEGER NOT NULL DEFAULT 0 CHECK(paid_paise >= 0 AND paid_paise <= amount_paise),
  is_due INTEGER NOT NULL DEFAULT 0 CHECK(is_due IN (0,1)),
  report_type TEXT NOT NULL DEFAULT 'info' CHECK(report_type IN ('info','payment')),
  extra_json TEXT NOT NULL DEFAULT '{}' CHECK(json_valid(extra_json)),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_records_owner_created ON records(owner_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_records_owner_category ON records(owner_id, category);
CREATE INDEX IF NOT EXISTS idx_records_owner_due ON records(owner_id, is_due);

CREATE TABLE IF NOT EXISTS reminders (
  id TEXT PRIMARY KEY,
  owner_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  record_id TEXT REFERENCES records(id) ON DELETE CASCADE,
  title TEXT NOT NULL CHECK(length(title) BETWEEN 1 AND 120),
  remind_at TEXT NOT NULL,
  repeat_mode TEXT NOT NULL DEFAULT 'none' CHECK(repeat_mode IN ('none','daily','weekly','monthly')),
  status TEXT NOT NULL DEFAULT 'active' CHECK(status IN ('active','completed','cancelled')),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_reminders_owner_time ON reminders(owner_id, status, remind_at);

CREATE TABLE IF NOT EXISTS customer_settings (
  user_id TEXT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  display_name TEXT NOT NULL,
  locale TEXT NOT NULL DEFAULT 'hi-IN',
  timezone TEXT NOT NULL DEFAULT 'Asia/Kolkata',
  upi_id TEXT,
  qr_image_data TEXT,
  trial_started_at TEXT,
  trial_ends_at TEXT,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS admin_sessions (
  id TEXT PRIMARY KEY,
  admin_user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token_hash TEXT NOT NULL UNIQUE,
  expires_at TEXT NOT NULL,
  revoked_at TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_admin_sessions_user_expiry ON admin_sessions(admin_user_id, expires_at);

CREATE TABLE IF NOT EXISTS admin_audit_logs (
  id TEXT PRIMARY KEY,
  admin_user_id TEXT NOT NULL REFERENCES users(id),
  action TEXT NOT NULL,
  target_user_id TEXT REFERENCES users(id),
  target_record_id TEXT,
  metadata_json TEXT NOT NULL DEFAULT '{}' CHECK(json_valid(metadata_json)),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_admin_audit_created ON admin_audit_logs(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_admin_audit_actor ON admin_audit_logs(admin_user_id, created_at DESC);

CREATE TABLE IF NOT EXISTS payment_events (
  id TEXT PRIMARY KEY,
  subscription_id TEXT NOT NULL REFERENCES subscriptions(id) ON DELETE CASCADE,
  event_type TEXT NOT NULL CHECK(event_type IN ('submitted','verified','rejected','expired')),
  payment_reference TEXT,
  actor_user_id TEXT REFERENCES users(id),
  note TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_payment_events_subscription ON payment_events(subscription_id, created_at DESC);

CREATE TABLE IF NOT EXISTS referral_events (
  id TEXT PRIMARY KEY,
  referrer_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  referred_user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  event_type TEXT NOT NULL CHECK(event_type IN ('link_opened','code_entered','registered','subscription_verified','commission_eligible','commission_paid')),
  metadata_json TEXT NOT NULL DEFAULT '{}' CHECK(json_valid(metadata_json)),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_referral_events_referrer ON referral_events(referrer_id, created_at DESC);

CREATE TABLE IF NOT EXISTS data_export_jobs (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'queued' CHECK(status IN ('queued','ready','failed','expired')),
  object_key TEXT,
  expires_at TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_data_export_user_created ON data_export_jobs(user_id, created_at DESC);

CREATE TABLE IF NOT EXISTS user_sessions (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token_hash TEXT NOT NULL UNIQUE,
  expires_at TEXT NOT NULL,
  revoked_at TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_user_sessions_user_expiry ON user_sessions(user_id, expires_at);
