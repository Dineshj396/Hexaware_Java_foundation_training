USE retail_fulfilment;

DROP PROCEDURE IF EXISTS sp_followup_pending_cursor;

DELIMITER $$

CREATE PROCEDURE sp_followup_pending_cursor()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_order_id INT;
    DECLARE v_cur CURSOR FOR
        SELECT order_id
        FROM orders
        WHERE order_status = 'PENDING'
          AND DATEDIFF('2026-12-31', order_date) > 3;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN v_cur;
    read_loop: LOOP
        FETCH v_cur INTO v_order_id;
        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO order_followups (order_id, method, note)
        VALUES (v_order_id, 'CURSOR', 'Pending more than 3 days');
    END LOOP;
    CLOSE v_cur;
END$$

DELIMITER ;

TRUNCATE TABLE order_followups;
CALL sp_followup_pending_cursor();
SELECT * FROM order_followups ORDER BY followup_id;

INSERT INTO order_followups (order_id, method, note)
SELECT order_id, 'SET_BASED', 'Pending more than 3 days'
FROM orders
WHERE order_status = 'PENDING'
  AND DATEDIFF('2026-12-31', order_date) > 3;

SELECT * FROM order_followups ORDER BY followup_id;

/*
output
+-------------+----------+--------+--------------------------+
| followup_id | order_id | method | note                     |
+-------------+----------+--------+--------------------------+
|           1 |        1 | CURSOR | Pending more than 3 days |
|           2 |        2 | CURSOR | Pending more than 3 days |
+-------------+----------+--------+--------------------------+
+-------------+----------+-----------+--------------------------+
| followup_id | order_id | method    | note                     |
+-------------+----------+-----------+--------------------------+
|           1 |        1 | CURSOR    | Pending more than 3 days |
|           2 |        2 | CURSOR    | Pending more than 3 days |
|           3 |        1 | SET_BASED | Pending more than 3 days |
|           4 |        2 | SET_BASED | Pending more than 3 days |
+-------------+----------+-----------+--------------------------+

this file walks pending orders older than three days using a cursor with a not found handler.
it inserts follow up rows one by one and then performs the exact same task with one insert select.
both approaches produce the exact same follow up entries for orders 1 and 2.
*/
