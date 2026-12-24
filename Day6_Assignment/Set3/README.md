# Set 3 – Telecom Usage and Billing

## Files
- [`setup.sql`](./setup.sql) – Creates `telecom_billing` with `plans`, `subscribers`, `call_records`, and `invoices`.
- [`reports.sql`](./reports.sql) – Contains all 8 core queries, formatted invoice due-date statuses, the `NULL` vs `IFNULL`/`COALESCE` demo, and plan × circle revenue.

## Query Purpose & Expected Outputs

| Query | Purpose | Key Verified Output |
|---|---|---|
| Q1 | Total call minutes per plan | `Ultra 799`: 1370, `Smart 499`: 920, `Basic 299`: 460 |
| Q2 | Subscribers exceeding data limit | `Rohan Verma` (75000 > 60000), `Ananya Sen` (64000 > 60000), `Sneha Iyer` (28000 > 25000), `Karan Mehta` (26500 > 25000), `Aarav Rao` (12500 > 10000) |
| Q3 | Month-wise revenue | `2026-10`: 1747.00, `2026-11`: 2196.00, `2026-12`: 2445.00 |
| Q4 | Invoices overdue by > 15 days | `INV-00004` (`Sneha Iyer`, 39 days, 599.00), `INV-00006` (`Ananya Sen`, 39 days, 799.00) |
| Q5 | Subscribers with no usage | `11` – `Dev Sharma` (`North`), `12` – `Maya Das` (`West`) |
| Q6 | ARPU by circle | `South`: 561.50, `West`: 524.00, `North`: 511.50 |
| Q7 | Plan popularity (subscribers per plan) | `Smart 499`: 5, `Basic 299`: 4, `Ultra 799`: 3 |
| Q8 | Top-10 data consumers | `Rohan Verma` (75000 MB) down to `Nisha Roy` (7200 MB) |
| Q9 | Formatted invoice numbers & due status | `INV-00001`..`INV-00012` using `CONCAT`, `LPAD`, `UPPER`, `DATE_FORMAT`, `DATEDIFF`, `CASE` (`OVERDUE 39 DAYS`, `DUE IN 4 DAYS`, `PAID`) |
| Q10 | `NULL` effect on `SUM` & `AVG` | `sum_with_null`: 319700, `sum_with_ifnull`: 319700, `avg_ignoring_null`: 31970.00 (÷10), `avg_with_zero_coalesce`: 26641.67 (÷12) |
| Q11 | Revenue per plan and circle | 9 grouped rows across `Basic 299`, `Smart 499`, `Ultra 799` × `North`, `South`, `West` |

*Reference date used for `DATEDIFF`: `2026-12-24`.*

## Why `IFNULL` / `COALESCE` Matters for `NULL` Usage
When we `LEFT JOIN` `subscribers` to `call_records`, subscribers with no usage (`Dev Sharma`, `Maya Das`) produce `NULL`. `SUM()` still totals `319700`, but `AVG(u.total_mb)` divides only by `10` active users (`31970.00`) instead of all `12` subscribers. Wrapping with `COALESCE(u.total_mb, 0)` fixes the true per-subscriber average to `26641.67`.

```text
this readme lists every telecom usage and billing query with its verified mysql output.
it explains how missing usage rows skew avg and how ifnull and coalesce correct it.
it also covers formatted invoice numbers, overdue statuses, and revenue per plan and circle.
```
