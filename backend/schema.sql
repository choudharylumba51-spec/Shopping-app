PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS owner_accounts(id TEXT PRIMARY KEY,email TEXT NOT NULL UNIQUE,password_hash TEXT NOT NULL,password_salt TEXT NOT NULL,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS shops(id TEXT PRIMARY KEY,name TEXT,owner_email TEXT,phone TEXT,address TEXT,active INTEGER NOT NULL DEFAULT 0,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,owner_id TEXT);
CREATE TABLE IF NOT EXISTS catalogs(id TEXT PRIMARY KEY,shop_id TEXT NOT NULL,title TEXT NOT NULL,description TEXT,active INTEGER NOT NULL DEFAULT 1,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(shop_id) REFERENCES shops(id));
CREATE TABLE IF NOT EXISTS products(id TEXT PRIMARY KEY,shop_id TEXT NOT NULL,catalog_id TEXT,name TEXT NOT NULL,description TEXT,price_paise INTEGER NOT NULL DEFAULT 0,image_key TEXT,images_json TEXT NOT NULL DEFAULT '[]',discount_percent INTEGER NOT NULL DEFAULT 0,display_sections TEXT NOT NULL DEFAULT '["normal","explore"]',stock INTEGER NOT NULL DEFAULT 0,active INTEGER NOT NULL DEFAULT 1,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(shop_id) REFERENCES shops(id),FOREIGN KEY(catalog_id) REFERENCES catalogs(id));
CREATE TABLE IF NOT EXISTS customers(id TEXT PRIMARY KEY,email TEXT UNIQUE,phone TEXT,full_name TEXT,address TEXT,password_hash TEXT,password_salt TEXT,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS orders(id TEXT PRIMARY KEY,shop_id TEXT NOT NULL,customer_id TEXT,customer_name TEXT NOT NULL,phone TEXT NOT NULL,address TEXT NOT NULL,notes TEXT,status TEXT NOT NULL DEFAULT 'new',total_paise INTEGER NOT NULL DEFAULT 0,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(shop_id) REFERENCES shops(id));
CREATE TABLE IF NOT EXISTS order_items(id TEXT PRIMARY KEY,order_id TEXT NOT NULL,product_id TEXT NOT NULL,product_name TEXT NOT NULL,quantity INTEGER NOT NULL,unit_price_paise INTEGER NOT NULL,FOREIGN KEY(order_id) REFERENCES orders(id));
CREATE INDEX IF NOT EXISTS idx_products_shop_active_stock_created ON products(shop_id,active,stock,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_catalogs_shop_active_created ON catalogs(shop_id,active,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_orders_shop_created ON orders(shop_id,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_orders_shop_status_created ON orders(shop_id,status,created_at DESC);
CREATE INDEX IF NOT EXISTS idx_customers_email ON customers(email);
CREATE INDEX IF NOT EXISTS idx_shops_owner ON shops(owner_id);
CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items(order_id);
CREATE TRIGGER IF NOT EXISTS prevent_negative_stock BEFORE UPDATE OF stock ON products WHEN NEW.stock < 0 BEGIN SELECT RAISE(ABORT, 'insufficient_stock'); END;


CREATE TABLE IF NOT EXISTS customer_login_events(id TEXT PRIMARY KEY,customer_id TEXT NOT NULL,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(customer_id) REFERENCES customers(id));
CREATE INDEX IF NOT EXISTS idx_customer_login_customer ON customer_login_events(customer_id);
CREATE TABLE IF NOT EXISTS customer_visits(customer_id TEXT NOT NULL,shop_id TEXT NOT NULL,last_seen_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,PRIMARY KEY(customer_id,shop_id),FOREIGN KEY(customer_id) REFERENCES customers(id),FOREIGN KEY(shop_id) REFERENCES shops(id));
CREATE TABLE IF NOT EXISTS product_views(product_id TEXT NOT NULL,customer_id TEXT NOT NULL,view_count INTEGER NOT NULL DEFAULT 1,last_viewed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,PRIMARY KEY(product_id,customer_id),FOREIGN KEY(product_id) REFERENCES products(id),FOREIGN KEY(customer_id) REFERENCES customers(id));
CREATE TABLE IF NOT EXISTS product_likes(product_id TEXT NOT NULL,customer_id TEXT NOT NULL,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,PRIMARY KEY(product_id,customer_id),FOREIGN KEY(product_id) REFERENCES products(id),FOREIGN KEY(customer_id) REFERENCES customers(id));
CREATE INDEX IF NOT EXISTS idx_product_views_product ON product_views(product_id);
CREATE INDEX IF NOT EXISTS idx_product_likes_product ON product_likes(product_id);
