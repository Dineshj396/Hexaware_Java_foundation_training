# Set 2 – Bank Account Balance Guard

## Files
- [`setup.sql`](./setup.sql) – Creates `bank_balance_guard` (`accounts`, `account_transaction`, `txn_audit`).
- [`triggers.sql`](./triggers.sql) – Creates `trg_before_account_update` plus `AFTER INSERT`/`UPDATE`/`DELETE` triggers on `account_transaction`.
- [`test_evidence.sql`](./test_evidence.sql) – Tests full `INSERT`/`UPDATE`/`DELETE` audit logging, `last_txn_date`, and a 5-row batch update.

## 1. Five-Row Batch Update Result
- The batch statement `UPDATE accounts SET balance = balance - 1000.00;` attempts to debit all 5 accounts inside a transaction.
- Accounts `1`, `2`, `4`, and `5` would stay valid, but account `3` (`Rohan Verma`, `SAVINGS`, balance `500.00`) violates `trg_before_account_update` with:
  `ERROR 1644 (45000): Savings account balance cannot be negative`
- Because MySQL uses InnoDB statement atomicity (plus `ROLLBACK`), **none of the other 4 accounts are changed**. All 5 rows keep their original balances (`5000.00`, `4000.00`, `500.00`, `2000.00`, `8000.00`).

## 2. Why MySQL Has No `INSTEAD OF` Trigger
- MySQL does **not** implement `INSTEAD OF` triggers (unlike SQL Server/Oracle) because updatable views handle simple DML directly while complex view writes are meant to go through stored procedures or application code.
- **How `BEFORE` triggers and `CHECK` constraints cover the need:**
  - Use a **`BEFORE UPDATE`/`INSERT` trigger** with `SIGNAL SQLSTATE '45000'` for conditional business rules (such as rejecting negative balances only for `SAVINGS` while allowing overdrafts on `CURRENT` accounts) or modifying `NEW` column values before storage.
  - Use a **`CHECK` constraint** for simple row-level rules that always apply regardless of other tables.

## 3. Derived-Column Maintenance
`trg_after_txn_insert` automatically updates `accounts.last_txn_date = NEW.txn_date` whenever a transaction is inserted. Confirmed in `test_evidence.sql`: inserting a transaction on `'2026-12-30'` updated `Aarav Patel`'s `last_txn_date` from `NULL` to `2026-12-30`.

```text
this readme documents the five row batch update where one failing savings account rolled back all five.
it explains why mysql lacks instead of triggers and how before triggers and check rules cover validation.
it also confirms audit rows for insert, update, delete and automatic updates to last_txn_date.
```
