# Set 1 – Retail Sales Reporting

## Files
- [`setup.sql`](./setup.sql) – Creates `retail_sales` with `customers`, `products`, `orders`, `order_items`, and `payments`.
- [`reports.sql`](./reports.sql) – Contains all 8 reporting queries plus the `NULL` aggregate demonstration.

## Expected Results Summary

| Query | Purpose | Functions / Joins Used | Key Verified Output |
|---|---|---|---|
| Q1 | Top-5 products by revenue | `UPPER`, `ROUND`, `SUM`, `INNER JOIN` | `BLUETOOTH SPEAKER` (12500.00), `LAPTOP BAG` (9000.00), `RUNNING SHOES` (8400.00), `MIXER GRINDER` (6400.00), `COTTON SHIRT` (6000.00) |
| Q2 | Month-wise sales | `DATE_FORMAT`, `ROUND`, `SUM`, `GROUP BY` | `2026-10`: 12400.00, `2026-11`: 19900.00, `2026-12`: 10800.00 |
| Q3 | Customers with more than 3 orders | `COUNT`, `GROUP BY`, `HAVING` | `Aarav Mehta` (Bengaluru) – `4` orders |
| Q4 | Average basket value per city | Subquery, `ROUND`, `AVG`, `GROUP BY` | `Mumbai`: 10700.00, `Bengaluru`: 4720.00, `Chennai`: 4400.00 |
| Q5 | Orders without payment | `LEFT JOIN`, `CONCAT`, `DATEDIFF`, `IS NULL` | Order `7` (`Sneha Iyer`, 46 days unpaid), Order `4` (`Aarav Mehta`, 22 days unpaid) |
| Q6 | Customers with no orders | `LEFT JOIN`, `IS NULL` | `6` – `Nisha Roy` (`Mumbai`) |
| Q7 | Product-category revenue share (%) | `SUM`, `ROUND`, scalar subquery | `Electronics`: 22300.00 (51.74%), `Clothing`: 14400.00 (33.41%), `Home`: 6400.00 (14.85%) |
| Q8 | Day with highest sales | `SUM`, `ORDER BY DESC LIMIT 1` | `2026-11-08` – `16700.00` |

*Reference date used for `DATEDIFF` in Q5: `2026-12-24`.*

## `NULL` Behaviour in Aggregates (`orders.discount`)

| Metric | Result | Explanation |
|---|---:|---|
| `COUNT(*)` | `8` | Counts all rows in `orders`, including rows where `discount` is `NULL`. |
| `COUNT(discount)` | `5` | Skips the 3 rows where `discount` is `NULL`. |
| `SUM(discount)` | `1000.00` | Adds only the 5 non-null discounts (`100+200+150+300+250`). |
| `AVG(discount)` | `200.00` | Divides `1000.00` by `5` non-null rows (ignores `NULL`). |
| `AVG(COALESCE(discount, 0))` | `125.00` | Replaces `NULL` with `0` and divides `1000.00` by all `8` rows. |

## `WHERE` vs `HAVING` (Using Q3)
- `WHERE` filters **individual rows before grouping** and cannot use aggregate functions like `COUNT(*)`. For example, `WHERE city = 'Bengaluru'` would filter customer rows before counting orders.
- `HAVING` filters **grouped results after `GROUP BY`**. In Q3, `HAVING COUNT(o.order_id) > 3` keeps only customers whose total order count exceeds 3 (`Aarav Mehta` with `4` orders).

```text
this readme documents all eight retail sales queries and their verified mysql results.
it explains how null values change count, sum, and avg using the orders discount column.
it also explains the difference between where and having using the customer orders query.
```
