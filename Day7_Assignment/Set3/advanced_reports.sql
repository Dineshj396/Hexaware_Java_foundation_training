USE retail_returns;

SELECT p.product_name,
       COUNT(DISTINCT s.sale_id) AS total_sales,
       COUNT(DISTINCT r.return_id) AS total_returns,
       ROUND(COUNT(DISTINCT r.return_id) * 100.0 / COUNT(DISTINCT s.sale_id), 2) AS return_rate_pct
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
GROUP BY p.product_id, p.product_name
HAVING return_rate_pct > 10
ORDER BY return_rate_pct DESC;

SELECT DISTINCT c.customer_id,
       c.customer_name,
       r.return_id,
       r.reason
FROM returns r
INNER JOIN sales s ON r.sale_id = s.sale_id
INNER JOIN customers c ON s.customer_id = c.customer_id
LEFT JOIN refunds rf ON r.return_id = rf.return_id
WHERE rf.refund_id IS NULL
ORDER BY r.return_id;

SELECT st.store_name,
       st.region,
       ROUND(SUM(rf.refund_amount), 2) AS total_refund
FROM stores st
INNER JOIN sales s ON st.store_id = s.store_id
INNER JOIN returns r ON s.sale_id = r.sale_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY st.store_id, st.store_name, st.region
ORDER BY total_refund DESC
LIMIT 1;

SELECT e.emp_name AS employee,
       st.store_name,
       COALESCE(m.emp_name, 'REGIONAL HEAD') AS manager
FROM employees e
INNER JOIN stores st ON e.store_id = st.store_id
LEFT JOIN employees m ON e.manager_id = m.emp_id
ORDER BY e.emp_id;

SELECT r.return_id,
       r.reason
FROM returns r
WHERE r.return_id NOT IN (
    SELECT rf.return_id FROM refunds rf
);

SELECT COUNT(*) AS not_in_row_count
FROM returns r
WHERE r.return_id NOT IN (
    SELECT rf.return_id FROM refunds rf
);

SELECT r.return_id,
       r.reason
FROM returns r
WHERE NOT EXISTS (
    SELECT 1
    FROM refunds rf
    WHERE rf.return_id = r.return_id
)
ORDER BY r.return_id;

SELECT st.store_name,
       st.region,
       SUM(rf.refund_amount) AS store_refund
FROM stores st
INNER JOIN sales s ON st.store_id = s.store_id
INNER JOIN returns r ON s.sale_id = r.sale_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY st.store_id, st.store_name, st.region
HAVING SUM(rf.refund_amount) > ANY (
    SELECT SUM(rf2.refund_amount)
    FROM stores st2
    INNER JOIN sales s2 ON st2.store_id = s2.store_id
    INNER JOIN returns r2 ON s2.sale_id = r2.sale_id
    INNER JOIN refunds rf2 ON r2.return_id = rf2.return_id
    WHERE st2.region = st.region
      AND st2.store_id <> st.store_id
    GROUP BY st2.store_id
)
ORDER BY st.region, store_refund DESC;

SELECT st.store_name,
       st.region,
       SUM(rf.refund_amount) AS store_refund
FROM stores st
INNER JOIN sales s ON st.store_id = s.store_id
INNER JOIN returns r ON s.sale_id = r.sale_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY st.store_id, st.store_name, st.region
HAVING SUM(rf.refund_amount) > ALL (
    SELECT SUM(rf2.refund_amount)
    FROM stores st2
    INNER JOIN sales s2 ON st2.store_id = s2.store_id
    INNER JOIN returns r2 ON s2.sale_id = r2.sale_id
    INNER JOIN refunds rf2 ON r2.return_id = rf2.return_id
    WHERE st2.region = st.region
      AND st2.store_id <> st.store_id
    GROUP BY st2.store_id
)
ORDER BY st.region, store_refund DESC;

