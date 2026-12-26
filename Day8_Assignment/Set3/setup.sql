DROP DATABASE IF EXISTS retail_reservation;
CREATE DATABASE retail_reservation;
USE retail_reservation;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(40) NOT NULL,
    stock_qty INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CHECK (stock_qty >= 0)
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(80) NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'CONFIRMED'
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

CREATE TABLE monthly_sales (
    sales_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    sales_month VARCHAR(7) NOT NULL,
    sales_amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

INSERT INTO products (product_name, category, stock_qty, unit_price) VALUES
('Wireless Mouse', 'Electronics', 50, 800.00),
('Keyboard', 'Electronics', 18, 1500.00),
('Bluetooth Speaker', 'Electronics', 10, 2500.00),
('USB Hub', 'Electronics', 40, 600.00),
('Mixer Grinder', 'Home', 12, 3200.00),
('Electric Kettle', 'Home', 35, 1200.00),
('Table Lamp', 'Home', 8, 950.00),
('Steam Iron', 'Home', 28, 1800.00);

INSERT INTO monthly_sales (product_id, sales_month, sales_amount) VALUES
(1, '2026-10', 12000.00),
(1, '2026-11', 16000.00),
(1, '2026-12', 14000.00),
(2, '2026-10', 18000.00),
(2, '2026-11', 21000.00),
(2, '2026-12', 24000.00),
(3, '2026-10', 25000.00),
(3, '2026-11', 30000.00),
(3, '2026-12', 27500.00),
(4, '2026-10', 6000.00),
(4, '2026-11', 7200.00),
(4, '2026-12', 6600.00),
(5, '2026-10', 32000.00),
(5, '2026-11', 28800.00),
(5, '2026-12', 35200.00),
(6, '2026-10', 14400.00),
(6, '2026-11', 18000.00),
(6, '2026-12', 16800.00),
(7, '2026-10', 7600.00),
(7, '2026-11', 9500.00),
(7, '2026-12', 8550.00),
(8, '2026-10', 19800.00),
(8, '2026-11', 21600.00),
(8, '2026-12', 25200.00);

SELECT 'products' AS table_name, COUNT(*) AS row_count FROM products
UNION ALL
SELECT 'monthly_sales', COUNT(*) FROM monthly_sales;

/*
output
+---------------+-----------+
| table_name    | row_count |
+---------------+-----------+
| products      |         8 |
| monthly_sales |        24 |
+---------------+-----------+

this file creates the retail reservation database with products, orders, order_lines, and monthly_sales.
it uses a check rule so product stock quantity can never become negative.
it inserts eight products across two categories and three months of sales for each product.
*/
