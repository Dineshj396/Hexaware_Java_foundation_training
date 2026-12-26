USE bank_loans;

SELECT l.loan_id,
       c.customer_name,
       b.branch_name,
       l.loan_type,
       l.overdue_instalments
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
INNER JOIN branches b ON l.branch_id = b.branch_id
WHERE l.overdue_instalments > 3
ORDER BY l.overdue_instalments DESC;

SELECT c.customer_id,
       c.customer_name,
       COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
INNER JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;

SELECT DISTINCT g_cust.customer_id AS guarantor_id,
       g_cust.customer_name AS guarantor_and_borrower,
       b_cust.customer_name AS guaranteed_for,
       g.relation
FROM guarantors g
INNER JOIN customers g_cust ON g.guarantor_customer_id = g_cust.customer_id
INNER JOIN loans l_own ON g_cust.customer_id = l_own.customer_id
INNER JOIN loans l_backed ON g.loan_id = l_backed.loan_id
INNER JOIN customers b_cust ON l_backed.customer_id = b_cust.customer_id
ORDER BY g_cust.customer_name;

SELECT b.branch_id,
       b.branch_name,
       b.city
FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;

SELECT l.loan_id,
       c.customer_name,
       l.principal_amount,
       COALESCE(SUM(r.amount), 0) AS total_repaid,
       l.principal_amount - COALESCE(SUM(r.amount), 0) AS remaining_balance
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
LEFT JOIN repayments r ON l.loan_id = r.loan_id
GROUP BY l.loan_id, c.customer_name, l.principal_amount
ORDER BY l.loan_id;

SELECT c.customer_name,
       l.loan_id,
       l.principal_amount
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
WHERE l.principal_amount > (
    SELECT AVG(principal_amount) FROM loans
)
ORDER BY l.principal_amount DESC;

SELECT c.customer_name,
       b.branch_name,
       SUM(l.principal_amount) AS customer_exposure
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
INNER JOIN branches b ON l.branch_id = b.branch_id
GROUP BY c.customer_id, c.customer_name, b.branch_id, b.branch_name
HAVING SUM(l.principal_amount) > (
    SELECT AVG(l2.principal_amount)
    FROM loans l2
    WHERE l2.branch_id = b.branch_id
)
ORDER BY customer_exposure DESC;

SELECT c.customer_id,
       c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM loans l
    INNER JOIN repayments r ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.paid_date >= DATE_SUB('2026-12-26', INTERVAL 60 DAY)
)
ORDER BY c.customer_id;

SELECT c.customer_id,
       c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM loans l WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM loans l
    INNER JOIN repayments r ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.paid_date >= DATE_SUB('2026-12-26', INTERVAL 60 DAY)
)
ORDER BY c.customer_id;

SELECT b.branch_name,
       MAX(l.principal_amount) AS highest_loan
FROM branches b
INNER JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.principal_amount) > (
    SELECT AVG(t.branch_max)
    FROM (
        SELECT MAX(principal_amount) AS branch_max
        FROM loans
        GROUP BY branch_id
    ) t
);

/*
output
+---------+---------------+-------------+-----------+---------------------+
| loan_id | customer_name | branch_name | loan_type | overdue_instalments |
+---------+---------------+-------------+-----------+---------------------+
|       4 | Vikram Rao    | Bandra      | HOME      |                   5 |
|       2 | Aarav Patel   | Anna Nagar  | CAR       |                   4 |
|       6 | Kabir Joshi   | Anna Nagar  | CAR       |                   4 |
+---------+---------------+-------------+-----------+---------------------+
+-------------+---------------+--------------+
| customer_id | customer_name | branch_count |
+-------------+---------------+--------------+
|           1 | Aarav Patel   |            2 |
|           3 | Vikram Rao    |            2 |
+-------------+---------------+--------------+
+--------------+------------------------+----------------+------------------+
| guarantor_id | guarantor_and_borrower | guaranteed_for | relation         |
+--------------+------------------------+----------------+------------------+
|            1 | Aarav Patel            | Vikram Rao     | Business Partner |
|            2 | Diya Menon             | Aarav Patel    | Friend           |
|            3 | Vikram Rao             | Ananya Sen     | Friend           |
+--------------+------------------------+----------------+------------------+
+-----------+-------------+---------+
| branch_id | branch_name | city    |
+-----------+-------------+---------+
|         4 | Park Street | Kolkata |
+-----------+-------------+---------+
+---------+---------------+------------------+--------------+-------------------+
| loan_id | customer_name | principal_amount | total_repaid | remaining_balance |
+---------+---------------+------------------+--------------+-------------------+
|       1 | Aarav Patel   |        500000.00 |     25000.00 |         475000.00 |
|       2 | Aarav Patel   |        150000.00 |     10000.00 |         140000.00 |
|       3 | Diya Menon    |         80000.00 |      8000.00 |          72000.00 |
|       4 | Vikram Rao    |        900000.00 |     30000.00 |         870000.00 |
|       5 | Ananya Sen    |        350000.00 |     20000.00 |         330000.00 |
|       6 | Kabir Joshi   |        120000.00 |      7000.00 |         113000.00 |
|       7 | Vikram Rao    |        100000.00 |     12000.00 |          88000.00 |
+---------+---------------+------------------+--------------+-------------------+
+---------------+---------+------------------+
| customer_name | loan_id | principal_amount |
+---------------+---------+------------------+
| Vikram Rao    |       4 |        900000.00 |
| Aarav Patel   |       1 |        500000.00 |
| Ananya Sen    |       5 |        350000.00 |
+---------------+---------+------------------+
+---------------+-------------+-------------------+
| customer_name | branch_name | customer_exposure |
+---------------+-------------+-------------------+
| Aarav Patel   | MG Road     |         500000.00 |
| Ananya Sen    | MG Road     |         350000.00 |
| Aarav Patel   | Anna Nagar  |         150000.00 |
| Kabir Joshi   | Anna Nagar  |         120000.00 |
+---------------+-------------+-------------------+
+-------------+---------------+
| customer_id | customer_name |
+-------------+---------------+
|           1 | Aarav Patel   |
|           2 | Diya Menon    |
|           3 | Vikram Rao    |
|           4 | Ananya Sen    |
+-------------+---------------+
+-------------+---------------+
| customer_id | customer_name |
+-------------+---------------+
|           5 | Kabir Joshi   |
+-------------+---------------+
+-------------+--------------+
| branch_name | highest_loan |
+-------------+--------------+
| Bandra      |    900000.00 |
+-------------+--------------+

this file runs ten bank loan analysis queries using inner, left, and self joins across five tables.
it uses correlated and uncorrelated subqueries plus exists and not exists for recent repayments.
the last nested subquery finds branches whose highest loan exceeds the average of all branch maximums.
*/
