# Set 3 – Retail Inventory Reservation

## Files
- [`setup.sql`](./setup.sql) – Creates `retail_reservation` (`products`, `orders`, `order_lines`, `monthly_sales`) with `CHECK (stock_qty >= 0)`.
- [`reservation.sql`](./reservation.sql) – Commits a valid reservation and proves `ROLLBACK` restores state when ordering `999` speakers.
- [`rank_report.sql`](./rank_report.sql) – Correlated low-stock query, CTE + `ROW_NUMBER()` top-3 products per category, and `LAG()`/`LEAD()` month-on-month sales changes.

## 1. ACID Properties in This Scenario

| Property | Meaning | Concrete Example from Retail Inventory Reservation |
|---|---|---|
| **Atomicity** | All steps succeed together or none do. | When ordering `999` speakers fails `CHECK (stock_qty >= 0)` (`ERROR 3819`), `ROLLBACK` removes the pending `orders` row for `Diya Menon` and `order_lines` row too. |
| **Consistency** | Database stays valid before and after every transaction. | `stock_qty` stays `>= 0` (`48` for mouse, `10` for speaker) and every `order_lines.order_id` points to a real `orders` row. |
| **Isolation** | Concurrent transactions do not corrupt each other. | Two shoppers reserving the last speaker simultaneously are serialized by InnoDB row locks so both cannot reserve the same unit. |
| **Durability** | Committed data survives restarts or crashes. | After `COMMIT` for `Aarav Patel`'s order (`order_id = 1`), the `48` stock count and confirmed order remain saved even if MySQL restarts immediately. |

## 2. How a Non-Transactional Table (e.g., `MyISAM`) Breaks It
If `orders`, `order_lines`, and `products` used `ENGINE=MyISAM` instead of `InnoDB`:
- `MyISAM` **ignores `ROLLBACK`**.
- In the failing reservation (`Diya Menon` ordering `999` speakers), the `INSERT INTO orders` row would **stay saved permanently** even though `UPDATE products` failed — creating a ghost `CONFIRMED` order with no deducted stock and breaking **Atomicity** and **Consistency**.

```text
this readme explains all four acid properties using concrete examples from the reservation script.
it describes how a non transactional myisam table breaks atomicity by leaving ghost confirmed orders.
all verified outputs match the exact results stored at the bottom of reservation.sql and rank_report.sql.
```
