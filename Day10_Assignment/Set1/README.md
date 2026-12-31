# Set 1 – Retail Price Change Audit

## Files
- [`setup.sql`](./setup.sql) – Creates `retail_price_audit` (`product_price`, `price_audit`).
- [`triggers.sql`](./triggers.sql) – Creates `trg_before_price_update` and `trg_after_price_update` and queries `information_schema.TRIGGERS`.
- [`test_evidence.sql`](./test_evidence.sql) – Tests single-row and multi-row valid and invalid updates.

## 1. Row-Level Trigger Behaviour (Single vs Multi-Row Evidence)
MySQL supports only **`FOR EACH ROW`** triggers (no statement-level triggers).
- **Single-row update** (`product_id = 1`, `800.00` → `850.00`): fired once and inserted 1 audit row (`audit_id = 1`).
- **Multi-row update** (`Electronics`, `+100.00`): updated 3 products, fired **3 separate times**, and inserted 3 audit rows (`audit_id = 2, 3, 4`).
- **Failing updates** (`400.00` on product 1 and `-500.00` on `Electronics`): both failed with `ERROR 1644 (45000): Selling price cannot be below cost price`. InnoDB rolled back the failing multi-row update completely, leaving all prices and `total_audit_rows = 4` unchanged.

## 2. Two Risks of Triggers & When Application Code Is Better
1. **Hidden logic:** Developers reading a simple `UPDATE product_price` in code cannot immediately see that it validates costs or writes to `price_audit`, making bugs harder to trace and unit-test.
2. **Cascading effects:** One trigger writing to another table can fire more triggers unexpectedly, creating slow updates, deadlocks, or hard-to-debug loops.
- **When application code is better:** Sending emails/webhooks, calling external APIs, or enforcing role-dependent workflows (such as manager override for clearance sales below cost) belongs in the Java service layer rather than inside a database trigger.

## 3. Listing Triggers from `information_schema`
```sql
SELECT TRIGGER_NAME, EVENT_MANIPULATION, ACTION_TIMING, EVENT_OBJECT_TABLE
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'retail_price_audit'
ORDER BY TRIGGER_NAME;
```
Verified output: `trg_after_price_update` (`AFTER UPDATE`) and `trg_before_price_update` (`BEFORE UPDATE`) on `product_price`.

```text
this readme explains row level trigger firing across single row and multi row price updates.
it highlights hidden logic and cascading effects as two risks and notes when java code fits better.
it also shows the information_schema.triggers query and verified error 1644 rollback evidence.
```
