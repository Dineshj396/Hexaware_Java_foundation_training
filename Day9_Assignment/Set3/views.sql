USE telecom_followup;

DROP VIEW IF EXISTS vw_prepaid_subscribers;
CREATE VIEW vw_prepaid_subscribers AS
SELECT s.sub_id,
       s.sub_name,
       s.phone,
       p.plan_name,
       s.balance,
       s.valid_until
FROM subscribers s
INNER JOIN plans p ON s.plan_id = p.plan_id
WHERE p.plan_type = 'PREPAID';

DROP VIEW IF EXISTS vw_recharge_summary;
CREATE VIEW vw_recharge_summary AS
SELECT p.plan_name,
       COUNT(r.recharge_id) AS recharge_count,
       COALESCE(SUM(r.amount), 0.00) AS total_amount
FROM plans p
LEFT JOIN recharge_history r ON p.plan_id = r.plan_id
GROUP BY p.plan_id, p.plan_name;

SELECT * FROM vw_prepaid_subscribers WHERE sub_id <= 5 ORDER BY sub_id;
SELECT * FROM vw_recharge_summary ORDER BY plan_name;

/*
output
+--------+-------------+------------+-------------+---------+-------------+
| sub_id | sub_name    | phone      | plan_name   | balance | valid_until |
+--------+-------------+------------+-------------+---------+-------------+
|      1 | Aarav Patel | 9700000001 | Prepaid 199 |   25.00 | 2027-01-08  |
|      2 | Diya Menon  | 9700000002 | Prepaid 399 |  120.00 | 2027-02-10  |
|      4 | Sneha Iyer  | 9700000004 | Prepaid 199 |   40.00 | 2027-01-04  |
|      5 | Kabir Joshi | 9700000005 | Prepaid 399 |   15.00 | 2027-01-02  |
+--------+-------------+------------+-------------+---------+-------------+
+--------------+----------------+--------------+
| plan_name    | recharge_count | total_amount |
+--------------+----------------+--------------+
| Old Plan 99  |              0 |         0.00 |
| Postpaid 599 |              0 |         0.00 |
| Prepaid 199  |              2 |       398.00 |
| Prepaid 399  |              1 |       399.00 |
+--------------+----------------+--------------+

this file creates vw_prepaid_subscribers hiding postpaid users and sensitive id_proof values.
it also creates vw_recharge_summary aggregating recharge count and amount per plan.
both views return clean read only reports without exposing private subscriber columns.
*/
