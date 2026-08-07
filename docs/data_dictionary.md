# Data Dictionary

## customers

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| customer_id | INT | PK | Unique customer identifier |
| city | STRING | | Customer city |
| signup_date | DATE | | Customer registration date |

---

## products

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| product_id | INT | PK | Product identifier |
| category_id | INT | FK | References categories.category_id |
| supplier_id | INT | FK | References suppliers.supplier_id |
| price | DECIMAL | | Product price |

---

## categories

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| category_id | INT | PK | Category identifier |
| category_name | STRING | | Category name |

---

## suppliers

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| supplier_id | INT | PK | Supplier identifier |
| country | STRING | | Supplier country |

---

## stores

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| store_id | INT | PK | Store identifier |
| city | STRING | | Store city |

---

## employees

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| employee_id | INT | PK | Employee identifier |
| store_id | INT | FK | References stores.store_id |
| salary | DECIMAL | | Employee salary |

---

## promotions

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| promotion_id | INT | PK | Promotion identifier |
| discount | INT | | Discount percentage |

---

## orders

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| order_id | INT | PK | Order identifier |
| customer_id | INT | FK | References customers.customer_id |
| store_id | INT | FK | References stores.store_id |
| order_date | DATE | | Order date |
| promotion_id | INT | FK | References promotions.promotion_id |

---

## order_items

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| order_item_id | INT | PK | Order item identifier |
| order_id | INT | FK | References orders.order_id |
| product_id | INT | FK | References products.product_id |
| qty | INT | | Quantity sold |
| price | DECIMAL | | Selling price |

---

## payments

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| payment_id | INT | PK | Payment identifier |
| order_id | INT | FK | References orders.order_id |
| amount | DECIMAL | | Payment amount |

---

## shipments

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| shipment_id | INT | PK | Shipment identifier |
| order_id | INT | FK | References orders.order_id |
| status | STRING | | Shipment status |

---

## returns

| Column | Type | Key | Description |
|---------|------|-----|-------------|
| return_id | INT | PK | Return identifier |
| order_item_id | INT | FK | References order_items.order_item_id |
| refund | DECIMAL | | Refund amount |