USE telecom_followup;

DROP PROCEDURE IF EXISTS sp_notify_low_balance_cursor;

DELIMITER $$

CREATE PROCEDURE sp_notify_low_balance_cursor()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_sub_id INT;
    DECLARE v_cur CURSOR FOR
        SELECT s.sub_id
        FROM subscribers s
        INNER JOIN plans p ON s.plan_id = p.plan_id
        WHERE p.plan_type = 'PREPAID'
          AND s.balance < 50.00;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN v_cur;
    notify_loop: LOOP
        FETCH v_cur INTO v_sub_id;
        IF v_done = 1 THEN
            LEAVE notify_loop;
        END IF;
        INSERT INTO notifications (sub_id, method, message)
        VALUES (v_sub_id, 'CURSOR', 'Balance below 50 units');
    END LOOP;
    CLOSE v_cur;
END$$

DELIMITER ;

TRUNCATE TABLE notifications;
SET @t1 = NOW(6);
CALL sp_notify_low_balance_cursor();
SET @t2 = NOW(6);
SELECT 'CURSOR' AS method,
       COUNT(*) AS rows_inserted,
       TIMESTAMPDIFF(MICROSECOND, @t1, @t2) AS elapsed_us
FROM notifications;

TRUNCATE TABLE notifications;
SET @t3 = NOW(6);
INSERT INTO notifications (sub_id, method, message)
SELECT s.sub_id, 'SET_BASED', 'Balance below 50 units'
FROM subscribers s
INNER JOIN plans p ON s.plan_id = p.plan_id
WHERE p.plan_type = 'PREPAID'
  AND s.balance < 50.00;
SET @t4 = NOW(6);
SELECT 'SET_BASED' AS method,
       COUNT(*) AS rows_inserted,
       TIMESTAMPDIFF(MICROSECOND, @t3, @t4) AS elapsed_us
FROM notifications;

/*
output
+--------+---------------+------------+
| method | rows_inserted | elapsed_us |
+--------+---------------+------------+
| CURSOR |           152 |     178963 |
+--------+---------------+------------+
+-----------+---------------+------------+
| method    | rows_inserted | elapsed_us |
+-----------+---------------+------------+
| SET_BASED |           152 |       9848 |
+-----------+---------------+------------+

this file inserts notifications for 152 low balance prepaid subscribers using a cursor loop.
it repeats the exact same insert with a single set based insert select statement.
the timing output shows the set based insert finished over 18 times faster than the cursor.
*/
