-- ShopSphere: E-commerce analytics database (SQLite)
PRAGMA foreign_keys = ON;

CREATE TABLE categories (
    category_id        INTEGER PRIMARY KEY,
    name               TEXT NOT NULL UNIQUE,
    parent_category_id INTEGER REFERENCES categories(category_id)
);

CREATE TABLE suppliers (
    supplier_id    INTEGER PRIMARY KEY,
    name           TEXT NOT NULL,
    country        TEXT NOT NULL,
    lead_time_days INTEGER NOT NULL CHECK (lead_time_days > 0)
);

CREATE TABLE products (
    product_id  INTEGER PRIMARY KEY,
    sku         TEXT NOT NULL UNIQUE,
    name        TEXT NOT NULL,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    supplier_id INTEGER NOT NULL REFERENCES suppliers(supplier_id),
    unit_cost   REAL NOT NULL CHECK (unit_cost >= 0),
    list_price  REAL NOT NULL CHECK (list_price >= 0),
    created_at  TEXT NOT NULL,
    is_active   INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0,1))
);

CREATE TABLE customers (
    customer_id         INTEGER PRIMARY KEY,
    first_name          TEXT NOT NULL,
    last_name           TEXT NOT NULL,
    email               TEXT NOT NULL UNIQUE,
    gender              TEXT CHECK (gender IN ('F','M','O')),
    birth_date          TEXT,
    city                TEXT,
    state               TEXT,
    country             TEXT NOT NULL,
    signup_date         TEXT NOT NULL,
    acquisition_channel TEXT NOT NULL
        CHECK (acquisition_channel IN ('organic','paid_search','social','email','referral')),
    is_active           INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE promotions (
    promo_id     INTEGER PRIMARY KEY,
    code         TEXT NOT NULL UNIQUE,
    discount_pct REAL NOT NULL CHECK (discount_pct BETWEEN 0 AND 100),
    start_date   TEXT NOT NULL,
    end_date     TEXT NOT NULL
);

CREATE TABLE orders (
    order_id     INTEGER PRIMARY KEY,
    customer_id  INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date   TEXT NOT NULL,
    status       TEXT NOT NULL
        CHECK (status IN ('pending','shipped','delivered','cancelled','returned')),
    promo_id     INTEGER REFERENCES promotions(promo_id),
    shipping_fee REAL NOT NULL DEFAULT 0,
    total_amount REAL NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id    INTEGER NOT NULL REFERENCES products(product_id),
    quantity      INTEGER NOT NULL CHECK (quantity > 0),
    unit_price    REAL NOT NULL,
    discount_pct  REAL NOT NULL DEFAULT 0
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    order_id   INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    method     TEXT NOT NULL CHECK (method IN ('card','upi','paypal','cod','wallet')),
    amount     REAL NOT NULL,
    paid_at    TEXT,
    status     TEXT NOT NULL CHECK (status IN ('PAID','FAILED','REFUNDED'))
);

CREATE TABLE shipments (
    shipment_id  INTEGER PRIMARY KEY,
    order_id     INTEGER NOT NULL UNIQUE REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier      TEXT NOT NULL,
    shipped_at   TEXT NOT NULL,
    delivered_at TEXT
);

CREATE TABLE reviews (
    review_id   INTEGER PRIMARY KEY,
    product_id  INTEGER NOT NULL REFERENCES products(product_id),
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    rating      INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_date TEXT NOT NULL,
    title       TEXT,
    UNIQUE (product_id, customer_id)
);

CREATE TABLE inventory_movements (
    movement_id   INTEGER PRIMARY KEY,
    product_id    INTEGER NOT NULL REFERENCES products(product_id),
    movement_type TEXT NOT NULL CHECK (movement_type IN ('PURCHASE','SALE','RETURN','ADJUSTMENT')),
    quantity      INTEGER NOT NULL,      -- positive = stock in, negative = stock out
    movement_date TEXT NOT NULL,
    order_id      INTEGER
);

CREATE TABLE web_sessions (
    session_id     INTEGER PRIMARY KEY,
    customer_id    INTEGER REFERENCES customers(customer_id),  -- NULL = anonymous
    started_at     TEXT NOT NULL,
    device         TEXT NOT NULL CHECK (device IN ('mobile','desktop','tablet')),
    traffic_source TEXT NOT NULL
);

CREATE TABLE web_events (
    event_id   INTEGER PRIMARY KEY,
    session_id INTEGER NOT NULL REFERENCES web_sessions(session_id),
    event_type TEXT NOT NULL CHECK (event_type IN ('view','add_to_cart','checkout','purchase')),
    event_ts   TEXT NOT NULL,
    product_id INTEGER REFERENCES products(product_id)
);

CREATE TABLE price_history (
    history_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL,
    old_price  REAL NOT NULL,
    new_price  REAL NOT NULL,
    changed_at TEXT NOT NULL DEFAULT (datetime('now'))
);
