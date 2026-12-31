USE insurance_renewal;

DROP PROCEDURE IF EXISTS sp_lapse_policies_cursor;

DELIMITER $$

CREATE PROCEDURE sp_lapse_policies_cursor(INOUT p_processed_count INT)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_policy_id INT;
    DECLARE v_cur CURSOR FOR
        SELECT policy_id
        FROM policies
        WHERE status = 'ACTIVE'
          AND premium_paid = 'NO'
          AND due_date < '2026-12-31';
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN v_cur;
    lapse_loop: LOOP
        FETCH v_cur INTO v_policy_id;
        IF v_done = 1 THEN
            LEAVE lapse_loop;
        END IF;

        UPDATE policies
        SET status = 'LAPSED'
        WHERE policy_id = v_policy_id;

        INSERT INTO renewal_audit (policy_id, action_type, note)
        VALUES (v_policy_id, 'LAPSED_CURSOR', 'Marked lapsed by cursor');

        SET p_processed_count = p_processed_count + 1;
    END LOOP;
    CLOSE v_cur;
END$$

DELIMITER ;

SET @cnt = 0;
CALL sp_lapse_policies_cursor(@cnt);
SELECT @cnt AS cursor_processed_count;
SELECT policy_id, policy_no, status, due_date FROM policies WHERE status = 'LAPSED';
SELECT * FROM renewal_audit ORDER BY audit_id;

UPDATE policies SET status = 'ACTIVE' WHERE policy_id IN (3, 4);

INSERT INTO renewal_audit (policy_id, action_type, note)
SELECT policy_id, 'LAPSED_SET', 'Marked lapsed by set query'
FROM policies
WHERE status = 'ACTIVE'
  AND premium_paid = 'NO'
  AND due_date < '2026-12-31';

UPDATE policies
SET status = 'LAPSED'
WHERE status = 'ACTIVE'
  AND premium_paid = 'NO'
  AND due_date < '2026-12-31';

SELECT policy_id, policy_no, status FROM policies WHERE status = 'LAPSED';
SELECT * FROM renewal_audit ORDER BY audit_id;

/*
output
+------------------------+
| cursor_processed_count |
+------------------------+
|                      2 |
+------------------------+
+-----------+-----------+--------+------------+
| policy_id | policy_no | status | due_date   |
+-----------+-----------+--------+------------+
|         3 | POL-103   | LAPSED | 2026-12-01 |
|         4 | POL-104   | LAPSED | 2026-12-10 |
+-----------+-----------+--------+------------+
+----------+-----------+---------------+-------------------------+
| audit_id | policy_id | action_type   | note                    |
+----------+-----------+---------------+-------------------------+
|        1 |         1 | RENEWED       | New premium: 18000.00   |
|        2 |         3 | LAPSED_CURSOR | Marked lapsed by cursor |
|        3 |         4 | LAPSED_CURSOR | Marked lapsed by cursor |
+----------+-----------+---------------+-------------------------+
+-----------+-----------+--------+
| policy_id | policy_no | status |
+-----------+-----------+--------+
|         3 | POL-103   | LAPSED |
|         4 | POL-104   | LAPSED |
+-----------+-----------+--------+
+----------+-----------+---------------+----------------------------+
| audit_id | policy_id | action_type   | note                       |
+----------+-----------+---------------+----------------------------+
|        1 |         1 | RENEWED       | New premium: 18000.00      |
|        2 |         3 | LAPSED_CURSOR | Marked lapsed by cursor    |
|        3 |         4 | LAPSED_CURSOR | Marked lapsed by cursor    |
|        4 |         3 | LAPSED_SET    | Marked lapsed by set query |
|        5 |         4 | LAPSED_SET    | Marked lapsed by set query |
+----------+-----------+---------------+----------------------------+

this file defines sp_lapse_policies_cursor using a not found handler and an inout running counter.
it marks unpaid overdue policies pol-103 and pol-104 as lapsed and logs each update to renewal_audit.
it then resets them and repeats the exact same update and logging with set based queries.
*/
