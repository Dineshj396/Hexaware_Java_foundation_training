USE bank_accounts;

DROP TABLE IF EXISTS tx_test;
CREATE TABLE tx_test (
    id INT PRIMARY KEY AUTO_INCREMENT,
    note VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

INSERT INTO tx_test (note) VALUES ('first'), ('second'), ('third');

START TRANSACTION;
DELETE FROM tx_test;
SELECT COUNT(*) AS count_after_delete_before_rollback FROM tx_test;
ROLLBACK;
SELECT COUNT(*) AS count_after_rollback FROM tx_test;

DELETE FROM tx_test;
INSERT INTO tx_test (note) VALUES ('after delete');
SELECT id, note FROM tx_test;

TRUNCATE TABLE tx_test;
INSERT INTO tx_test (note) VALUES ('after truncate');
SELECT id, note FROM tx_test;

DROP TABLE tx_test;
SHOW TABLES LIKE 'tx_test';

INSERT INTO customers (customer_name, address, phone)
VALUES ('Riya Bose', '10 Salt Lake, Kolkata', '9000100009');

UPDATE accounts
SET balance = balance + 10000.00
WHERE account_number = 'ACC1003';

DELETE FROM customers WHERE phone = '9000100009';

SELECT account_number, account_type, balance, opened_date
FROM accounts
WHERE opened_date BETWEEN '2026-10-01' AND '2026-12-31'
  AND balance > 50000.00
  AND account_type IN ('SAVINGS', 'CURRENT', 'FD')
  AND (account_number LIKE 'ACC10%' OR account_type = 'SALARY')
ORDER BY balance DESC;

ALTER TABLE customers
ADD COLUMN kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING';

DESCRIBE customers;

RENAME TABLE relationship_managers TO branch_managers;

SHOW TABLES;

ALTER TABLE accounts
DROP CHECK chk_balance_non_neg;

SHOW CREATE TABLE accounts;

/*
output
+------------------------------------+
| count_after_delete_before_rollback |
+------------------------------------+
|                                  0 |
+------------------------------------+
+----------------------+
| count_after_rollback |
+----------------------+
|                    3 |
+----------------------+
+----+--------------+
| id | note         |
+----+--------------+
|  4 | after delete |
+----+--------------+
+----+----------------+
| id | note           |
+----+----------------+
|  1 | after truncate |
+----+----------------+
+----------------+--------------+-----------+-------------+
| account_number | account_type | balance   | opened_date |
+----------------+--------------+-----------+-------------+
| ACC1004        | FD           | 250000.75 | 2026-10-28  |
| ACC1008        | FD           | 180000.00 | 2026-12-10  |
| ACC1002        | CURRENT      | 150000.00 | 2026-11-02  |
| ACC1006        | CURRENT      |  95000.25 | 2026-12-05  |
| ACC1001        | SAVINGS      |  85000.50 | 2026-10-15  |
+----------------+--------------+-----------+-------------+
+---------------+--------------+------+-----+---------+----------------+
| Field         | Type         | Null | Key | Default | Extra          |
+---------------+--------------+------+-----+---------+----------------+
| customer_id   | int          | NO   | PRI | NULL    | auto_increment |
| customer_name | varchar(100) | NO   |     | NULL    |                |
| address       | varchar(200) | NO   |     | NULL    |                |
| phone         | varchar(15)  | NO   | UNI | NULL    |                |
| kyc_status    | varchar(20)  | NO   |     | PENDING |                |
+---------------+--------------+------+-----+---------+----------------+
+-------------------------+
| Tables_in_bank_accounts |
+-------------------------+
| account_holders         |
| accounts                |
| branch_managers         |
| branches                |
| customers               |
+-------------------------+
+----------+------------------------------------------------------------------------+
| Table    | Create Table                                                           |
+----------+------------------------------------------------------------------------+
| accounts | CREATE TABLE `accounts` (
  `account_id` int NOT NULL AUTO_INCREMENT,
  `account_number` varchar(20) NOT NULL,
  `account_type` varchar(20) NOT NULL,
  `branch_id` int NOT NULL,
  `rm_id` int NOT NULL,
  `balance` decimal(15,2) NOT NULL DEFAULT '0.00',
  `opened_date` date NOT NULL,
  PRIMARY KEY (`account_id`),
  UNIQUE KEY `account_number` (`account_number`),
  KEY `fk_accounts_branch` (`branch_id`),
  KEY `fk_accounts_rm` (`rm_id`),
  CONSTRAINT `fk_accounts_branch` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_accounts_rm` FOREIGN KEY (`rm_id`) REFERENCES `branch_managers` (`rm_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_account_type` CHECK ((`account_type` in (_utf8mb4'SAVINGS',_utf8mb4'CURRENT',_utf8mb4'SALARY',_utf8mb4'FD')))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci |
+----------+------------------------------------------------------------------------+

this file tests delete, truncate, and drop on a temp table to show rollback and auto_increment behavior.
it runs insert, update, delete, and a filter query using and, or, in, between, and like.
it finishes by adding kyc_status, renaming relationship_managers, and dropping the balance check rule.
*/
