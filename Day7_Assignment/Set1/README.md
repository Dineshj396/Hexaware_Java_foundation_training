# Set 1 – Logistics Shipment Analysis

## Files
- [`setup.sql`](./setup.sql) – Creates `logistics_analysis` with `hubs`, `carriers`, `customers`, `employees`, `shipments`, and `delivery_events`.
- [`advanced_reports.sql`](./advanced_reports.sql) – Solves all 10 logistics questions, `IN`/`EXISTS`/`ANY`/`ALL`, the nested subquery, and two subquery-to-join rewrites.

## Join & Subquery Choice Table (All 10 Questions)

| Q# | Business Question | Join / Subquery Used | Why Chosen | Key Result |
|---|---|---|---|---|
| Q1 | Shipments delayed > 2 days with carrier & customer | `INNER JOIN` | Only shipments with valid carrier and customer rows apply. | Shipments `2, 3, 10` (`4` days), `6` (`3` days) – all `RoadKing` |
| Q2 | Hubs with no outbound shipments | `LEFT JOIN` + `IS NULL` | Keeps every hub even with zero matching outbound rows. | `4` – `East Hub` (`Kolkata`) |
| Q3 | Shipment count per carrier (including unused) | `RIGHT JOIN` | Keeps every carrier on the right side including `SafeCargo` (`0`). | `RoadKing` (`4`), `BlueLine` (`3`), `SwiftAir` (`3`), `SafeCargo` (`0`) |
| Q4 | Employees with their supervisors | Self `LEFT JOIN` | Links `employees.supervisor_id` to `employees.emp_id` while keeping top-level staff. | `Rajesh Nair` = `TOP LEVEL`, 4 direct/indirect reports |
| Q5 | Event count per shipment | `INNER JOIN` + `LEFT JOIN` | Origin/dest hubs always exist; some shipments have 0 delivery events. | Shipments `5, 7, 9` show `0` events; shipment `2` shows `2` |
| Q6 | Customers using `SwiftAir` or `RoadKing` | `IN` subquery | Reads cleanly as a membership check against a small carrier list. | `Apex Corp`, `Metro Foods`, `Sky Traders`, `Zen Retail` |
| Q7 | Customers who shipped to every hub | Double `NOT EXISTS` | Relational division: finds customers with no missing hub. | `Apex Corp` |
| Q8 | Shipments with `DELAYED` or `DAMAGED` event | `EXISTS` subquery | Stops scanning events as soon as one matching event is found (semi-join). | Shipments `2, 3, 6, 10` (`RoadKing`) |
| Q9a | Carriers with avg delay > overall average | `ALL` subquery | Compares each carrier's `AVG` delay against overall average. | `RoadKing` (`3.75` days) |
| Q9b | Shipments costlier than any `BlueLine` shipment | `ANY` subquery | Matches if cost exceeds at least one `BlueLine` shipment (`950.00`). | 9 shipments (`2100.00` down to `1100.00`) |
| Q10 | Second-highest shipping cost per outbound hub | Nested subquery (`MAX < MAX`) | Simple, portable way to get the runner-up value per hub without window functions. | `North Hub`: `1650.00`, `South Hub`: `1750.00`, `West Hub`: `1500.00` |

## Subquery-to-Join Rewrites Comparison

| Rewrite | Original | Rewritten | Readability | Performance on This Data |
|---|---|---|---|---|
| Rewrite 1 | Q8 (`EXISTS` on `delivery_events`) | `INNER JOIN delivery_events` + `DISTINCT` | `EXISTS` is cleaner because no `DISTINCT` is needed to drop duplicate events. | Both finish instantaneously on 10 rows; on large tables `EXISTS` avoids sorting/deduplicating joined event rows. |
| Rewrite 2 | Q6 (`IN` on `shipments` + `carriers`) | `INNER JOIN` + `DISTINCT` | `IN` reads almost like plain English; joins feel familiar to SQL developers. | Equal speed on 10 rows; MySQL optimizer converts simple `IN` subqueries into semi-joins automatically. |

```text
this readme lists the join and subquery choice for every logistics question in set 1.
it compares subquery and join rewrites for readability and runtime behavior on mysql data.
all verified outputs match the exact results embedded inside advanced_reports.sql.
```