SELECT c.customer_name,
       SUM(rf.refund_amount) AS customer_refund
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id
INNER JOIN returns r ON s.sale_id = r.sale_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(rf.refund_amount) > (
    SELECT AVG(t.cust_total)
    FROM (
        SELECT SUM(rf2.refund_amount) AS cust_total
        FROM sales s2
        INNER JOIN returns r2 ON s2.sale_id = r2.sale_id
        INNER JOIN refunds rf2 ON r2.return_id = rf2.return_id
        GROUP BY s2.customer_id
    ) t
)
ORDER BY customer_refund DESC;

SELECT p.product_name,
       SUM(rf.refund_amount) AS product_refund
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
INNER JOIN returns r ON s.sale_id = r.sale_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY p.product_id, p.product_name
HAVING SUM(rf.refund_amount) > (
    SELECT AVG(t.store_max)
    FROM (
        SELECT MAX(rf2.refund_amount) AS store_max
        FROM sales s2
        INNER JOIN returns r2 ON s2.sale_id = r2.sale_id
        INNER JOIN refunds rf2 ON r2.return_id = rf2.return_id
        GROUP BY s2.store_id
    ) t
)
ORDER BY product_refund DESC;

/*
output
+---------------------+-------------+---------------+-----------------+
| product_name        | total_sales | total_returns | return_rate_pct |
+---------------------+-------------+---------------+-----------------+
| Running Shoes       |           2 |             2 |          100.00 |
| Wireless Headphones |           3 |             2 |           66.67 |
| Cotton Jacket       |           3 |             2 |           66.67 |
+---------------------+-------------+---------------+-----------------+
+-------------+---------------+-----------+---------------+
| customer_id | customer_name | return_id | reason        |
+-------------+---------------+-----------+---------------+
|           3 | Vikram Rao    |         2 | Size mismatch |
|           5 | Kabir Joshi   |         6 | Zipper broken |
+-------------+---------------+-----------+---------------+
+---------------+--------+--------------+
| store_name    | region | total_refund |
+---------------+--------+--------------+
| Bandra Outlet | West   |      3000.00 |
+---------------+--------+--------------+
+----------------+------------------+----------------+
| employee       | store_name       | manager        |
+----------------+------------------+----------------+
| Rohan Kulkarni | Indiranagar Mart | REGIONAL HEAD  |
| Priya Iyer     | Indiranagar Mart | Rohan Kulkarni |
| Arjun Nair     | Adyar Superstore | Rohan Kulkarni |
| Sneha Desai    | Bandra Outlet    | REGIONAL HEAD  |
| Karan Mehta    | Koregaon Store   | Sneha Desai    |
+----------------+------------------+----------------+
+------------------+
| not_in_row_count |
+------------------+
|                0 |
+------------------+
+-----------+---------------+
| return_id | reason        |
+-----------+---------------+
|         2 | Size mismatch |
|         6 | Zipper broken |
+-----------+---------------+
+------------------+--------+--------------+
| store_name       | region | store_refund |
+------------------+--------+--------------+
| Indiranagar Mart | South  |      2500.00 |
| Bandra Outlet    | West   |      3000.00 |
+------------------+--------+--------------+
+------------------+--------+--------------+
| store_name       | region | store_refund |
+------------------+--------+--------------+
| Indiranagar Mart | South  |      2500.00 |
| Bandra Outlet    | West   |      3000.00 |
+------------------+--------+--------------+
+---------------+-----------------+
| customer_name | customer_refund |
+---------------+-----------------+
| Vikram Rao    |         3000.00 |
| Aarav Shah    |         2500.00 |
+---------------+-----------------+
+---------------------+----------------+
| product_name        | product_refund |
+---------------------+----------------+
| Running Shoes       |        5200.00 |
| Wireless Headphones |        4300.00 |
+---------------------+----------------+

this file runs ten retail returns and refunds queries including return rates and employee managers.
it proves that not in returns zero rows with a null value and fixes it using not exists.
it also uses any, all, and two nested subqueries to compare stores, customers, and products.
*/
