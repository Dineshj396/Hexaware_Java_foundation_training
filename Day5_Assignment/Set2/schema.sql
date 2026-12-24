DROP DATABASE IF EXISTS bank_accounts;
CREATE DATABASE bank_accounts;
USE bank_accounts;

CREATE TABLE branches (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_name VARCHAR(80) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE relationship_managers (
    rm_id INT PRIMARY KEY AUTO_INCREMENT,
    rm_name VARCHAR(80) NOT NULL,
    rm_email VARCHAR(100) NOT NULL UNIQUE,
    branch_id INT NOT NULL,
    CONSTRAINT fk_rm_branch FOREIGN KEY (branch_id)
        REFERENCES branches (branch_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    account_type VARCHAR(20) NOT NULL,
    branch_id INT NOT NULL,
    rm_id INT NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    opened_date DATE NOT NULL,
    CONSTRAINT chk_balance_non_neg CHECK (balance >= 0.00),
    CONSTRAINT chk_account_type CHECK (account_type IN ('SAVINGS', 'CURRENT', 'SALARY', 'FD')),
    CONSTRAINT fk_accounts_branch FOREIGN KEY (branch_id)
        REFERENCES branches (branch_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_accounts_rm FOREIGN KEY (rm_id)
        REFERENCES relationship_managers (rm_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE account_holders (
    account_id INT NOT NULL,
    customer_id INT NOT NULL,
    holder_role VARCHAR(20) NOT NULL DEFAULT 'PRIMARY',
    PRIMARY KEY (account_id, customer_id),
    CONSTRAINT chk_holder_role CHECK (holder_role IN ('PRIMARY', 'JOINT')),
    CONSTRAINT fk_ah_account FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_ah_customer FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

SHOW TABLES;

/*
output
+-------------------------+
| Tables_in_bank_accounts |
+-------------------------+
| account_holders         |
| accounts                |
| branches                |
| customers               |
| relationship_managers   |
+-------------------------+

this file creates the bank accounts database with five normalized innodb tables.
it uses auto_increment keys, unique account numbers, decimal money columns, and check rules.
it links customers and accounts through a composite primary key table for joint accounts.
*/
