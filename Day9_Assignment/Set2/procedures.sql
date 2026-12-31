USE insurance_renewal;

DROP FUNCTION IF EXISTS fn_premium_with_no_claim_discount;
DROP PROCEDURE IF EXISTS sp_renew_policy;

DELIMITER $$

CREATE FUNCTION fn_premium_with_no_claim_discount(p_base_premium DECIMAL(10,2), p_has_claim INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    IF p_has_claim = 0 THEN
        RETURN ROUND(p_base_premium * 0.90, 2);
    END IF;
    RETURN ROUND(p_base_premium, 2);
END$$

CREATE PROCEDURE sp_renew_policy(IN p_policy_id INT)
BEGIN
    DECLARE v_status VARCHAR(15);
    DECLARE v_pending_claim INT;
    DECLARE v_base DECIMAL(10,2);
    DECLARE v_has_claim INT;
    DECLARE v_new_premium DECIMAL(10,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT status, pending_claim, base_premium, has_claim
    INTO v_status, v_pending_claim, v_base, v_has_claim
    FROM policies
    WHERE policy_id = p_policy_id
    FOR UPDATE;

    IF v_status IS NULL OR v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only active policies can be renewed';
    END IF;

    IF v_pending_claim = 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot renew policy with a pending claim';
    END IF;

    SET v_new_premium = fn_premium_with_no_claim_discount(v_base, v_has_claim);

    UPDATE policies
    SET current_premium = v_new_premium,
        due_date = DATE_ADD(due_date, INTERVAL 1 YEAR),
        premium_paid = 'YES'
    WHERE policy_id = p_policy_id;

    INSERT INTO renewal_audit (policy_id, action_type, note)
    VALUES (p_policy_id, 'RENEWED', CONCAT('New premium: ', v_new_premium));

    COMMIT;
END$$

DELIMITER ;

SELECT policy_no,
       product_name,
       base_premium,
       has_claim,
       fn_premium_with_no_claim_discount(base_premium, has_claim) AS renewal_quote
FROM policies
ORDER BY policy_id;

CALL sp_renew_policy(1);
SELECT policy_id, policy_no, current_premium, due_date, premium_paid FROM policies WHERE policy_id = 1;
SELECT * FROM renewal_audit;

CALL sp_renew_policy(2);

/*
output
+-----------+---------------+--------------+-----------+---------------+
| policy_no | product_name  | base_premium | has_claim | renewal_quote |
+-----------+---------------+--------------+-----------+---------------+
| POL-101   | Health Shield |     20000.00 |         0 |      18000.00 |
| POL-102   | Motor Guard   |     15000.00 |         1 |      15000.00 |
| POL-103   | Life Protect  |     25000.00 |         0 |      22500.00 |
| POL-104   | Home Safe     |     12000.00 |         0 |      10800.00 |
| POL-105   | Health Shield |     18000.00 |         0 |      16200.00 |
+-----------+---------------+--------------+-----------+---------------+
+-----------+-----------+-----------------+------------+--------------+
| policy_id | policy_no | current_premium | due_date   | premium_paid |
+-----------+-----------+-----------------+------------+--------------+
|         1 | POL-101   |        18000.00 | 2028-01-10 | YES          |
+-----------+-----------+-----------------+------------+--------------+
+----------+-----------+-------------+-----------------------+
| audit_id | policy_id | action_type | note                  |
+----------+-----------+-------------+-----------------------+
|        1 |         1 | RENEWED     | New premium: 18000.00 |
+----------+-----------+-------------+-----------------------+
ERROR 1644 (45000) at line 75: Cannot renew policy with a pending claim

this file creates fn_premium_with_no_claim_discount applying a ten percent discount when no claim occurred.
it creates sp_renew_policy with status and pending claim checks, premium recalculation, and audit logging.
renewing pol-101 succeeds with a discounted premium while pol-102 fails with error 1644.
*/
