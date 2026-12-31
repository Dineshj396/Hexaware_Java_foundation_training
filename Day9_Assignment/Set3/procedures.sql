USE telecom_followup;

DROP FUNCTION IF EXISTS fn_validity_days_left;
DROP PROCEDURE IF EXISTS sp_recharge;

DELIMITER $$

CREATE FUNCTION fn_validity_days_left(p_valid_until DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_days INT;
    SET v_days = DATEDIFF(p_valid_until, '2026-12-31');
    IF v_days < 0 THEN
        RETURN 0;
    END IF;
    RETURN v_days;
END$$

CREATE PROCEDURE sp_recharge(
    IN p_sub_id INT,
    IN p_plan_id INT,
    IN p_amount DECIMAL(10,2),
    OUT p_new_balance DECIMAL(10,2)
)
BEGIN
    DECLARE v_active VARCHAR(3);
    DECLARE v_valid_days INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET p_new_balance = NULL;

    START TRANSACTION;
    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Recharge amount must be greater than zero';
    END IF;

    SELECT active_flag, validity_days
    INTO v_active, v_valid_days
    FROM plans
    WHERE plan_id = p_plan_id;

    IF v_active IS NULL OR v_active <> 'YES' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Selected plan is inactive or invalid';
    END IF;

    UPDATE subscribers
    SET balance = balance + p_amount,
        plan_id = p_plan_id,
        valid_until = DATE_ADD('2026-12-31', INTERVAL v_valid_days DAY)
    WHERE sub_id = p_sub_id;

    INSERT INTO recharge_history (sub_id, plan_id, amount, recharge_date)
    VALUES (p_sub_id, p_plan_id, p_amount, '2026-12-31');

    SELECT balance INTO p_new_balance
    FROM subscribers
    WHERE sub_id = p_sub_id;

    COMMIT;
END$$

DELIMITER ;

SELECT sub_id,
       sub_name,
       balance,
       valid_until,
       fn_validity_days_left(valid_until) AS days_left
FROM subscribers
WHERE sub_id <= 5
ORDER BY sub_id;

SET @bal = 0.00;
CALL sp_recharge(1, 1, 199.00, @bal);
SELECT @bal AS new_balance_after_recharge;

SET @bad_bal = 0.00;
CALL sp_recharge(1, 1, -50.00, @bad_bal);

/*
output
+--------+-------------+---------+-------------+-----------+
| sub_id | sub_name    | balance | valid_until | days_left |
+--------+-------------+---------+-------------+-----------+
|      1 | Aarav Patel |   25.00 | 2027-01-08  |         8 |
|      2 | Diya Menon  |  120.00 | 2027-02-10  |        41 |
|      3 | Rohan Verma |    0.00 | 2027-01-30  |        30 |
|      4 | Sneha Iyer  |   40.00 | 2027-01-04  |         4 |
|      5 | Kabir Joshi |   15.00 | 2027-01-02  |         2 |
+--------+-------------+---------+-------------+-----------+
+----------------------------+
| new_balance_after_recharge |
+----------------------------+
|                     224.00 |
+----------------------------+
ERROR 1644 (45000) at line 84: Recharge amount must be greater than zero

this file creates fn_validity_days_left and uses it in a subscriber validity report.
it defines sp_recharge with amount and plan checks, an exit handler, and an out new balance parameter.
calling it with a negative amount triggers sqlstate 45000 and rolls back cleanly.
*/
