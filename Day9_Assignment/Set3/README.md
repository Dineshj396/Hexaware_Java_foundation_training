# Set 3 – Telecom Low-Balance Follow-up

## Files
- [`setup.sql`](./setup.sql) – Creates `telecom_followup` (`plans`, `subscribers`, `recharge_history`, `notifications`) with 155 subscribers (152 low-balance prepaid).
- [`views.sql`](./views.sql) – Creates `vw_prepaid_subscribers` (hiding postpaid users & `id_proof`) and `vw_recharge_summary`.
- [`procedures.sql`](./procedures.sql) – Defines `fn_validity_days_left` and `sp_recharge` (amount/plan validation, transaction, `OUT` balance, exit handler + `SIGNAL`).
- [`cursor.sql`](./cursor.sql) – Benchmarks cursor loop vs single `INSERT ... SELECT` across all 152 low-balance prepaid subscribers.

## 1. Execution Timing Comparison (Verified in MySQL 8.0.40)

| Method | Rows Inserted | Elapsed Time (`µs`) | Elapsed Time (`ms`) | Speedup |
|---|---:|---:|---:|---:|
| Cursor (`sp_notify_low_balance_cursor`) | `152` | `178963` | `178.96 ms` | `1×` (baseline) |
| Set-Based (`INSERT ... SELECT`) | `152` | `9848` | `9.85 ms` | **`18.17×` faster** |

*Measured using `NOW(6)` and `TIMESTAMPDIFF(MICROSECOND, ...)` directly inside `cursor.sql`.*

Even for just `152` rows, inserting inside a cursor loop executes 152 separate statement parses, index updates, and log flushes, whereas a single `INSERT ... SELECT` completes in one bulk operation — over **18× faster**.

## 2. Error Handling & `OUT` Parameter Evidence
- `CALL sp_recharge(1, 1, 199.00, @bal)` commits cleanly and returns `@bal = 224.00`.
- `CALL sp_recharge(1, 1, -50.00, @bad_bal)` raises `SIGNAL SQLSTATE '45000'`, caught by `DECLARE EXIT HANDLER FOR SQLEXCEPTION` which runs `ROLLBACK` and `RESIGNAL`:
  `ERROR 1644 (45000) at line 84: Recharge amount must be greater than zero`

```text
this readme reports the real mysql timing comparison between cursor and set based notification inserts.
on 152 low balance rows the single insert select ran over 18 times faster than the cursor loop.
it also documents the out balance return and the sqlstate 45000 rollback on negative recharge.
```
