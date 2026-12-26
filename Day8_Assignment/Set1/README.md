# Set 1 – Bank Funds Transfer

## Files
- [`setup.sql`](./setup.sql) – Creates `bank_transfer` (`accounts`, `transactions`) with `CHECK` constraints on InnoDB.
- [`transfer.sql`](./transfer.sql) – Runs a valid transfer, a failing transfer rolled back cleanly, and a `SAVEPOINT` fee rollback.
- [`statement_cte.sql`](./statement_cte.sql) – Monthly bank statement using a CTE, `ROW_NUMBER()`, and `LAG()`.

## 1. Rollback & Savepoint Evidence (Verified in MySQL)

| Step | Action | `account_id = 1` (`Aarav`) | `account_id = 2` (`Diya`) | Result |
|---|---|---:|---:|---|
| Start | Initial balances | `50000.00` | `20000.00` | Both `ACTIVE` |
| Tx 1 (`COMMIT`) | Transfer `5000.00` from `1` to `2` | `45000.00` | `25000.00` | Both debit & credit committed |
| Tx 2 (`ROLLBACK`) | Debit `2000.00`, then insert `account_id = 999` (`ERROR 1452`) | `45000.00` | `25000.00` | Full rollback kept balances unchanged |
| Tx 3 (`SAVEPOINT`) | Transfer `1000.00`, savepoint `sp_before_fee`, deduct `50.00` fee, `ROLLBACK TO sp_before_fee`, `COMMIT` | `44000.00` | `26000.00` | Transfer kept; `50.00` fee undone |

## 2. `autocommit` & Two-Session Isolation Level Experiment (InnoDB)
- **`autocommit = 1` (MySQL default):** Every single `UPDATE`/`INSERT` commits permanently right away, so a crash or error after a debit cannot be rolled back. Using `START TRANSACTION` disables autocommit until `COMMIT` or `ROLLBACK`.
- **Two-session test:** Session A opens a transaction and reads `account_id = 1` twice with a 2-second gap; Session B updates `balance = balance + 100.00` and commits after 1 second.

| Isolation Level | Session A Read 1 | Session B Update | Session A Read 2 (Same Tx) | Observation |
|---|---:|---|---:|---|
| `READ COMMITTED` | `44100.00` | `+100.00` (committed) | `44200.00` | **Non-repeatable read:** Sees Session B's newly committed balance mid-transaction. |
| `REPEATABLE READ` (default) | `44200.00` | `+100.00` (committed) | `44200.00` | **Consistent snapshot:** Sees the exact same balance until Session A commits. |

```text
this readme summarizes the valid transfer, rollback error evidence, and savepoint fee undo in set 1.
it explains autocommit and compares read committed versus repeatable read using real two session runs.
read committed showed a changed balance mid transaction while repeatable read kept one snapshot.
```
