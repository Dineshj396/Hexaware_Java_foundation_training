DROP DATABASE IF EXISTS retail_fulfilment;
CREATE DATABASE retail_fulfilment;
USE retail_fulfilment;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(40) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL,
    selling_price DECIMAL(10,2) NOT NULL,
    supplier_name VARCHAR(80) NOT NULL,
    stock_qty INT NOT NULL,
    reorder_level INT NOT NULL DEFAULT 10,
    status VARCHAR(15) NOT NULL DEFAULT 'ACTIVE',
    CHECK (stock_qty >= 0)
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(80) NOT NULL,
    order_date DATE NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    order_status VARCHAR(20) NOT NULL DEFAULT 'PENDING'
) ENGINE=InnoDB;

CREATE TABLE order_lines (
    line_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    line_total DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE order_followups (
    followup_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    method VARCHAR(20) NOT NULL,
    note VARCHAR(120) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
) ENGINE=InnoDB;

INSERT INTO products (product_name, category, cost_price, selling_price, supplier_name, stock_qty, reorder_level, status) VALUES
('Wireless Mouse', 'Electronics', 450.00, 800.00, 'Apex Traders', 25, 10, 'ACTIVE'),
('Keyboard', 'Electronics', 900.00, 1500.00, 'Metro Supplies', 6, 10, 'ACTIVE'),
('USB Hub', 'Electronics', 300.00, 600.00, 'Prime Goods', 4, 8, 'ACTIVE'),
('Cotton Shirt', 'Apparel', 650.00, 1200.00, 'Global Mart', 30, 12, 'ACTIVE'),
('Old Charger', 'Electronics', 150.00, 250.00, 'Sunrise Corp', 0, 5, 'INACTIVE');

INSERT INTO orders (customer_name, order_date, subtotal, order_status) VALUES
('Aarav Patel', '2026-12-20', 1600.00, 'PENDING'),
('Diya Menon', '2026-12-24', 1500.00, 'PENDING'),
('Rohan Verma', '2026-12-29', 1200.00, 'PENDING'),
('Sneha Iyer', '2026-12-22', 2400.00, 'SHIPPED');

INSERT INTO order_lines (order_id, product_id, quantity, line_total) VALUES
(1, 1, 2, 1600.00),
(2, 2, 1, 1500.00),
(3, 4, 1, 1200.00),
(4, 4, 2, 2400.00);

SELECT 'products' AS table_name, COUNT(*) AS row_count FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_lines', COUNT(*) FROM order_lines;

/*
output
+-------------+-----------+
| table_name  | row_count |
+-------------+-----------+
| products    |         5 |
| orders      |         4 |
| order_lines |         4 |
+-------------+-----------+

this file creates the retail fulfilment database with products, orders, order_lines, and order_followups.
it includes cost price and supplier columns so views can hide sensitive business data.
the final query prints row counts for the three core tables to verify setup.
*/
