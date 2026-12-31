USE insurance_renewal;

DROP VIEW IF EXISTS vw_policy_due;
CREATE VIEW vw_policy_due AS
SELECT p.policy_id,
       p.policy_no,
       c.customer_name,
       c.city,
       p.product_name,
       p.current_premium,
       p.due_date,
       p.status
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE'
  AND p.due_date BETWEEN '2026-12-31' AND DATE_ADD('2026-12-31', INTERVAL 30 DAY);

SELECT * FROM vw_policy_due ORDER BY due_date;

/*
output
+-----------+-----------+---------------+-----------+---------------+-----------------+------------+--------+
| policy_id | policy_no | customer_name | city      | product_name  | current_premium | due_date   | status |
+-----------+-----------+---------------+-----------+---------------+-----------------+------------+--------+
|         1 | POL-101   | Aarav Patel   | Bengaluru | Health Shield |        20000.00 | 2027-01-10 | ACTIVE |
|         2 | POL-102   | Diya Menon    | Chennai   | Motor Guard   |        15000.00 | 2027-01-20 | ACTIVE |
+-----------+-----------+---------------+-----------+---------------+-----------------+------------+--------+

this file creates vw_policy_due listing active policies due within the next 30 days.
it joins customers to show name and city while hiding sensitive pan and bank account columns.
the select prints policies pol-101 and pol-102 that are due in january 2027.
*/
