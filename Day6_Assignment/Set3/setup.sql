DROP DATABASE IF EXISTS telecom_billing;
CREATE DATABASE telecom_billing;
USE telecom_billing;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(50) NOT NULL UNIQUE,
    monthly_fee DECIMAL(8,2) NOT NULL,
    data_limit_mb INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    circle VARCHAR(30) NOT NULL,
    plan_id INT NOT NULL,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
) ENGINE=InnoDB;

CREATE TABLE call_records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    record_date DATE NOT NULL,
    call_minutes INT NOT NULL,
    data_used_mb INT NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(10) NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;

INSERT INTO plans (plan_name, monthly_fee, data_limit_mb) VALUES
('Basic 299', 299.00, 10000),
('Smart 499', 499.00, 25000),
('Ultra 799', 799.00, 60000);

INSERT INTO subscribers (subscriber_name, phone, circle, plan_id) VALUES
('Aarav Rao', '9800000001', 'South', 1),
('Diya Menon', '9800000002', 'South', 2),
('Rohan Verma', '9800000003', 'North', 3),
('Sneha Iyer', '9800000004', 'South', 2),
('Kabir Joshi', '9800000005', 'North', 1),
('Ananya Sen', '9800000006', 'West', 3),
('Vikram Patel', '9800000007', 'West', 2),
('Nisha Roy', '9800000008', 'West', 1),
('Karan Mehta', '9800000009', 'North', 2),
('Pooja Nair', '9800000010', 'South', 3),
('Dev Sharma', '9800000011', 'North', 1),
('Maya Das', '9800000012', 'West', 2);

INSERT INTO call_records (subscriber_id, record_date, call_minutes, data_used_mb) VALUES
(1, '2026-11-05', 180, 12500),
(2, '2026-11-08', 240, 22000),
(3, '2026-11-10', 310, 65000),
(4, '2026-11-12', 200, 28000),
(5, '2026-11-14', 150, 8500),
(6, '2026-11-16', 400, 58000),
(7, '2026-11-18', 220, 24000),
(8, '2026-11-20', 130, 7200),
(9, '2026-11-22', 260, 26500),
(10, '2026-11-25', 350, 52000),
(3, '2026-12-02', 190, 10000),
(6, '2026-12-04', 120, 6000);

INSERT INTO invoices (subscriber_id, invoice_date, due_date, amount, payment_status) VALUES
(1, '2026-10-01', '2026-10-15', 349.00, 'PAID'),
(2, '2026-10-01', '2026-10-15', 499.00, 'PAID'),
(3, '2026-10-01', '2026-10-15', 899.00, 'PAID'),
(4, '2026-11-01', '2026-11-15', 599.00, 'UNPAID'),
(5, '2026-11-01', '2026-11-15', 299.00, 'PAID'),
(6, '2026-11-01', '2026-11-15', 799.00, 'UNPAID'),
(7, '2026-11-01', '2026-11-15', 499.00, 'PAID'),
(8, '2026-12-01', '2026-12-15', 299.00, 'PAID'),
(9, '2026-12-01', '2026-12-15', 549.00, 'PAID'),
(10, '2026-12-01', '2026-12-15', 799.00, 'PAID'),
(11, '2026-12-01', '2026-12-28', 299.00, 'UNPAID'),
(12, '2026-12-01', '2026-12-28', 499.00, 'PAID');

SELECT 'plans' AS table_name, COUNT(*) AS row_count FROM plans
UNION ALL
SELECT 'subscribers', COUNT(*) FROM subscribers
UNION ALL
SELECT 'call_records', COUNT(*) FROM call_records
UNION ALL
SELECT 'invoices', COUNT(*) FROM invoices;

/*
output
+--------------+-----------+
| table_name   | row_count |
+--------------+-----------+
| plans        |         3 |
| subscribers  |        12 |
| call_records |        12 |
| invoices     |        12 |
+--------------+-----------+

this file creates the telecom billing database with plans, subscribers, call_records, and invoices.
it loads twelve subscribers across three circles including two subscribers with no usage rows.
the final query prints row counts for all four tables to confirm the seeded records.
*/
