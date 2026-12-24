DROP DATABASE IF EXISTS insurance_reporting;
CREATE DATABASE insurance_reporting;
USE insurance_reporting;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE agents (
    agent_id INT PRIMARY KEY AUTO_INCREMENT,
    agent_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE policies (
    policy_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_number VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    agent_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
) ENGINE=InnoDB;

CREATE TABLE premiums (
    premium_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    paid_date DATE NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;

CREATE TABLE claims (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    claim_date DATE NOT NULL,
    claim_amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;

CREATE TABLE policy_statuses (
    status_name VARCHAR(20) PRIMARY KEY
) ENGINE=InnoDB;

INSERT INTO policy_statuses (status_name) VALUES
('ACTIVE'),
('EXPIRED');

INSERT INTO customers (customer_name, dob, city) VALUES
('Rajesh Kumar', '1999-05-10', 'Bengaluru'),
('Ananya Sharma', '1988-03-22', 'Mumbai'),
('Vikram Rao', '1972-11-15', 'Chennai'),
('Priya Menon', '1995-07-08', 'Kochi'),
('Suresh Patel', '1982-01-30', 'Ahmedabad'),
('Kavita Das', '1968-09-14', 'Kolkata');

INSERT INTO products (product_name, category) VALUES
('Health Shield', 'Health'),
('Motor Guard', 'Motor'),
('Life Protect', 'Life'),
('Home Safe', 'Home');

INSERT INTO agents (agent_name, region) VALUES
('Arjun Nair', 'South'),
('Meera Iyer', 'West'),
('Karan Verma', 'North'),
('Sneha Roy', 'East'),
('Dev Joshi', 'West'),
('Pooja Sen', 'East');

INSERT INTO policies (policy_number, customer_id, product_id, agent_id, start_date, end_date, status) VALUES
('POL20260001', 1, 1, 1, '2026-01-05', '2027-01-05', 'ACTIVE'),
('POL20260002', 1, 3, 2, '2026-10-10', '2027-10-10', 'ACTIVE'),
('POL20260003', 2, 2, 3, '2026-01-12', '2027-01-12', 'ACTIVE'),
('POL20260004', 2, 1, 1, '2026-10-20', '2027-10-20', 'ACTIVE'),
('POL20260005', 3, 4, 4, '2026-11-05', '2027-11-05', 'ACTIVE'),
('POL20260006', 4, 2, 5, '2026-11-18', '2027-11-18', 'ACTIVE'),
('POL20260007', 5, 3, 2, '2026-12-01', '2027-12-01', 'ACTIVE'),
('POL20260008', 6, 1, 6, '2025-10-01', '2026-10-01', 'EXPIRED');

INSERT INTO premiums (policy_id, paid_date, amount) VALUES
(1, '2026-01-05', 18000.00),
(2, '2026-10-10', 25000.00),
(3, '2026-01-12', 12000.00),
(4, '2026-10-20', 22000.00),
(5, '2026-11-05', 15000.00),
(6, '2026-11-18', 10000.00),
(7, '2026-12-01', 30000.00),
(8, '2025-10-01', 20000.00);

INSERT INTO claims (policy_id, claim_date, claim_amount) VALUES
(1, '2026-06-15', 25000.00),
(4, '2026-11-25', 18000.00),
(3, '2026-08-10', 10000.00),
(6, '2026-12-05', 6000.00),
(7, '2026-12-10', 5000.00);

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'agents', COUNT(*) FROM agents
UNION ALL
SELECT 'policies', COUNT(*) FROM policies
UNION ALL
SELECT 'premiums', COUNT(*) FROM premiums
UNION ALL
SELECT 'claims', COUNT(*) FROM claims;

/*
output
+------------+-----------+
| table_name | row_count |
+------------+-----------+
| customers  |         6 |
| products   |         4 |
| agents     |         6 |
| policies   |         8 |
| premiums   |         8 |
| claims     |         5 |
+------------+-----------+

this file creates the insurance reporting database with policies, customers, products, agents, premiums, and claims.
it also adds a small policy_statuses lookup table for demonstrating a cross join matrix.
the final query prints row counts for every core table to verify sample data setup.
*/
