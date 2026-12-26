USE bank_transfer;

SELECT account_id, holder_name, status, balance FROM accounts ORDER BY account_id;

START TRANSACTION;
SELECT balance, status FROM accounts WHERE account_id = 1 FOR UPDATE;
SELECT status FROM accounts WHERE account_id = 2 FOR UPDATE;

UPDATE accounts SET balance = balance - 5000.00
WHERE account_id = 1 AND status = 'ACTIVE' AND balance >= 5000.00;

UPDATE accounts SET balance = balance + 5000.00
WHERE account_id = 2 AND status = 'ACTIVE';

INSERT INTO transactions (account_id, tx_date, tx_type, amount, balance_after)
VALUES (1, '2026-12-26', 'DEBIT', 5000.00, 45000.00);

INSERT INTO transactions (account_id, tx_date, tx_type, amount, balance_after)
VALUES (2, '2026-12-26', 'CREDIT', 5000.00, 25000.00);

COMMIT;

SELECT account_id, holder_name, status, balance FROM accounts ORDER BY account_id;

START TRANSACTION;
UPDATE accounts SET balance = balance - 2000.00 WHERE account_id = 1;
INSERT INTO transactions (account_id, tx_date, tx_type, amount, balance_after)
VALUES (999, '2026-12-26', 'CREDIT', 2000.00, 2000.00);
ROLLBACK;

SELECT account_id, holder_name, status, balance FROM accounts ORDER BY account_id;

START TRANSACTION;
UPDATE accounts SET balance = balance - 1000.00 WHERE account_id = 1;
UPDATE accounts SET balance = balance + 1000.00 WHERE account_id = 2;
INSERT INTO transactions (account_id, tx_date, tx_type, amount, balance_after)
VALUES (1, '2026-12-26', 'DEBIT', 1000.00, 44000.00);
INSERT INTO transactions (account_id, tx_date, tx_type, amount, balance_after)
VALUES (2, '2026-12-26', 'CREDIT', 1000.00, 26000.00);

SAVEPOINT sp_before_fee;
UPDATE accounts SET balance = balance - 50.00 WHERE account_id = 1;
INSERT INTO transactions (account_id, tx_date, tx_type, amount, balance_after)
VALUES (1, '2026-12-26', 'FEE', 50.00, 43950.00);
ROLLBACK TO SAVEPOINT sp_before_fee;
COMMIT;

SELECT account_id, holder_name, status, balance FROM accounts ORDER BY account_id;

/*
output
+------------+-------------+--------+----------+
| account_id | holder_name | status | balance  |
+------------+-------------+--------+----------+
|          1 | Aarav Patel | ACTIVE | 50000.00 |
|          2 | Diya Menon  | ACTIVE | 20000.00 |
|          3 | Vikram Rao  | FROZEN | 15000.00 |
+------------+-------------+--------+----------+
+----------+--------+
| balance  | status |
+----------+--------+
| 50000.00 | ACTIVE |
+----------+--------+
+--------+
| status |
+--------+
| ACTIVE |
+--------+
+------------+-------------+--------+----------+
| account_id | holder_name | status | balance  |
+------------+-------------+--------+----------+
|          1 | Aarav Patel | ACTIVE | 45000.00 |
|          2 | Diya Menon  | ACTIVE | 25000.00 |
|          3 | Vikram Rao  | FROZEN | 15000.00 |
+------------+-------------+--------+----------+
ERROR 1452 (23000) at line 27: Cannot add or update a child row: a foreign key constraint fails (`bank_transfer`.`transactions`, CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`account_id`))
+------------+-------------+--------+----------+
| account_id | holder_name | status | balance  |
+------------+-------------+--------+----------+
|          1 | Aarav Patel | ACTIVE | 45000.00 |
|          2 | Diya Menon  | ACTIVE | 25000.00 |
|          3 | Vikram Rao  | FROZEN | 15000.00 |
+------------+-------------+--------+----------+
+------------+-------------+--------+----------+
| account_id | holder_name | status | balance  |
+------------+-------------+--------+----------+
|          1 | Aarav Patel | ACTIVE | 44000.00 |
|          2 | Diya Menon  | ACTIVE | 26000.00 |
|          3 | Vikram Rao  | FROZEN | 15000.00 |
+------------+-------------+--------+----------+

this file runs a valid funds transfer transaction with row locking and status checks.
it forces a foreign key error after a debit and uses rollback to restore both balances.
it then uses a savepoint and rollback to savepoint to undo only the fee while keeping the transfer.
*/
