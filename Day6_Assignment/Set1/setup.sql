DROP DATABASE IF EXISTS retail_sales;
CREATE DATABASE retail_sales;
USE retail_sales;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    joined_date DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    discount DECIMAL(10,2) NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL UNIQUE,
    paid_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
) ENGINE=InnoDB;

INSERT INTO customers (customer_name, city, joined_date) VALUES
('Aarav Mehta', 'Bengaluru', '2026-01-10'),
('Diya Nair', 'Chennai', '2026-02-15'),
('Rohan Verma', 'Mumbai', '2026-03-20'),
('Sneha Iyer', 'Bengaluru', '2026-04-05'),
('Kabir Das', 'Chennai', '2026-05-12'),
('Nisha Roy', 'Mumbai', '2026-06-18');

INSERT INTO products (product_name, category, unit_price) VALUES
('Laptop Bag', 'Electronics', 1500.00),
('Bluetooth Speaker', 'Electronics', 2500.00),
('Wireless Mouse', 'Electronics', 800.00),
('Mixer Grinder', 'Home', 3200.00),
('Cotton Shirt', 'Clothing', 1200.00),
('Running Shoes', 'Clothing', 2800.00);

INSERT INTO orders (customer_id, order_date, discount) VALUES
(1, '2026-10-05', 100.00),
(1, '2026-10-20', NULL),
(1, '2026-11-12', 200.00),
(1, '2026-12-02', NULL),
(2, '2026-10-15', 150.00),
(3, '2026-11-08', 300.00),
(4, '2026-11-08', NULL),
(5, '2026-12-10', 250.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 1500.00),
(1, 3, 1, 800.00),
(2, 2, 2, 2500.00),
(3, 4, 1, 3200.00),
(4, 6, 2, 2800.00),
(5, 5, 3, 1200.00),
(6, 2, 3, 2500.00),
(6, 4, 1, 3200.00),
(7, 1, 4, 1500.00),
(8, 6, 1, 2800.00),
(8, 5, 2, 1200.00);

INSERT INTO payments (order_id, paid_date, amount) VALUES
(1, '2026-10-06', 3700.00),
(2, '2026-10-22', 5000.00),
(3, '2026-11-14', 3000.00),
(5, '2026-10-16', 3450.00),
(6, '2026-11-10', 10400.00),
(8, '2026-12-11', 4950.00);

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;

/*
output
+-------------+-----------+
| table_name  | row_count |
+-------------+-----------+
| customers   |         6 |
| products    |         6 |
| orders      |         8 |
| order_items |        11 |
| payments    |         6 |
+-------------+-----------+

this file creates the retail sales database with customers, products, orders, items, and payments.
it loads sample rows including null discounts, unpaid orders, and a customer with no orders.
the final query prints each table row count to verify all seed data loaded cleanly.
*/
