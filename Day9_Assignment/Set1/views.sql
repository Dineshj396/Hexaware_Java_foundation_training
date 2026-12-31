USE retail_fulfilment;

DROP VIEW IF EXISTS vw_order_summary;
CREATE VIEW vw_order_summary AS
SELECT o.order_id,
       o.customer_name,
       o.order_date,
       o.order_status,
       p.product_name,
       ol.quantity,
       p.selling_price,
       ol.line_total
FROM orders o
INNER JOIN order_lines ol ON o.order_id = ol.order_id
INNER JOIN products p ON ol.product_id = p.product_id;

DROP VIEW IF EXISTS vw_low_stock;
CREATE VIEW vw_low_stock AS
SELECT product_id,
       product_name,
       category,
       stock_qty,
       reorder_level
FROM products
WHERE stock_qty < reorder_level
  AND status = 'ACTIVE';

DROP VIEW IF EXISTS vw_active_products;
CREATE VIEW vw_active_products AS
SELECT product_id,
       product_name,
       category,
       cost_price,
       selling_price,
       supplier_name,
       stock_qty,
       reorder_level,
       status
FROM products
WHERE status = 'ACTIVE'
WITH CHECK OPTION;

SELECT * FROM vw_order_summary ORDER BY order_id;
SELECT * FROM vw_low_stock ORDER BY stock_qty;

UPDATE vw_active_products SET stock_qty = 28 WHERE product_id = 1;
SELECT product_id, product_name, stock_qty, status FROM vw_active_products WHERE product_id = 1;

INSERT INTO vw_active_products (product_name, category, cost_price, selling_price, supplier_name, stock_qty, reorder_level, status)
VALUES ('Blocked Item', 'Electronics', 100.00, 200.00, 'Test Co', 5, 5, 'INACTIVE');

/*
output
+----------+---------------+------------+--------------+----------------+----------+---------------+------------+
| order_id | customer_name | order_date | order_status | product_name   | quantity | selling_price | line_total |
+----------+---------------+------------+--------------+----------------+----------+---------------+------------+
|        1 | Aarav Patel   | 2026-12-20 | PENDING      | Wireless Mouse |        2 |        800.00 |    1600.00 |
|        2 | Diya Menon    | 2026-12-24 | PENDING      | Keyboard       |        1 |       1500.00 |    1500.00 |
|        3 | Rohan Verma   | 2026-12-29 | PENDING      | Cotton Shirt   |        1 |       1200.00 |    1200.00 |
|        4 | Sneha Iyer    | 2026-12-22 | SHIPPED      | Cotton Shirt   |        2 |       1200.00 |    2400.00 |
+----------+---------------+------------+--------------+----------------+----------+---------------+------------+
+------------+--------------+-------------+-----------+---------------+
| product_id | product_name | category    | stock_qty | reorder_level |
+------------+--------------+-------------+-----------+---------------+
|          3 | USB Hub      | Electronics |         4 |             8 |
|          2 | Keyboard     | Electronics |         6 |            10 |
+------------+--------------+-------------+-----------+---------------+
+------------+----------------+-----------+--------+
| product_id | product_name   | stock_qty | status |
+------------+----------------+-----------+--------+
|          1 | Wireless Mouse |        28 | ACTIVE |
+------------+----------------+-----------+--------+
ERROR 1369 (HY000) at line 49: CHECK OPTION failed 'retail_fulfilment.vw_active_products'

this file creates vw_order_summary hiding cost price and supplier name and vw_low_stock for reorders.
it also creates an updatable view vw_active_products with with check option.
the final insert tries to add an inactive product and fails with error 1369 as expected.
*/
