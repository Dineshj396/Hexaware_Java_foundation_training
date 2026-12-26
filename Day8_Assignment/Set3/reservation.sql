USE retail_reservation;

SELECT product_id, product_name, stock_qty FROM products WHERE product_id IN (1, 3);

START TRANSACTION;
UPDATE products SET stock_qty = stock_qty - 2 WHERE product_id = 1;
INSERT INTO orders (customer_name, order_date, status) VALUES ('Aarav Patel', '2026-12-26', 'CONFIRMED');
SET @new_order_id = LAST_INSERT_ID();
INSERT INTO order_lines (order_id, product_id, quantity, line_total) VALUES (@new_order_id, 1, 2, 1600.00);
COMMIT;

SELECT product_id, product_name, stock_qty FROM products WHERE product_id IN (1, 3);
SELECT * FROM orders;
SELECT * FROM order_lines;

START TRANSACTION;
INSERT INTO orders (customer_name, order_date, status) VALUES ('Diya Menon', '2026-12-26', 'CONFIRMED');
SET @bad_order_id = LAST_INSERT_ID();
UPDATE products SET stock_qty = stock_qty - 999 WHERE product_id = 3;
INSERT INTO order_lines (order_id, product_id, quantity, line_total) VALUES (@bad_order_id, 3, 999, 2497500.00);
ROLLBACK;

SELECT product_id, product_name, stock_qty FROM products WHERE product_id IN (1, 3);
SELECT * FROM orders;
SELECT * FROM order_lines;

/*
output
+------------+-------------------+-----------+
| product_id | product_name      | stock_qty |
+------------+-------------------+-----------+
|          1 | Wireless Mouse    |        50 |
|          3 | Bluetooth Speaker |        10 |
+------------+-------------------+-----------+
+------------+-------------------+-----------+
| product_id | product_name      | stock_qty |
+------------+-------------------+-----------+
|          1 | Wireless Mouse    |        48 |
|          3 | Bluetooth Speaker |        10 |
+------------+-------------------+-----------+
+----------+---------------+------------+-----------+
| order_id | customer_name | order_date | status    |
+----------+---------------+------------+-----------+
|        1 | Aarav Patel   | 2026-12-26 | CONFIRMED |
+----------+---------------+------------+-----------+
+---------+----------+------------+----------+------------+
| line_id | order_id | product_id | quantity | line_total |
+---------+----------+------------+----------+------------+
|       1 |        1 |          1 |        2 |    1600.00 |
+---------+----------+------------+----------+------------+
ERROR 3819 (HY000) at line 19: Check constraint 'products_chk_1' is violated.
+------------+-------------------+-----------+
| product_id | product_name      | stock_qty |
+------------+-------------------+-----------+
|          1 | Wireless Mouse    |        48 |
|          3 | Bluetooth Speaker |        10 |
+------------+-------------------+-----------+
+----------+---------------+------------+-----------+
| order_id | customer_name | order_date | status    |
+----------+---------------+------------+-----------+
|        1 | Aarav Patel   | 2026-12-26 | CONFIRMED |
+----------+---------------+------------+-----------+
+---------+----------+------------+----------+------------+
| line_id | order_id | product_id | quantity | line_total |
+---------+----------+------------+----------+------------+
|       1 |        1 |          1 |        2 |    1600.00 |
+---------+----------+------------+----------+------------+

this file commits a valid order by reducing stock and inserting order and order_lines rows.
it then tries to order 999 speakers, triggering a check error and running rollback.
the final queries prove no partial order was saved and stock stayed at 48 and 10.
*/
