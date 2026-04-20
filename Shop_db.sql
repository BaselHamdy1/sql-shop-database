CREATE DATABASE shopdb; #creating out database
USE shopdb;
 
 -- Creating Table(customers, products, orders, order_items)
CREATE TABLE customers(
customer_id INT PRIMARY KEY auto_increment,
name VARCHAR(20) NOT NULL,
city VARCHAR(40) NOT NULL
);

CREATE TABLE product(
product_id INT PRIMARY KEY auto_increment,
product_name varchar(100) NOT NULL,
category VARCHAR(100),
price DECIMAL(10,2) NOT NULL 
);

CREATE TABLE orders(
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT NOT NULL,
order_date  DATE NOT NULL,
foreign key (customer_id) references customers(customer_id)
);

CREATE TABLE order_items(
order_id INT NOT NULL,
product_id INT NOT NULL,
quantity   INT NOT NULL,
primary key(order_id, product_id),
FOREIGN KEY (order_id)   REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES product(product_id)
);

-- Inserting values into customers
INSERT INTO customers (name, city) VALUES
('Ali', 'Cairo'), 
('Sara', 'Giza'), 
('Omar', 'Alex');

-- Inserting values into products
INSERT INTO product (product_name, category, price) VALUES 
('Laptop', 'Electronics', 15000),
('Phone', 'Electronics', 8000),
('Shoes', 'Fashion', 1200),
('Bag', 'Fashion', 700);

-- Inserting values into orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-01-10'),  # Ali order_id = 1
(2, '2024-02-15'),  # Sara order_id = 2
(3, '2024-03-01');  # Omar order_id = 3

-- Inserting values into order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  # Order 1: 1 Laptop
(1, 4, 2),  # Order 1: 2 Bags
(2, 2, 1),  # Order 2: 1 Phone
(3, 3, 3),  # Order 3: 3 Shoes
(3, 4, 1);  # Order 3: 1 Bag

-- check on insertions
TABLE customers;
TABLE product;
TABLE orders;
TABLE order_items;

# Show all customers. 
SELECT * FROM customers;

# Show all products
SELECT * FROM product;

# Show all orders with customer names. 
SELECT orders.order_id, customers.name, orders.order_date
FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id;

# Show all order details with product names and quantities.
SELECT order_items.order_id, product.product_id, product.product_name, order_items.quantity
FROM order_items
INNER JOIN product ON product.product_id = order_items.product_id;

# total spent by each customer
SELECT c.name, SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o      ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id   = oi.order_id
JOIN product p    ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name;

# distinct cities
SELECT DISTINCT city
FROM Customers;

# items never ordered
SELECT p.product_name
FROM product p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

# update phone price
UPDATE product
SET price = 8500
WHERE product_name = 'Phone';

TABLE product;