# Set 2 – Bank Loan Portfolio

## Files
- [`setup.sql`](./setup.sql) – Creates `bank_loans` with `branches`, `customers`, `loans`, `repayments`, and `guarantors`.
- [`advanced_reports.sql`](./advanced_reports.sql) – Solves all 10 bank loan questions using joins, correlated/uncorrelated subqueries, `EXISTS`/`NOT EXISTS`, and nested subqueries.

## Justification Note (Joins & Subqueries Chosen)

| Q# | Question | Technique | Reason Chosen | Key Verified Result |
|---|---|---|---|---|
| Q1 | Loans overdue > 3 instalments | `INNER JOIN` | Only loans with valid customer and branch records are included. | Loans `4` (`5`), `2` (`4`), `6` (`4`) |
| Q2 | Customers with loans in > 1 branch | `INNER JOIN` + `HAVING COUNT(DISTINCT branch_id) > 1` | Groups loans per customer and keeps multi-branch borrowers only. | `Aarav Patel` (`2`), `Vikram Rao` (`2`) |
| Q3 | Guarantors who are also borrowers | Self `JOIN` on `customers` & `loans` | Joins `customers` as guarantor and again as borrower via `guarantors`. | `Aarav Patel`, `Diya Menon`, `Vikram Rao` |
| Q4 | Branches with no loans | `LEFT JOIN` + `IS NULL` | Preserves unmatched branches where no loan row exists. | `4` – `Park Street` (`Kolkata`) |
| Q5 | Active loans with repaid & remaining balance | `LEFT JOIN repayments` + `COALESCE` | Keeps loans even if they have zero repayment rows without producing `NULL` totals. | All 7 loans with exact remaining balance |
| Q6 | Loans above overall average principal | Uncorrelated subquery | Overall average is computed once and reused for every row in `loans`. | Loans `4` (`900000.00`), `1` (`500000.00`), `5` (`350000.00`) |
| Q7 | Customers whose exposure > branch average | Correlated subquery | Inner query recalculates `AVG(principal_amount)` per `branch_id` from outer row. | `Aarav Patel` (`MG Road`, `Anna Nagar`), `Ananya Sen`, `Kabir Joshi` |
| Q8 | Customers with loan & repayment in last 60 days | `EXISTS` | Stops checking repayments as soon as one recent row exists (semi-join). | `Aarav Patel`, `Diya Menon`, `Vikram Rao`, `Ananya Sen` |
| Q9 | Customers with loan & NO repayment in last 60 days | `EXISTS` + `NOT EXISTS` | First ensures the customer actually holds a loan, then excludes recent payers safely without `NULL` traps. | `5` – `Kabir Joshi` |
| Q10 | Branches whose highest loan > avg of branch maxes | Nested subquery (`HAVING MAX > AVG(MAX)`) | Inner derived table computes each branch maximum; outer query averages them. | `Bandra` (`900000.00`) |

*Reference date used for 60-day repayment checks: `2026-12-26`.*

```text
this readme explains why each join and subquery type was selected for the ten bank loan questions.
it highlights correlated versus uncorrelated subqueries and safe exists and not exists checks.
all reported rows match the verified mysql output stored inside advanced_reports.sql.
```
