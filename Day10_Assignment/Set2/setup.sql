DROP DATABASE IF EXISTS bank_balance_guard;
CREATE DATABASE bank_balance_guard;
USE bank_balance_guard;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    holder_name VARCHAR(80) NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(14,2) NOT NULL,
    last_txn_date DATE NULL
) ENGINE=InnoDB;

CREATE TABLE account_transaction (
    txn_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    txn_date DATE NOT NULL,
    txn_type VARCHAR(15) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE txn_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    txn_id INT NOT NULL,
    action_type VARCHAR(15) NOT NULL,
    old_amount DECIMAL(12,2) NULL,
    new_amount DECIMAL(12,2) NULL,
    changed_at DATETIME NOT NULL
) ENGINE=InnoDB;

INSERT INTO accounts (holder_name, account_type, balance, last_txn_date) VALUES
('Aarav Patel', 'SAVINGS', 5000.00, NULL),
('Diya Menon', 'SAVINGS', 4000.00, NULL),
('Rohan Verma', 'SAVINGS', 500.00, NULL),
('Sneha Iyer', 'CURRENT', 2000.00, NULL),
('Kabir Joshi', 'SAVINGS', 8000.00, NULL);

SELECT * FROM accounts ORDER BY account_id;

/*
output
+------------+-------------+--------------+---------+---------------+
| account_id | holder_name | account_type | balance | last_txn_date |
+------------+-------------+--------------+---------+---------------+
|          1 | Aarav Patel | SAVINGS      | 5000.00 | NULL          |
|          2 | Diya Menon  | SAVINGS      | 4000.00 | NULL          |
|          3 | Rohan Verma | SAVINGS      |  500.00 | NULL          |
|          4 | Sneha Iyer  | CURRENT      | 2000.00 | NULL          |
|          5 | Kabir Joshi | SAVINGS      | 8000.00 | NULL          |
+------------+-------------+--------------+---------+---------------+

this file creates the bank balance guard database with accounts, account_transaction, and txn_audit tables.
it seeds five accounts including one savings account with 500.00 for batch failure testing.
the final query prints all seeded accounts before running trigger tests.
*/
