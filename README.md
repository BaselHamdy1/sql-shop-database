# Shop DB — Simple E-Commerce Database

A beginner SQL project that models a simple shopping system using MySQL. Covers table creation with primary/foreign keys, data insertion, and common queries including JOINs, aggregations, and updates.

---

## Database Design

The database consists of 4 tables:

### `customers`
Stores customer information. Each customer has a unique `customer_id` (PK) generated automatically, along with their name and city.

### `product`
Stores product catalog. Each product has a unique `product_id` (PK), a name, category, and price stored as `DECIMAL(10,2)` to handle currency values accurately.

### `orders`
Stores order headers — when an order was placed and by whom. Links to `customers` via `customer_id` (FK). Each order gets a unique `order_id` (PK).

### `order_items`
Junction table that breaks each order into individual product lines. Uses a **composite primary key** `(order_id, product_id)` instead of a surrogate key — this naturally prevents the same product from appearing twice in the same order. Links to both `orders` and `product` via foreign keys.

### Relationship diagram

```
customers ──< orders ──< order_items >── product
```

- One customer can have many orders
- One order can have many items
- Each item references one product

---

## Queries Covered

| # | Query | Concepts |
|---|---|---|
| 1 | Show all customers | `SELECT *` |
| 2 | Show all products | `SELECT *` |
| 3 | Orders with customer names | `INNER JOIN` |
| 4 | Order details with product names & quantities | `INNER JOIN` |
| 5 | Total amount spent per customer | `JOIN`, `SUM`, `GROUP BY` |
| 6 | Distinct customer cities | `DISTINCT` |
| 7 | Products never ordered | `LEFT JOIN`, `IS NULL` |
| 8 | Update Phone price to 8500 | `UPDATE`, `WHERE` |

---

## How to Run

```sql
SOURCE Shop_db.sql;
```

Or run it manually step by step in any MySQL client (MySQL Workbench, DBeaver, etc.).

---

## Sample Data

**Customers**
| customer_id | name | city |
|---|---|---|
| 1 | Ali | Cairo |
| 2 | Sara | Giza |
| 3 | Omar | Alex |

**Products**
| product_id | product_name | category | price |
|---|---|---|---|
| 1 | Laptop | Electronics | 15000 |
| 2 | Phone | Electronics | 8500 |
| 3 | Shoes | Fashion | 1200 |
| 4 | Bag | Fashion | 700 |

**Orders**
| order_id | customer | order_date |
|---|---|---|
| 1 | Ali | 2024-01-10 |
| 2 | Sara | 2024-02-15 |
| 3 | Omar | 2024-03-01 |

---

## Tools

- MySQL 8+
- MySQL Workbench / any SQL client
