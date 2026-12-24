USE telecom_billing;

SELECT p.plan_name,
       SUM(c.call_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s ON p.plan_id = s.plan_id
JOIN call_records c ON s.subscriber_id = c.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;

SELECT s.subscriber_name,
       p.plan_name,
       p.data_limit_mb,
       SUM(c.data_used_mb) AS total_data_mb
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
JOIN call_records c ON s.subscriber_id = c.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, p.plan_name, p.data_limit_mb
HAVING SUM(c.data_used_mb) > p.data_limit_mb
ORDER BY total_data_mb DESC;

SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS bill_month,
       ROUND(SUM(amount), 2) AS monthly_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY bill_month;

SELECT CONCAT('INV-', LPAD(i.invoice_id, 5, '0')) AS invoice_no,
       s.subscriber_name,
       i.due_date,
       DATEDIFF('2026-12-24', i.due_date) AS days_overdue,
       i.amount
FROM invoices i
JOIN subscribers s ON i.subscriber_id = s.subscriber_id
WHERE i.payment_status = 'UNPAID'
  AND DATEDIFF('2026-12-24', i.due_date) > 15
ORDER BY days_overdue DESC;

SELECT s.subscriber_id,
       s.subscriber_name,
       s.circle
FROM subscribers s
LEFT JOIN call_records c ON s.subscriber_id = c.subscriber_id
WHERE c.record_id IS NULL
ORDER BY s.subscriber_id;

SELECT s.circle,
       COUNT(DISTINCT s.subscriber_id) AS subscriber_count,
       ROUND(SUM(i.amount) / COUNT(DISTINCT s.subscriber_id), 2) AS arpu
FROM subscribers s
JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;

SELECT p.plan_name,
       COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC;

SELECT s.subscriber_name,
       p.plan_name,
       SUM(c.data_used_mb) AS total_data_mb
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
JOIN call_records c ON s.subscriber_id = c.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, p.plan_name
ORDER BY total_data_mb DESC
LIMIT 10;

SELECT CONCAT('INV-', LPAD(i.invoice_id, 5, '0')) AS invoice_no,
       UPPER(i.payment_status) AS status_label,
       DATE_FORMAT(i.due_date, '%d-%b-%Y') AS due_on,
       CASE
           WHEN i.payment_status = 'PAID' THEN 'PAID'
           WHEN DATEDIFF('2026-12-24', i.due_date) > 0 THEN CONCAT('OVERDUE ', DATEDIFF('2026-12-24', i.due_date), ' DAYS')
           ELSE CONCAT('DUE IN ', DATEDIFF(i.due_date, '2026-12-24'), ' DAYS')
       END AS due_status
FROM invoices i
ORDER BY i.invoice_id;

SELECT COUNT(*) AS subscriber_rows,
       COUNT(u.total_mb) AS non_null_usage_rows,
       SUM(u.total_mb) AS sum_with_null,
       SUM(IFNULL(u.total_mb, 0)) AS sum_with_ifnull,
       ROUND(AVG(u.total_mb), 2) AS avg_ignoring_null,
       ROUND(AVG(COALESCE(u.total_mb, 0)), 2) AS avg_with_zero_coalesce
FROM subscribers s
LEFT JOIN (
    SELECT subscriber_id, SUM(data_used_mb) AS total_mb
    FROM call_records
    GROUP BY subscriber_id
) u ON s.subscriber_id = u.subscriber_id;

SELECT p.plan_name,
       s.circle,
       COUNT(DISTINCT s.subscriber_id) AS subscribers,
       ROUND(SUM(i.amount), 2) AS total_revenue
FROM plans p
JOIN subscribers s ON p.plan_id = s.plan_id
JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY p.plan_name, s.circle
ORDER BY p.plan_name, s.circle;

/*
output
+-----------+--------------------+
| plan_name | total_call_minutes |
+-----------+--------------------+
| Ultra 799 |               1370 |
| Smart 499 |                920 |
| Basic 299 |                460 |
+-----------+--------------------+
+-----------------+-----------+---------------+---------------+
| subscriber_name | plan_name | data_limit_mb | total_data_mb |
+-----------------+-----------+---------------+---------------+
| Rohan Verma     | Ultra 799 |         60000 |         75000 |
| Ananya Sen      | Ultra 799 |         60000 |         64000 |
| Sneha Iyer      | Smart 499 |         25000 |         28000 |
| Karan Mehta     | Smart 499 |         25000 |         26500 |
| Aarav Rao       | Basic 299 |         10000 |         12500 |
+-----------------+-----------+---------------+---------------+
+------------+-----------------+
| bill_month | monthly_revenue |
+------------+-----------------+
| 2026-10    |         1747.00 |
| 2026-11    |         2196.00 |
| 2026-12    |         2445.00 |
+------------+-----------------+
+------------+-----------------+------------+--------------+--------+
| invoice_no | subscriber_name | due_date   | days_overdue | amount |
+------------+-----------------+------------+--------------+--------+
| INV-00004  | Sneha Iyer      | 2026-11-15 |           39 | 599.00 |
| INV-00006  | Ananya Sen      | 2026-11-15 |           39 | 799.00 |
+------------+-----------------+------------+--------------+--------+
+---------------+-----------------+--------+
| subscriber_id | subscriber_name | circle |
+---------------+-----------------+--------+
|            11 | Dev Sharma      | North  |
|            12 | Maya Das        | West   |
+---------------+-----------------+--------+
+--------+------------------+--------+
| circle | subscriber_count | arpu   |
+--------+------------------+--------+
| South  |                4 | 561.50 |
| West   |                4 | 524.00 |
| North  |                4 | 511.50 |
+--------+------------------+--------+
+-----------+------------------+
| plan_name | subscriber_count |
+-----------+------------------+
| Smart 499 |                5 |
| Basic 299 |                4 |
| Ultra 799 |                3 |
+-----------+------------------+
+-----------------+-----------+---------------+
| subscriber_name | plan_name | total_data_mb |
+-----------------+-----------+---------------+
| Rohan Verma     | Ultra 799 |         75000 |
| Ananya Sen      | Ultra 799 |         64000 |
| Pooja Nair      | Ultra 799 |         52000 |
| Sneha Iyer      | Smart 499 |         28000 |
| Karan Mehta     | Smart 499 |         26500 |
| Vikram Patel    | Smart 499 |         24000 |
| Diya Menon      | Smart 499 |         22000 |
| Aarav Rao       | Basic 299 |         12500 |
| Kabir Joshi     | Basic 299 |          8500 |
| Nisha Roy       | Basic 299 |          7200 |
+-----------------+-----------+---------------+
+------------+--------------+-------------+-----------------+
| invoice_no | status_label | due_on      | due_status      |
+------------+--------------+-------------+-----------------+
| INV-00001  | PAID         | 15-Oct-2026 | PAID            |
| INV-00002  | PAID         | 15-Oct-2026 | PAID            |
| INV-00003  | PAID         | 15-Oct-2026 | PAID            |
| INV-00004  | UNPAID       | 15-Nov-2026 | OVERDUE 39 DAYS |
| INV-00005  | PAID         | 15-Nov-2026 | PAID            |
| INV-00006  | UNPAID       | 15-Nov-2026 | OVERDUE 39 DAYS |
| INV-00007  | PAID         | 15-Nov-2026 | PAID            |
| INV-00008  | PAID         | 15-Dec-2026 | PAID            |
| INV-00009  | PAID         | 15-Dec-2026 | PAID            |
| INV-00010  | PAID         | 15-Dec-2026 | PAID            |
| INV-00011  | UNPAID       | 28-Dec-2026 | DUE IN 4 DAYS   |
| INV-00012  | PAID         | 28-Dec-2026 | PAID            |
+------------+--------------+-------------+-----------------+
+-----------------+---------------------+---------------+-----------------+-------------------+------------------------+
| subscriber_rows | non_null_usage_rows | sum_with_null | sum_with_ifnull | avg_ignoring_null | avg_with_zero_coalesce |
+-----------------+---------------------+---------------+-----------------+-------------------+------------------------+
|              12 |                  10 |        319700 |          319700 |          31970.00 |               26641.67 |
+-----------------+---------------------+---------------+-----------------+-------------------+------------------------+
+-----------+--------+-------------+---------------+
| plan_name | circle | subscribers | total_revenue |
+-----------+--------+-------------+---------------+
| Basic 299 | North  |           2 |        598.00 |
| Basic 299 | South  |           1 |        349.00 |
| Basic 299 | West   |           1 |        299.00 |
| Smart 499 | North  |           1 |        549.00 |
| Smart 499 | South  |           2 |       1098.00 |
| Smart 499 | West   |           2 |        998.00 |
| Ultra 799 | North  |           1 |        899.00 |
| Ultra 799 | South  |           1 |        799.00 |
| Ultra 799 | West   |           1 |        799.00 |
+-----------+--------+-------------+---------------+

this file runs all eight telecom usage and billing queries plus invoice status formatting.
it shows how null usage rows affect sum and avg and fixes them with ifnull and coalesce.
the final query joins plans, subscribers, and invoices to show revenue per plan and circle.
*/
