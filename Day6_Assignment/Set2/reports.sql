USE insurance_reporting;

SELECT CONCAT('XXXX-', SUBSTRING(p.policy_number, -4)) AS masked_policy_no,
       c.customer_name,
       p.end_date,
       DATEDIFF(p.end_date, '2026-12-24') AS days_to_expiry
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE'
  AND p.end_date BETWEEN '2026-12-24' AND DATE_ADD('2026-12-24', INTERVAL 30 DAY)
ORDER BY p.end_date;

SELECT pr.product_name,
       COUNT(p.policy_id) AS policy_count,
       ROUND(SUM(pm.amount), 2) AS total_premium
FROM products pr
INNER JOIN policies p ON pr.product_id = p.product_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;

SELECT c.customer_name,
       COUNT(p.policy_id) AS active_policies
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
WHERE p.status = 'ACTIVE'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;

SELECT pr.product_name,
       ROUND(COALESCE(prem.total_premium, 0), 2) AS total_premium,
       ROUND(COALESCE(clm.total_claims, 0), 2) AS total_claims,
       ROUND(COALESCE(clm.total_claims, 0) * 100.0 / prem.total_premium, 2) AS claim_ratio_pct
FROM products pr
INNER JOIN (
    SELECT p.product_id, SUM(pm.amount) AS total_premium
    FROM policies p
    INNER JOIN premiums pm ON p.policy_id = pm.policy_id
    GROUP BY p.product_id
) prem ON pr.product_id = prem.product_id
LEFT JOIN (
    SELECT p.product_id, SUM(cl.claim_amount) AS total_claims
    FROM policies p
    INNER JOIN claims cl ON p.policy_id = cl.policy_id
    GROUP BY p.product_id
) clm ON pr.product_id = clm.product_id
ORDER BY claim_ratio_pct DESC;

SELECT CONCAT('XXXX-', SUBSTRING(p.policy_number, -4)) AS masked_policy_no,
       c.customer_name,
       pr.product_name
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
INNER JOIN products pr ON p.product_id = pr.product_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL
ORDER BY p.policy_id;

SELECT CASE
           WHEN FLOOR(DATEDIFF('2026-12-24', c.dob) / 365) <= 30 THEN '18-30'
           WHEN FLOOR(DATEDIFF('2026-12-24', c.dob) / 365) <= 45 THEN '31-45'
           ELSE '46+'
       END AS age_band,
       COUNT(pm.premium_id) AS policy_count,
       ROUND(AVG(pm.amount), 2) AS avg_premium
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY age_band
ORDER BY age_band;

SELECT DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
       COUNT(*) AS new_policies
FROM policies
GROUP BY DATE_FORMAT(start_date, '%Y-%m')
ORDER BY policy_month;

SELECT a.agent_name,
       a.region,
       ROUND(SUM(pm.amount), 2) AS total_premium
FROM agents a
INNER JOIN policies p ON a.agent_id = p.agent_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY a.agent_id, a.agent_name, a.region
ORDER BY total_premium DESC
LIMIT 5;

SELECT pr.product_name,
       ROUND(COALESCE(clm.total_claims, 0) * 100.0 / prem.total_premium, 2) AS claim_ratio_pct
FROM products pr
INNER JOIN (
    SELECT p.product_id, SUM(pm.amount) AS total_premium
    FROM policies p
    INNER JOIN premiums pm ON p.policy_id = pm.policy_id
    GROUP BY p.product_id
) prem ON pr.product_id = prem.product_id
LEFT JOIN (
    SELECT p.product_id, SUM(cl.claim_amount) AS total_claims
    FROM policies p
    INNER JOIN claims cl ON p.policy_id = cl.policy_id
    GROUP BY p.product_id
) clm ON pr.product_id = clm.product_id
GROUP BY pr.product_id, pr.product_name, prem.total_premium, clm.total_claims
HAVING ROUND(COALESCE(clm.total_claims, 0) * 100.0 / prem.total_premium, 2) > 60
ORDER BY claim_ratio_pct DESC;

