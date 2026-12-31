# Set 1 – Retail Order Fulfilment

## Files
- [`setup.sql`](./setup.sql) – Creates `retail_fulfilment` (`products`, `orders`, `order_lines`, `order_followups`).
- [`views.sql`](./views.sql) – Creates `vw_order_summary`, `vw_low_stock`, and updatable `vw_active_products` (`WITH CHECK OPTION`).
- [`procedures.sql`](./procedures.sql) – Defines `fn_order_total_with_tax` and `sp_place_order` (`IN`/`OUT`, transaction, exit handler, `SIGNAL`).
- [`cursor.sql`](./cursor.sql) – Cursor procedure `sp_followup_pending_cursor` vs set-based `INSERT ... SELECT`.

## 1. Stored Functions vs Stored Procedures

| Feature | Stored Function (`fn_order_total_with_tax`) | Stored Procedure (`sp_place_order`) |
|---|---|---|
| Return value | Returns exactly **one** scalar value (`DECIMAL(12,2)`). | Returns zero, one, or many values via `OUT`/`INOUT` or result sets. |
| Called inside `SELECT`? | Yes – used directly in `SELECT` column expressions. | No – invoked via `CALL sp_place_order(...)`. |
| Transaction control | Cannot run `COMMIT` / `ROLLBACK` directly. | Full `START TRANSACTION`, `COMMIT`, `ROLLBACK`, and handlers. |
| Best use | Pure calculations such as tax or discounts. | Multi-step business actions updating multiple tables safely. |

## 2. Cursor vs Set-Based Comparison

| Aspect | Cursor (`sp_followup_pending_cursor`) | Set-Based (`INSERT ... SELECT`) |
|---|---|---|
| Execution style | Row-by-row `FETCH` loop with `NOT FOUND` handler. | Single bulk query planned by the MySQL optimizer. |
| Code length | Longer (declarations, handler, loop, open/close). | Short and easy to read. |
| Performance | Slower on large tables (one insert per loop step). | Much faster because it minimizes per-row overhead. |
| Verified output | Inserts follow-ups for orders `1` and `2`. | Inserts exact same follow-ups for orders `1` and `2`. |

## 3. Verified Error Evidence Seen by Caller
- **`WITH CHECK OPTION` violation (`views.sql`):** Inserting an `'INACTIVE'` product into `vw_active_products` fails with:
  `ERROR 1369 (HY000) at line 49: CHECK OPTION failed 'retail_fulfilment.vw_active_products'`
- **`SIGNAL SQLSTATE '45000'` (`procedures.sql`):** Calling `sp_place_order('Kabir Joshi', 2, 50, @fail_oid)` raises:
  `ERROR 1644 (45000) at line 81: Insufficient stock to place order` (exit handler rolls back; `Keyboard` stock remains `6`).

```text
this readme compares stored functions against stored procedures and cursor loops against set based sql.
it documents the check option error 1369 when inserting an inactive product into the view.
it also records the sqlstate 45000 error 1644 seen by callers on insufficient stock.
```
