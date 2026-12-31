USE retail_fulfilment;

DROP FUNCTION IF EXISTS fn_order_total_with_tax;
DROP PROCEDURE IF EXISTS sp_place_order;

DELIMITER $$

CREATE FUNCTION fn_order_total_with_tax(p_subtotal DECIMAL(12,2), p_tax_rate DECIMAL(5,2))
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    RETURN ROUND(p_subtotal + (p_subtotal * p_tax_rate / 100), 2);
END$$

CREATE PROCEDURE sp_place_order(
    IN p_customer VARCHAR(80),
    IN p_product_id INT,
    IN p_qty INT,
    OUT p_order_id INT
)
BEGIN
    DECLARE v_stock INT;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_total DECIMAL(12,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET p_order_id = NULL;

    START TRANSACTION;
    SELECT stock_qty, selling_price
    INTO v_stock, v_price
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    IF p_qty <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order quantity must be positive';
    END IF;

    IF v_stock IS NULL OR v_stock < p_qty THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient stock to place order';
    END IF;

    SET v_total = v_price * p_qty;

    INSERT INTO orders (customer_name, order_date, subtotal, order_status)
    VALUES (p_customer, '2026-12-31', v_total, 'CONFIRMED');

    SET p_order_id = LAST_INSERT_ID();

    INSERT INTO order_lines (order_id, product_id, quantity, line_total)
    VALUES (p_order_id, p_product_id, p_qty, v_total);

    UPDATE products
    SET stock_qty = stock_qty - p_qty
    WHERE product_id = p_product_id;

    COMMIT;
END$$

DELIMITER ;

SELECT order_id,
       customer_name,
       subtotal,
       fn_order_total_with_tax(subtotal, 18.00) AS total_with_18pct_gst
FROM orders
ORDER BY order_id;

SET @new_oid = 0;
CALL sp_place_order('Meera Nair', 1, 3, @new_oid);
SELECT @new_oid AS created_order_id;
SELECT product_id, product_name, stock_qty FROM products WHERE product_id = 1;

SET @fail_oid = 0;
CALL sp_place_order('Kabir Joshi', 2, 50, @fail_oid);
SELECT product_id, product_name, stock_qty FROM products WHERE product_id = 2;

/*
output
+----------+---------------+----------+----------------------+
| order_id | customer_name | subtotal | total_with_18pct_gst |
+----------+---------------+----------+----------------------+
|        1 | Aarav Patel   |  1600.00 |              1888.00 |
|        2 | Diya Menon    |  1500.00 |              1770.00 |
|        3 | Rohan Verma   |  1200.00 |              1416.00 |
|        4 | Sneha Iyer    |  2400.00 |              2832.00 |
+----------+---------------+----------+----------------------+
+------------------+
| created_order_id |
+------------------+
|                5 |
+------------------+
+------------+----------------+-----------+
| product_id | product_name   | stock_qty |
+------------+----------------+-----------+
|          1 | Wireless Mouse |        25 |
+------------+----------------+-----------+
ERROR 1644 (45000) at line 81: Insufficient stock to place order
+------------+--------------+-----------+
| product_id | product_name | stock_qty |
+------------+--------------+-----------+
|          2 | Keyboard     |         6 |
+------------+--------------+-----------+

this file defines fn_order_total_with_tax and uses it inside a select query for 18 percent gst.
it defines sp_place_order with in and out parameters, transaction control, and an exit handler.
calling it with too much quantity raises sqlstate 45000 and rolls back leaving stock unchanged.
*/
