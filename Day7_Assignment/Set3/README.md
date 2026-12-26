# Set 3 – Retail Returns and Refunds

## Files
- [`setup.sql`](./setup.sql) – Creates `retail_returns` with `stores`, `employees`, `customers`, `products`, `sales`, `returns`, and `refunds` (including one `NULL` `return_id` refund).
- [`advanced_reports.sql`](./advanced_reports.sql) – Runs all 10 queries including the `NOT IN` `NULL` pitfall, `NOT EXISTS` fix, `ANY`/`ALL` regional comparisons, and two nested subqueries.

## 1. The `NULL` Pitfall (`NOT IN` vs `NOT EXISTS`)
Because `refunds` contains one orphan row with `return_id = NULL`:
- `WHERE r.return_id NOT IN (SELECT rf.return_id FROM refunds rf)` evaluates to `UNKNOWN` for every row under SQL three-valued logic and returns **`0` rows** (`not_in_row_count = 0`).
- `WHERE NOT EXISTS (SELECT 1 FROM refunds rf WHERE rf.return_id = r.return_id)` ignores unmatched `NULL` values and returns the **2 real unrefunded returns**:
  - Return `2` – `Size mismatch` (`Vikram Rao`)
  - Return `6` – `Zipper broken` (`Kabir Joshi`)

## 2. Verified Key Results Summary

| Q# | Query Purpose | Key Verified Output |
|---|---|---|
| Q1 | Products with return rate > 10% | `Running Shoes` (`100.00%`), `Wireless Headphones` (`66.67%`), `Cotton Jacket` (`66.67%`) |
| Q2 | Customers with returns but no refund | `Vikram Rao` (return `2`), `Kabir Joshi` (return `6`) |
| Q3 | Store with highest total refund | `Bandra Outlet` (`West`, `3000.00`) |
| Q4 | Employees and their managers | 5 rows (`Rohan Kulkarni` & `Sneha Desai` = `REGIONAL HEAD`) |
| Q5 | Unrefunded returns using `NOT IN` | **`0` rows** (`NULL` pitfall proved) |
| Q6 | Unrefunded returns using `NOT EXISTS` | Returns `2` and `6` |
| Q7 | Store refund > `ANY` other store in region | `Indiranagar Mart` (`South`, `2500.00`), `Bandra Outlet` (`West`, `3000.00`) |
| Q8 | Store refund > `ALL` other stores in region | `Indiranagar Mart` (`South`, `2500.00`), `Bandra Outlet` (`West`, `3000.00`) |
| Q9 | Nested subquery 1: customer refund > avg customer refund | `Vikram Rao` (`3000.00`), `Aarav Shah` (`2500.00`) |
| Q10 | Nested subquery 2: product refund > avg of store max refunds | `Running Shoes` (`5200.00`), `Wireless Headphones` (`4300.00`) |

## 3. Scaling Note: What Changes at 100× Data Volume

| Q# | Impact at 100× Scale | Recommended Adjustment |
|---|---|---|
| Q1 | Full scans on `sales` and `returns` slow down `COUNT(DISTINCT)`. | Add indexes on `sales(product_id)` and `returns(sale_id)` or pre-aggregate daily summary tables. |
| Q2 | `LEFT JOIN refunds` grows linearly with return count. | Index `refunds(return_id)` so anti-join lookups stay fast. |
| Q3 | Re-aggregating every sale/return/refund per query becomes expensive. | Maintain a daily store-refund summary table or materialized view. |
| Q4 | Self-join stays fast because employee headcount grows much slower than sales. | Add an index on `employees(manager_id)`. |
| Q5 | `NOT IN` stays wrong if any `NULL` exists and scans poorly without anti-join transform. | Avoid `NOT IN` on nullable columns; rewrite with `NOT EXISTS` + index. |
| Q6 | `NOT EXISTS` scales well with an index on `refunds(return_id)`. | Keep composite index `(return_id)` and filter recent dates if needed. |
| Q7 | Correlated `SUM` per store inside `HAVING` executes repeatedly per region. | Pre-compute store totals once in a temp table / summary table before comparing. |
| Q8 | Same repeated regional aggregation overhead as Q7. | Pre-aggregate store totals and partition by `region`. |
| Q9 | Inner derived table scans all refunds on every run. | Index join keys (`sales(customer_id)`, `returns(sale_id)`, `refunds(return_id)`). |
| Q10 | Repeated multi-table joins inside nested derived table increase memory usage. | Materialize monthly store maximums and product totals via batch jobs. |

```text
this readme explains the not in null pitfall and confirms the not exists fix returns two rows.
it lists verified results for any, all, and both nested subqueries from advanced_reports.sql.
it also notes how each of the ten queries should be indexed or tuned at 100x data volume.
```
