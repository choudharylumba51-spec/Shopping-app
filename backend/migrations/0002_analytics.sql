

CREATE TABLE IF NOT EXISTS customer_login_events(id TEXT PRIMARY KEY,customer_id TEXT NOT NULL,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(customer_id) REFERENCES customers(id));
CREATE INDEX IF NOT EXISTS idx_customer_login_customer ON customer_login_events(customer_id);
CREATE TABLE IF NOT EXISTS customer_visits(customer_id TEXT NOT NULL,shop_id TEXT NOT NULL,last_seen_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,PRIMARY KEY(customer_id,shop_id),FOREIGN KEY(customer_id) REFERENCES customers(id),FOREIGN KEY(shop_id) REFERENCES shops(id));
CREATE TABLE IF NOT EXISTS product_views(product_id TEXT NOT NULL,customer_id TEXT NOT NULL,view_count INTEGER NOT NULL DEFAULT 1,last_viewed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,PRIMARY KEY(product_id,customer_id),FOREIGN KEY(product_id) REFERENCES products(id),FOREIGN KEY(customer_id) REFERENCES customers(id));
CREATE TABLE IF NOT EXISTS product_likes(product_id TEXT NOT NULL,customer_id TEXT NOT NULL,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,PRIMARY KEY(product_id,customer_id),FOREIGN KEY(product_id) REFERENCES products(id),FOREIGN KEY(customer_id) REFERENCES customers(id));
CREATE INDEX IF NOT EXISTS idx_product_views_product ON product_views(product_id);
CREATE INDEX IF NOT EXISTS idx_product_likes_product ON product_likes(product_id);
