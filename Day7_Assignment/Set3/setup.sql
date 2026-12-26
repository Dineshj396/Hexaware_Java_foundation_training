DROP DATABASE IF EXISTS retail_returns;
CREATE DATABASE retail_returns;
USE retail_returns;

CREATE TABLE stores (
    store_id INT PRIMARY KEY AUTO_INCREMENT,
    store_name VARCHAR(60) NOT NULL UNIQUE,
    region VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(80) NOT NULL,
    store_id INT NOT NULL,
    manager_id INT NULL,
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(40) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    store_id INT NOT NULL,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    sale_date DATE NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    sale_id INT NOT NULL,
    return_date DATE NOT NULL,
    reason VARCHAR(100) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id)
) ENGINE=InnoDB;

CREATE TABLE refunds (
    refund_id INT PRIMARY KEY AUTO_INCREMENT,
    return_id INT NULL,
    refund_date DATE NOT NULL,
    refund_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (return_id) REFERENCES returns(return_id)
) ENGINE=InnoDB;

INSERT INTO stores (store_name, region) VALUES
('Indiranagar Mart', 'South'),
('Adyar Superstore', 'South'),
('Bandra Outlet', 'West'),
('Koregaon Store', 'West');

INSERT INTO employees (emp_name, store_id, manager_id) VALUES
('Rohan Kulkarni', 1, NULL),
('Priya Iyer', 1, 1),
('Arjun Nair', 2, 1),
('Sneha Desai', 3, NULL),
('Karan Mehta', 4, 4);

INSERT INTO customers (customer_name, city) VALUES
('Aarav Shah', 'Bengaluru'),
('Diya Menon', 'Chennai'),
('Vikram Rao', 'Mumbai'),
('Ananya Sen', 'Pune'),
('Kabir Joshi', 'Bengaluru');

INSERT INTO products (product_name, category, unit_price) VALUES
('Wireless Headphones', 'Electronics', 2500.00),
('Cotton Jacket', 'Apparel', 1800.00),
('Electric Kettle', 'Home', 1200.00),
('Running Shoes', 'Footwear', 3000.00);

INSERT INTO sales (store_id, customer_id, product_id, sale_date, quantity) VALUES
(1, 1, 1, '2026-11-01', 1),
(1, 2, 1, '2026-11-02', 1),
(1, 3, 2, '2026-11-03', 1),
(1, 4, 3, '2026-11-04', 1),
(2, 2, 1, '2026-11-05', 1),
(2, 5, 2, '2026-11-06', 1),
(3, 3, 4, '2026-11-07', 1),
(3, 1, 2, '2026-11-08', 1),
(4, 4, 4, '2026-11-09', 1),
(4, 5, 3, '2026-11-10', 1),
(2, 1, 3, '2026-11-11', 1),
(3, 2, 3, '2026-11-12', 1);

INSERT INTO returns (sale_id, return_date, reason) VALUES
(1, '2026-11-10', 'Defective audio'),
(3, '2026-11-12', 'Size mismatch'),
(5, '2026-11-14', 'Battery issue'),
(7, '2026-11-15', 'Sole damage'),
(9, '2026-11-18', 'Wrong color'),
(6, '2026-11-20', 'Zipper broken');

INSERT INTO refunds (return_id, refund_date, refund_amount) VALUES
(1, '2026-11-12', 2500.00),
(3, '2026-11-15', 1800.00),
(4, '2026-11-18', 3000.00),
(5, '2026-11-20', 2200.00),
(NULL, '2026-11-21', 500.00);

SELECT 'stores' AS table_name, COUNT(*) AS row_count FROM stores
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'sales', COUNT(*) FROM sales
UNION ALL
SELECT 'returns', COUNT(*) FROM returns
UNION ALL
SELECT 'refunds', COUNT(*) FROM refunds;

/*
output
+------------+-----------+
| table_name | row_count |
+------------+-----------+
| stores     |         4 |
| employees  |         5 |
| customers  |         5 |
| products   |         4 |
| sales      |        12 |
| returns    |         6 |
| refunds    |         5 |
+------------+-----------+

this file creates the retail returns database with stores, employees, customers, products, sales, returns, and refunds.
it inserts one refund row with a null return_id to demonstrate the not in pitfall in reports.
the final query prints row counts for all seven tables to confirm sample data setup.
*/
