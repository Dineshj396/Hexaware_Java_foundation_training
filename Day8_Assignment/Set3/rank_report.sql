USE retail_reservation;

SELECT p.product_name,
       p.category,
       p.stock_qty
FROM products p
WHERE p.stock_qty < (
    SELECT AVG(p2.stock_qty)
    FROM products p2
    WHERE p2.category = p.category
)
ORDER BY p.category, p.stock_qty;

WITH product_totals AS (
    SELECT p.product_id,
           p.product_name,
           p.category,
           SUM(ms.sales_amount) AS total_sales
    FROM products p
    INNER JOIN monthly_sales ms ON p.product_id = ms.product_id
    GROUP BY p.product_id, p.product_name, p.category
),
ranked_products AS (
    SELECT category,
           product_name,
           total_sales,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY total_sales DESC) AS rn
    FROM product_totals
)
SELECT category,
       rn AS rank_no,
       product_name,
       total_sales
FROM ranked_products
WHERE rn <= 3
ORDER BY category, rn;

SELECT p.product_name,
       ms.sales_month,
       ms.sales_amount,
       LAG(ms.sales_amount) OVER (PARTITION BY p.product_id ORDER BY ms.sales_month) AS prev_month_sales,
       LEAD(ms.sales_amount) OVER (PARTITION BY p.product_id ORDER BY ms.sales_month) AS next_month_sales,
       ms.sales_amount - LAG(ms.sales_amount) OVER (PARTITION BY p.product_id ORDER BY ms.sales_month) AS mom_change
FROM monthly_sales ms
INNER JOIN products p ON ms.product_id = p.product_id
WHERE p.product_id IN (1, 5)
ORDER BY p.product_id, ms.sales_month;

/*
output
+-------------------+-------------+-----------+
| product_name      | category    | stock_qty |
+-------------------+-------------+-----------+
| Bluetooth Speaker | Electronics |        10 |
| Keyboard          | Electronics |        18 |
| Table Lamp        | Home        |         8 |
| Mixer Grinder     | Home        |        12 |
+-------------------+-------------+-----------+
+-------------+---------+-------------------+-------------+
| category    | rank_no | product_name      | total_sales |
+-------------+---------+-------------------+-------------+
| Electronics |       1 | Bluetooth Speaker |    82500.00 |
| Electronics |       2 | Keyboard          |    63000.00 |
| Electronics |       3 | Wireless Mouse    |    42000.00 |
| Home        |       1 | Mixer Grinder     |    96000.00 |
| Home        |       2 | Steam Iron        |    66600.00 |
| Home        |       3 | Electric Kettle   |    49200.00 |
+-------------+---------+-------------------+-------------+
+----------------+-------------+--------------+------------------+------------------+------------+
| product_name   | sales_month | sales_amount | prev_month_sales | next_month_sales | mom_change |
+----------------+-------------+--------------+------------------+------------------+------------+
| Wireless Mouse | 2026-10     |     12000.00 |             NULL |         16000.00 |       NULL |
| Wireless Mouse | 2026-11     |     16000.00 |         12000.00 |         14000.00 |    4000.00 |
| Wireless Mouse | 2026-12     |     14000.00 |         16000.00 |             NULL |   -2000.00 |
| Mixer Grinder  | 2026-10     |     32000.00 |             NULL |         28800.00 |       NULL |
| Mixer Grinder  | 2026-11     |     28800.00 |         32000.00 |         35200.00 |   -3200.00 |
| Mixer Grinder  | 2026-12     |     35200.00 |         28800.00 |             NULL |    6400.00 |
+----------------+-------------+--------------+------------------+------------------+------------+

this file finds products with stock below their category average using a correlated subquery.
it uses a cte with row_number and partition by to return the top three products per category.
it finishes with lag and lead to show month on month sales changes for sample products.
*/
