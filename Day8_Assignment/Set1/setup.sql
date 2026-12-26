DROP DATABASE IF EXISTS bank_transfer;
CREATE DATABASE bank_transfer;
USE bank_transfer;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    holder_name VARCHAR(80) NOT NULL,
    status VARCHAR(15) NOT NULL DEFAULT 'ACTIVE',
    balance DECIMAL(14,2) NOT NULL,
    CHECK (balance >= 0.00),
    CHECK (status IN ('ACTIVE', 'FROZEN'))
) ENGINE=InnoDB;

CREATE TABLE transactions (
    tx_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    tx_date DATE NOT NULL,
    tx_type VARCHAR(15) NOT NULL,
    amount DECIMAL(14,2) NOT NULL,
    balance_after DECIMAL(14,2) NOT NULL,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

INSERT INTO accounts (holder_name, status, balance) VALUES
('Aarav Patel', 'ACTIVE', 50000.00),
('Diya Menon', 'ACTIVE', 20000.00),
('Vikram Rao', 'FROZEN', 15000.00);

INSERT INTO transactions (account_id, tx_date, tx_type, amount, balance_after) VALUES
(1, '2026-12-01', 'DEPOSIT', 10000.00, 45000.00),
(1, '2026-12-05', 'DEBIT', 3000.00, 42000.00),
(1, '2026-12-10', 'CREDIT', 8000.00, 50000.00),
(2, '2026-12-02', 'DEPOSIT', 5000.00, 20000.00);

SELECT * FROM accounts;

/*
output
+------------+-------------+--------+----------+
| account_id | holder_name | status | balance  |
+------------+-------------+--------+----------+
|          1 | Aarav Patel | ACTIVE | 50000.00 |
|          2 | Diya Menon  | ACTIVE | 20000.00 |
|          3 | Vikram Rao  | FROZEN | 15000.00 |
+------------+-------------+--------+----------+

this file creates the bank transfer database with accounts and transactions using innodb.
it adds check rules so balances never go negative and account status stays valid.
it inserts three sample accounts and four december transactions for testing transfers.
*/
