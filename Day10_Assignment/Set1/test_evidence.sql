USE retail_price_audit;

UPDATE product_price
SET selling_price = 850.00
WHERE product_id = 1;

UPDATE product_price
SET selling_price = selling_price + 100.00
WHERE category = 'Electronics';

SELECT product_id, product_name, cost_price, selling_price
FROM product_price
ORDER BY product_id;

SELECT audit_id, product_id, old_price, new_price, changed_by
FROM price_audit
ORDER BY audit_id;

UPDATE product_price
SET selling_price = 400.00
WHERE product_id = 1;

UPDATE product_price
SET selling_price = selling_price - 500.00
WHERE category = 'Electronics';

SELECT product_id, product_name, cost_price, selling_price
FROM product_price
ORDER BY product_id;

SELECT COUNT(*) AS total_audit_rows FROM price_audit;

/*
output
+------------+----------------+------------+---------------+
| product_id | product_name   | cost_price | selling_price |
+------------+----------------+------------+---------------+
|          1 | Wireless Mouse |     450.00 |        950.00 |
|          2 | Keyboard       |     900.00 |       1600.00 |
|          3 | USB Hub        |     300.00 |        700.00 |
|          4 | Cotton Shirt   |     650.00 |       1200.00 |
+------------+----------------+------------+---------------+
+----------+------------+-----------+-----------+----------------+
| audit_id | product_id | old_price | new_price | changed_by     |
+----------+------------+-----------+-----------+----------------+
|        1 |          1 |    800.00 |    850.00 | root@localhost |
|        2 |          1 |    850.00 |    950.00 | root@localhost |
|        3 |          2 |   1500.00 |   1600.00 | root@localhost |
|        4 |          3 |    600.00 |    700.00 | root@localhost |
+----------+------------+-----------+-----------+----------------+
ERROR 1644 (45000) at line 19: Selling price cannot be below cost price
ERROR 1644 (45000) at line 23: Selling price cannot be below cost price
+------------+----------------+------------+---------------+
| product_id | product_name   | cost_price | selling_price |
+------------+----------------+------------+---------------+
|          1 | Wireless Mouse |     450.00 |        950.00 |
|          2 | Keyboard       |     900.00 |       1600.00 |
|          3 | USB Hub        |     300.00 |        700.00 |
|          4 | Cotton Shirt   |     650.00 |       1200.00 |
+------------+----------------+------------+---------------+
+------------------+
| total_audit_rows |
+------------------+
|                4 |
+------------------+

this file tests valid single row and multi row price updates and prints all generated audit rows.
it then tests single row and multi row updates below cost price which fail with error 1644.
the final queries prove innodb rolled back the bad updates and left prices and audit count unchanged.
*/
