-- Auto Generated

CREATE TABLE raw.categories (
    category_id INTEGER,
    category_name TEXT
);

CREATE TABLE raw.customers (
    customer_id INTEGER,
    city TEXT,
    signup_date TEXT
);

CREATE TABLE raw.employees (
    employee_id INTEGER,
    store_id INTEGER,
    salary INTEGER
);

CREATE TABLE raw.order_items (
    order_item_id INTEGER,
    order_id INTEGER,
    product_id INTEGER,
    qty INTEGER,
    price INTEGER
);

CREATE TABLE raw.orders (
    order_id INTEGER,
    customer_id INTEGER,
    store_id INTEGER,
    order_date TEXT,
    promotion_id INTEGER
);

CREATE TABLE raw.payments (
    payment_id INTEGER,
    order_id INTEGER,
    amount INTEGER
);

CREATE TABLE raw.products (
    product_id INTEGER,
    category_id INTEGER,
    supplier_id INTEGER,
    price INTEGER
);

CREATE TABLE raw.promotions (
    promotion_id INTEGER,
    discount INTEGER
);

CREATE TABLE raw.returns (
    return_id INTEGER,
    order_item_id INTEGER,
    refund INTEGER
);

CREATE TABLE raw.shipments (
    shipment_id INTEGER,
    order_id INTEGER,
    status TEXT
);

CREATE TABLE raw.stores (
    store_id INTEGER,
    city TEXT
);

CREATE TABLE raw.suppliers (
    supplier_id INTEGER,
    country TEXT
);

