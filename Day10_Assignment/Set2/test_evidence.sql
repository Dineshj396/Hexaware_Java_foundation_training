USE bank_balance_guard;

INSERT INTO account_transaction (account_id, txn_date, txn_type, amount)
VALUES (1, '2026-12-30', 'CREDIT', 1500.00);

UPDATE account_transaction
SET amount = 1800.00
WHERE txn_id = 1;

DELETE FROM account_transaction
WHERE txn_id = 1;

SELECT account_id, holder_name, balance, last_txn_date
FROM accounts
WHERE account_id = 1;

SELECT audit_id, txn_id, action_type, old_amount, new_amount
FROM txn_audit
ORDER BY audit_id;

START TRANSACTION;
UPDATE accounts
SET balance = balance - 1000.00;
ROLLBACK;

SELECT account_id, holder_name, account_type, balance
FROM accounts
ORDER BY account_id;

/*
output
+------------+-------------+---------+---------------+
| account_id | holder_name | balance | last_txn_date |
+------------+-------------+---------+---------------+
|          1 | Aarav Patel | 5000.00 | 2026-12-30    |
+------------+-------------+---------+---------------+
+----------+--------+-------------+------------+------------+
| audit_id | txn_id | action_type | old_amount | new_amount |
+----------+--------+-------------+------------+------------+
|        1 |      1 | INSERT      |       NULL |    1500.00 |
|        2 |      1 | UPDATE      |    1500.00 |    1800.00 |
|        3 |      1 | DELETE      |    1800.00 |       NULL |
+----------+--------+-------------+------------+------------+
ERROR 1644 (45000) at line 22: Savings account balance cannot be negative
+------------+-------------+--------------+---------+
| account_id | holder_name | account_type | balance |
+------------+-------------+--------------+---------+
|          1 | Aarav Patel | SAVINGS      | 5000.00 |
|          2 | Diya Menon  | SAVINGS      | 4000.00 |
|          3 | Rohan Verma | SAVINGS      |  500.00 |
|          4 | Sneha Iyer  | CURRENT      | 2000.00 |
|          5 | Kabir Joshi | SAVINGS      | 8000.00 |
+------------+-------------+--------------+---------+

this file inserts, updates, and deletes a transaction to verify all three audit triggers and last_txn_date.
it then runs a batch update on all five accounts inside a transaction where rohan violates the rule.
the error rolls back the entire batch so all five account balances stay unchanged.
*/
