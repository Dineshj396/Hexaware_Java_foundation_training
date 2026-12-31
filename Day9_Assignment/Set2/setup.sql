DROP DATABASE IF EXISTS insurance_renewal;
CREATE DATABASE insurance_renewal;
USE insurance_renewal;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL,
    pan_number VARCHAR(20) NOT NULL,
    bank_account VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE policies (
    policy_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_no VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    product_name VARCHAR(60) NOT NULL,
    base_premium DECIMAL(10,2) NOT NULL,
    current_premium DECIMAL(10,2) NOT NULL,
    due_date DATE NOT NULL,
    has_claim INT NOT NULL DEFAULT 0,
    pending_claim INT NOT NULL DEFAULT 0,
    premium_paid VARCHAR(3) NOT NULL DEFAULT 'NO',
    status VARCHAR(15) NOT NULL DEFAULT 'ACTIVE',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE renewal_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    action_type VARCHAR(30) NOT NULL,
    note VARCHAR(120) NOT NULL,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;

INSERT INTO customers (customer_name, city, pan_number, bank_account) VALUES
('Aarav Patel', 'Bengaluru', 'ABCDE1234F', 'SBIN0001001'),
('Diya Menon', 'Chennai', 'FGHIJ5678K', 'HDFC0002002'),
('Rohan Verma', 'Mumbai', 'KLMNO9012P', 'ICIC0003003'),
('Sneha Iyer', 'Pune', 'PQRST3456Q', 'AXIS0004004'),
('Kabir Joshi', 'Delhi', 'UVWXY7890R', 'SBIN0005005');

INSERT INTO policies (policy_no, customer_id, product_name, base_premium, current_premium, due_date, has_claim, pending_claim, premium_paid, status) VALUES
('POL-101', 1, 'Health Shield', 20000.00, 20000.00, '2027-01-10', 0, 0, 'NO', 'ACTIVE'),
('POL-102', 2, 'Motor Guard', 15000.00, 15000.00, '2027-01-20', 1, 1, 'NO', 'ACTIVE'),
('POL-103', 3, 'Life Protect', 25000.00, 25000.00, '2026-12-01', 0, 0, 'NO', 'ACTIVE'),
('POL-104', 4, 'Home Safe', 12000.00, 12000.00, '2026-12-10', 0, 0, 'NO', 'ACTIVE'),
('POL-105', 5, 'Health Shield', 18000.00, 18000.00, '2027-03-15', 0, 0, 'YES', 'ACTIVE');

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'policies', COUNT(*) FROM policies;

/*
output
+------------+-----------+
| table_name | row_count |
+------------+-----------+
| customers  |         5 |
| policies   |         5 |
+------------+-----------+

this file creates the insurance renewal database with customers, policies, and renewal_audit tables.
it includes sensitive customer fields so the view can safely hide pan and bank account details.
it inserts five sample policies covering due, pending claim, lapsed, and already paid cases.
*/
