# Set 2 – Insurance Policy Reporting

## Files
- [`setup.sql`](./setup.sql) – Creates `insurance_reporting` with `customers`, `products`, `agents`, `policies`, `premiums`, `claims`, and `policy_statuses`.
- [`reports.sql`](./reports.sql) – Contains all 8 core queries, the `HAVING` claim ratio > 60% filter, and the `CROSS JOIN` matrix.

## Expected Results & Join Choices

| Query | Purpose | Join Type & Why | Key Verified Output |
|---|---|---|---|
| Q1 | Policies expiring in next 30 days | `INNER JOIN` – only active policies with matching customers matter | `XXXX-0001` (`Rajesh Kumar`, 12 days), `XXXX-0003` (`Ananya Sharma`, 19 days) |
| Q2 | Premium per product | `INNER JOIN` – sums collected premiums for existing products | `Health Shield`: 60000.00, `Life Protect`: 55000.00, `Motor Guard`: 22000.00, `Home Safe`: 15000.00 |
| Q3 | Customers with > 1 active policy | `INNER JOIN` + `HAVING` – requires active policy matches | `Rajesh Kumar` (2), `Ananya Sharma` (2) |
| Q4 | Claim ratio per product | `INNER JOIN` (premiums) + `LEFT JOIN` (claims) – keeps products with zero claims (`Home Safe`) | `Motor Guard`: 72.73%, `Health Shield`: 71.67%, `Life Protect`: 9.09%, `Home Safe`: 0.00% |
| Q5 | Policies without claims | `LEFT JOIN` + `IS NULL` – finds policies with no matching row in `claims` | `XXXX-0002`, `XXXX-0005`, `XXXX-0008` |
| Q6 | Average premium by age band | `INNER JOIN` – matches customers to paid premiums | `18-30`: 21500.00, `31-45`: 18500.00, `46+`: 17500.00 |
| Q7 | Monthly new policies | Single table `GROUP BY` | `2025-10`: 1, `2026-01`: 2, `2026-10`: 2, `2026-11`: 2, `2026-12`: 1 |
| Q8 | Top-5 agents by premium | `INNER JOIN` – aggregates premiums sold by each agent | `Meera Iyer`: 55000.00, `Arjun Nair`: 40000.00, `Pooja Sen`: 20000.00, `Sneha Roy`: 15000.00, `Karan Verma`: 12000.00 |
| Q9 | Products with claim ratio > 60% | `INNER JOIN` + `LEFT JOIN` + `HAVING` | `Motor Guard` (72.73%), `Health Shield` (71.67%) |
| Q10 | Product × status count matrix | `CROSS JOIN` + `LEFT JOIN` – shows every product-status pair even when count is `0` | 8 rows (`Home Safe`/`EXPIRED`: 0, `Life Protect`/`EXPIRED`: 0, `Motor Guard`/`EXPIRED`: 0) |

*Reference date used for `DATE_ADD` and `DATEDIFF`: `2026-12-24`.*

## Functions Demonstrated
- `DATE_ADD('2026-12-24', INTERVAL 30 DAY)` – Computes the 30-day renewal window.
- `DATEDIFF` – Calculates days until expiry and customer age in years.
- `CASE` – Groups customers into `18-30`, `31-45`, and `46+` age bands.
- `CONCAT` and `SUBSTRING` – Masks policy numbers as `XXXX-0001`.

```text
this readme summarizes all insurance reporting queries and their verified mysql outputs.
it explains why inner, left, and cross joins were chosen for each specific report.
it also lists how date_add, datediff, case, concat, and substring format the results.
```
