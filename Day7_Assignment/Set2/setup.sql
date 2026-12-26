DROP DATABASE IF EXISTS bank_loans;
CREATE DATABASE bank_loans;
USE bank_loans;

CREATE TABLE branches (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_name VARCHAR(60) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    loan_type VARCHAR(30) NOT NULL,
    principal_amount DECIMAL(14,2) NOT NULL,
    overdue_instalments INT NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
) ENGINE=InnoDB;

CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT NOT NULL,
    paid_date DATE NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
) ENGINE=InnoDB;

CREATE TABLE guarantors (
    guarantor_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT NOT NULL,
    guarantor_customer_id INT NOT NULL,
    relation VARCHAR(30) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
    FOREIGN KEY (guarantor_customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

INSERT INTO branches (branch_name, city) VALUES
('MG Road', 'Bengaluru'),
('Anna Nagar', 'Chennai'),
('Bandra', 'Mumbai'),
('Park Street', 'Kolkata');

INSERT INTO customers (customer_name, city) VALUES
('Aarav Patel', 'Bengaluru'),
('Diya Menon', 'Chennai'),
('Vikram Rao', 'Mumbai'),
('Ananya Sen', 'Bengaluru'),
('Kabir Joshi', 'Chennai'),
('Neha Kapoor', 'Mumbai');

INSERT INTO loans (customer_id, branch_id, loan_type, principal_amount, overdue_instalments, status) VALUES
(1, 1, 'HOME', 500000.00, 0, 'ACTIVE'),
(1, 2, 'CAR', 150000.00, 4, 'ACTIVE'),
(2, 2, 'PERSONAL', 80000.00, 0, 'ACTIVE'),
(3, 3, 'HOME', 900000.00, 5, 'ACTIVE'),
(4, 1, 'BUSINESS', 350000.00, 2, 'ACTIVE'),
(5, 2, 'CAR', 120000.00, 4, 'ACTIVE'),
(3, 1, 'PERSONAL', 100000.00, 0, 'ACTIVE');

INSERT INTO repayments (loan_id, paid_date, amount) VALUES
(1, '2026-12-10', 25000.00),
(2, '2026-08-15', 10000.00),
(3, '2026-11-28', 8000.00),
(4, '2026-09-01', 30000.00),
(5, '2026-12-15', 20000.00),
(6, '2026-07-20', 7000.00),
(7, '2026-12-05', 12000.00);

INSERT INTO guarantors (loan_id, guarantor_customer_id, relation) VALUES
(1, 2, 'Friend'),
(2, 6, 'Sibling'),
(4, 1, 'Business Partner'),
(5, 3, 'Friend'),
(6, 6, 'Spouse');

SELECT 'branches' AS table_name, COUNT(*) AS row_count FROM branches
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'loans', COUNT(*) FROM loans
UNION ALL
SELECT 'repayments', COUNT(*) FROM repayments
UNION ALL
SELECT 'guarantors', COUNT(*) FROM guarantors;

/*
output
+------------+-----------+
| table_name | row_count |
+------------+-----------+
| branches   |         4 |
| customers  |         6 |
| loans      |         7 |
| repayments |         7 |
| guarantors |         5 |
+------------+-----------+

this file creates the bank loans database with branches, customers, loans, repayments, and guarantors.
it includes a branch with no loans, overdue loans, and guarantors who also hold their own loans.
the final query prints row counts for all five tables to verify sample data setup.
*/
