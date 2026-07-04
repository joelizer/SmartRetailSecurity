CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_name TEXT NOT NULL,
    phone_number TEXT
);

CREATE TABLE inventory (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    price REAL NOT NULL,
    shelf_location TEXT
);

CREATE TABLE picked_items (
    pick_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER REFERENCES customers(customer_id),
    product_id INTEGER REFERENCES inventory(product_id),
    quantity INTEGER NOT NULL,
    picked_time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE paid_items (
    payment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER REFERENCES customers(customer_id),
    product_id INTEGER REFERENCES inventory(product_id),
    quantity INTEGER NOT NULL,
    bill_number TEXT NOT NULL
);

CREATE TABLE alerts (
    alert_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER REFERENCES customers(customer_id),
    pick_id INTEGER REFERENCES picked_items(pick_id),
    alert_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status TEXT DEFAULT 'pending'
);