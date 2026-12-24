USE retail_inventory;

SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 3;

UPDATE suppliers
SET supplier_phone = '9876509999'
WHERE supplier_id = 3;

SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 3;

SELECT sku, product_name, is_discontinued FROM products WHERE is_discontinued = 'YES';

DELETE FROM inventory WHERE sku IN ('SKU-011', 'SKU-012');
DELETE FROM products WHERE is_discontinued = 'YES';

SELECT sku, product_name, is_discontinued FROM products;

INSERT INTO products (sku, product_name, category_id, supplier_id, reorder_level, is_discontinued)
VALUES ('SKU-001', 'Duplicate Mouse', 1, 1, 10, 'NO');

INSERT INTO products (sku, product_name, category_id, supplier_id, reorder_level, is_discontinued)
VALUES ('SKU-099', 'Bad Category Item', 999, 1, 10, 'NO');

INSERT INTO inventory (sku, warehouse_id, quantity)
VALUES ('SKU-001', 2, -5);

INSERT INTO products (sku, product_name, category_id, supplier_id, reorder_level, is_discontinued)
VALUES ('SKU-100', NULL, 1, 1, 10, 'NO');

SHOW DATABASES;

SELECT TABLE_SCHEMA, COUNT(*) AS table_count
FROM information_schema.TABLES
WHERE TABLE_SCHEMA IN ('information_schema', 'mysql', 'performance_schema', 'sys')
GROUP BY TABLE_SCHEMA
ORDER BY TABLE_SCHEMA;

ANALYZE TABLE categories, suppliers, warehouses, products, inventory;

SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory'
ORDER BY TABLE_NAME;

/*
output
+-------------+---------------+----------------+
| supplier_id | supplier_name | supplier_phone |
+-------------+---------------+----------------+
|           3 | Prime Goods   | 9876501003     |
+-------------+---------------+----------------+
+-------------+---------------+----------------+
| supplier_id | supplier_name | supplier_phone |
+-------------+---------------+----------------+
|           3 | Prime Goods   | 9876509999     |
+-------------+---------------+----------------+
+---------+-----------------+-----------------+
| sku     | product_name    | is_discontinued |
+---------+-----------------+-----------------+
| SKU-011 | Wired Earphones | YES             |
| SKU-012 | Old Wall Clock  | YES             |
+---------+-----------------+-----------------+
+---------+------------------+-----------------+
| sku     | product_name     | is_discontinued |
+---------+------------------+-----------------+
| SKU-001 | Wireless Mouse   | NO              |
| SKU-002 | Basmati Rice 5kg | NO              |
| SKU-003 | A4 Notebook Pack | NO              |
| SKU-004 | Electric Kettle  | NO              |
| SKU-005 | Cotton T-Shirt   | NO              |
| SKU-006 | Running Shoes    | NO              |
| SKU-007 | Herbal Shampoo   | NO              |
| SKU-008 | Cricket Bat      | NO              |
| SKU-009 | Steel Flask      | NO              |
| SKU-010 | Building Blocks  | NO              |
+---------+------------------+-----------------+
ERROR 1062 (23000) at line 18: Duplicate entry 'SKU-001' for key 'products.PRIMARY'
ERROR 1452 (23000) at line 21: Cannot add or update a child row: a foreign key constraint fails (`retail_inventory`.`products`, CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE RESTRICT ON UPDATE CASCADE)
ERROR 3819 (HY000) at line 24: Check constraint 'chk_quantity_non_neg' is violated.
ERROR 1048 (23000) at line 27: Column 'product_name' cannot be null
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| retail_inventory   |
| sys                |
+--------------------+
+--------------------+-------------+
| TABLE_SCHEMA       | table_count |
+--------------------+-------------+
| information_schema |          79 |
| mysql              |          38 |
| performance_schema |         111 |
| sys                |         101 |
+--------------------+-------------+
+-----------------------------+---------+----------+----------+
| Table                       | Op      | Msg_type | Msg_text |
+-----------------------------+---------+----------+----------+
| retail_inventory.categories | analyze | status   | OK       |
| retail_inventory.suppliers  | analyze | status   | OK       |
| retail_inventory.warehouses | analyze | status   | OK       |
| retail_inventory.products   | analyze | status   | OK       |
| retail_inventory.inventory  | analyze | status   | OK       |
+-----------------------------+---------+----------+----------+
+------------+--------+------------+
| TABLE_NAME | ENGINE | TABLE_ROWS |
+------------+--------+------------+
| categories | InnoDB |         10 |
| inventory  | InnoDB |         10 |
| products   | InnoDB |         10 |
| suppliers  | InnoDB |         10 |
| warehouses | InnoDB |         10 |
+------------+--------+------------+

this file updates a supplier phone number and deletes discontinued skus with before and after checks.
it runs four bad inserts that fail for duplicate key, missing parent, negative quantity, and null name.
it also lists the mysql system databases and checks table engines and row counts from information_schema.
*/
