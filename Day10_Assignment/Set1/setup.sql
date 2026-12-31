DROP DATABASE IF EXISTS retail_price_audit;
CREATE DATABASE retail_price_audit;
USE retail_price_audit;

CREATE TABLE product_price (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(40) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL,
    selling_price DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE price_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    old_price DECIMAL(10,2) NOT NULL,
    new_price DECIMAL(10,2) NOT NULL,
    changed_by VARCHAR(80) NOT NULL,
    changed_at DATETIME NOT NULL
) ENGINE=InnoDB;

INSERT INTO product_price (product_name, category, cost_price, selling_price) VALUES
('Wireless Mouse', 'Electronics', 450.00, 800.00),
('Keyboard', 'Electronics', 900.00, 1500.00),
('USB Hub', 'Electronics', 300.00, 600.00),
('Cotton Shirt', 'Apparel', 650.00, 1200.00);

SELECT * FROM product_price ORDER BY product_id;

/*
output
+------------+----------------+-------------+------------+---------------+
| product_id | product_name   | category    | cost_price | selling_price |
+------------+----------------+-------------+------------+---------------+
|          1 | Wireless Mouse | Electronics |     450.00 |        800.00 |
|          2 | Keyboard       | Electronics |     900.00 |       1500.00 |
|          3 | USB Hub        | Electronics |     300.00 |        600.00 |
|          4 | Cotton Shirt   | Apparel     |     650.00 |       1200.00 |
+------------+----------------+-------------+------------+---------------+

this file creates the retail price audit database with product_price and price_audit tables.
it seeds four products with cost and selling prices using innodb for safe rollbacks.
the final query displays all seeded rows to verify the starting prices.
*/