SELECT pr.product_name,
       ps.status_name,
       COUNT(p.policy_id) AS policy_count
FROM products pr
CROSS JOIN policy_statuses ps
LEFT JOIN policies p
       ON p.product_id = pr.product_id
      AND p.status = ps.status_name
GROUP BY pr.product_name, ps.status_name
ORDER BY pr.product_name, ps.status_name;

/*
output
+------------------+---------------+------------+----------------+
| masked_policy_no | customer_name | end_date   | days_to_expiry |
+------------------+---------------+------------+----------------+
| XXXX-0001        | Rajesh Kumar  | 2027-01-05 |             12 |
| XXXX-0003        | Ananya Sharma | 2027-01-12 |             19 |
+------------------+---------------+------------+----------------+
+---------------+--------------+---------------+
| product_name  | policy_count | total_premium |
+---------------+--------------+---------------+
| Health Shield |            3 |      60000.00 |
| Life Protect  |            2 |      55000.00 |
| Motor Guard   |            2 |      22000.00 |
| Home Safe     |            1 |      15000.00 |
+---------------+--------------+---------------+
+---------------+-----------------+
| customer_name | active_policies |
+---------------+-----------------+
| Rajesh Kumar  |               2 |
| Ananya Sharma |               2 |
+---------------+-----------------+
+---------------+---------------+--------------+-----------------+
| product_name  | total_premium | total_claims | claim_ratio_pct |
+---------------+---------------+--------------+-----------------+
| Motor Guard   |      22000.00 |     16000.00 |           72.73 |
| Health Shield |      60000.00 |     43000.00 |           71.67 |
| Life Protect  |      55000.00 |      5000.00 |            9.09 |
| Home Safe     |      15000.00 |         0.00 |            0.00 |
+---------------+---------------+--------------+-----------------+
+------------------+---------------+---------------+
| masked_policy_no | customer_name | product_name  |
+------------------+---------------+---------------+
| XXXX-0002        | Rajesh Kumar  | Life Protect  |
| XXXX-0005        | Vikram Rao    | Home Safe     |
| XXXX-0008        | Kavita Das    | Health Shield |
+------------------+---------------+---------------+
+----------+--------------+-------------+
| age_band | policy_count | avg_premium |
+----------+--------------+-------------+
| 18-30    |            2 |    21500.00 |
| 31-45    |            4 |    18500.00 |
| 46+      |            2 |    17500.00 |
+----------+--------------+-------------+
+--------------+--------------+
| policy_month | new_policies |
+--------------+--------------+
| 2025-10      |            1 |
| 2026-01      |            2 |
| 2026-10      |            2 |
| 2026-11      |            2 |
| 2026-12      |            1 |
+--------------+--------------+
+-------------+--------+---------------+
| agent_name  | region | total_premium |
+-------------+--------+---------------+
| Meera Iyer  | West   |      55000.00 |
| Arjun Nair  | South  |      40000.00 |
| Pooja Sen   | East   |      20000.00 |
| Sneha Roy   | East   |      15000.00 |
| Karan Verma | North  |      12000.00 |
+-------------+--------+---------------+
+---------------+-----------------+
| product_name  | claim_ratio_pct |
+---------------+-----------------+
| Motor Guard   |           72.73 |
| Health Shield |           71.67 |
+---------------+-----------------+
+---------------+-------------+--------------+
| product_name  | status_name | policy_count |
+---------------+-------------+--------------+
| Health Shield | ACTIVE      |            2 |
| Health Shield | EXPIRED     |            1 |
| Home Safe     | ACTIVE      |            1 |
| Home Safe     | EXPIRED     |            0 |
| Life Protect  | ACTIVE      |            2 |
| Life Protect  | EXPIRED     |            0 |
| Motor Guard   | ACTIVE      |            2 |
| Motor Guard   | EXPIRED     |            0 |
+---------------+-------------+--------------+

this file runs all eight insurance reporting queries plus claim ratio having and cross join reports.
it uses date_add, datediff, case, concat, and substring to mask policy numbers and group age bands.
it combines inner, left, and cross joins to handle active policies, missing claims, and status matrices.
*/
