USE retail_sales;

SELECT UPPER(p.product_name) AS product_name,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

SELECT c.customer_name,
       c.city,
       COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
HAVING COUNT(o.order_id) > 3;

SELECT c.city,
       ROUND(AVG(t.basket_value), 2) AS avg_basket_value
FROM customers c
JOIN (
    SELECT o.order_id, o.customer_id, SUM(oi.quantity * oi.unit_price) AS basket_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
) t ON c.customer_id = t.customer_id
GROUP BY c.city
ORDER BY avg_basket_value DESC;

SELECT o.order_id,
       CONCAT(c.customer_name, ' (', c.city, ')') AS customer_info,
       o.order_date,
       DATEDIFF('2026-12-24', o.order_date) AS days_unpaid
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments pay ON o.order_id = pay.order_id
WHERE pay.payment_id IS NULL
ORDER BY o.order_date;

SELECT c.customer_id,
       c.customer_name,
       c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT p.category,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue,
       ROUND(
           SUM(oi.quantity * oi.unit_price) * 100.0 /
           (SELECT SUM(quantity * unit_price) FROM order_items),
           2
       ) AS revenue_share_pct
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

SELECT o.order_date AS top_sales_day,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS day_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY day_sales DESC
LIMIT 1;

SELECT COUNT(*) AS total_rows,
       COUNT(discount) AS non_null_discounts,
       ROUND(SUM(discount), 2) AS sum_discount,
       ROUND(AVG(discount), 2) AS avg_ignoring_nulls,
       ROUND(AVG(COALESCE(discount, 0)), 2) AS avg_treating_null_as_zero
FROM orders;

/*
output
+-------------------+---------------+
| product_name      | total_revenue |
+-------------------+---------------+
| BLUETOOTH SPEAKER |      12500.00 |
| LAPTOP BAG        |       9000.00 |
| RUNNING SHOES     |       8400.00 |
| MIXER GRINDER     |       6400.00 |
| COTTON SHIRT      |       6000.00 |
+-------------------+---------------+
+-------------+---------------+
| sales_month | monthly_sales |
+-------------+---------------+
| 2026-10     |      12400.00 |
| 2026-11     |      19900.00 |
| 2026-12     |      10800.00 |
+-------------+---------------+
+---------------+-----------+--------------+
| customer_name | city      | total_orders |
+---------------+-----------+--------------+
| Aarav Mehta   | Bengaluru |            4 |
+---------------+-----------+--------------+
+-----------+------------------+
| city      | avg_basket_value |
+-----------+------------------+
| Mumbai    |         10700.00 |
| Bengaluru |          4720.00 |
| Chennai   |          4400.00 |
+-----------+------------------+
+----------+-------------------------+------------+-------------+
| order_id | customer_info           | order_date | days_unpaid |
+----------+-------------------------+------------+-------------+
|        7 | Sneha Iyer (Bengaluru)  | 2026-11-08 |          46 |
|        4 | Aarav Mehta (Bengaluru) | 2026-12-02 |          22 |
+----------+-------------------------+------------+-------------+
+-------------+---------------+--------+
| customer_id | customer_name | city   |
+-------------+---------------+--------+
|           6 | Nisha Roy     | Mumbai |
+-------------+---------------+--------+
+-------------+------------------+-------------------+
| category    | category_revenue | revenue_share_pct |
+-------------+------------------+-------------------+
| Electronics |         22300.00 |             51.74 |
| Clothing    |         14400.00 |             33.41 |
| Home        |          6400.00 |             14.85 |
+-------------+------------------+-------------------+
+---------------+-----------+
| top_sales_day | day_sales |
+---------------+-----------+
| 2026-11-08    |  16700.00 |
+---------------+-----------+
+------------+--------------------+--------------+--------------------+---------------------------+
| total_rows | non_null_discounts | sum_discount | avg_ignoring_nulls | avg_treating_null_as_zero |
+------------+--------------------+--------------+--------------------+---------------------------+
|          8 |                  5 |      1000.00 |             200.00 |                    125.00 |
+------------+--------------------+--------------+--------------------+---------------------------+

this file runs all eight retail sales reporting queries using joins, grouping, and having.
it formats output columns with upper, concat, datediff, date_format, and round functions.
the last query shows how null values affect count, sum, and avg compared with coalesce.
*/
