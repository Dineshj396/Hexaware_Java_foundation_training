DROP DATABASE IF EXISTS telecom_followup;
CREATE DATABASE telecom_followup;
USE telecom_followup;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(50) NOT NULL UNIQUE,
    plan_type VARCHAR(15) NOT NULL,
    validity_days INT NOT NULL,
    active_flag VARCHAR(3) NOT NULL DEFAULT 'YES'
) ENGINE=InnoDB;

CREATE TABLE subscribers (
    sub_id INT PRIMARY KEY AUTO_INCREMENT,
    sub_name VARCHAR(80) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    plan_id INT NOT NULL,
    balance DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    valid_until DATE NOT NULL,
    id_proof VARCHAR(30) NOT NULL,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
) ENGINE=InnoDB;

CREATE TABLE recharge_history (
    recharge_id INT PRIMARY KEY AUTO_INCREMENT,
    sub_id INT NOT NULL,
    plan_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    recharge_date DATE NOT NULL,
    FOREIGN KEY (sub_id) REFERENCES subscribers(sub_id),
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
) ENGINE=InnoDB;

CREATE TABLE notifications (
    notif_id INT PRIMARY KEY AUTO_INCREMENT,
    sub_id INT NOT NULL,
    method VARCHAR(15) NOT NULL,
    message VARCHAR(120) NOT NULL,
    FOREIGN KEY (sub_id) REFERENCES subscribers(sub_id)
) ENGINE=InnoDB;

INSERT INTO plans (plan_name, plan_type, validity_days, active_flag) VALUES
('Prepaid 199', 'PREPAID', 28, 'YES'),
('Prepaid 399', 'PREPAID', 56, 'YES'),
('Postpaid 599', 'POSTPAID', 30, 'YES'),
('Old Plan 99', 'PREPAID', 14, 'NO');

INSERT INTO subscribers (sub_name, phone, plan_id, balance, valid_until, id_proof) VALUES
('Aarav Patel', '9700000001', 1, 25.00, '2027-01-08', 'ID-XXXX-1001'),
('Diya Menon', '9700000002', 2, 120.00, '2027-02-10', 'ID-XXXX-1002'),
('Rohan Verma', '9700000003', 3, 0.00, '2027-01-30', 'ID-XXXX-1003'),
('Sneha Iyer', '9700000004', 1, 40.00, '2027-01-04', 'ID-XXXX-1004'),
('Kabir Joshi', '9700000005', 2, 15.00, '2027-01-02', 'ID-XXXX-1005');

INSERT INTO recharge_history (sub_id, plan_id, amount, recharge_date) VALUES
(1, 1, 199.00, '2026-12-10'),
(2, 2, 399.00, '2026-12-15'),
(4, 1, 199.00, '2026-12-08');

DELIMITER $$

CREATE PROCEDURE sp_seed_bulk_low_balance()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 150 DO
        INSERT INTO subscribers (sub_name, phone, plan_id, balance, valid_until, id_proof)
        VALUES (CONCAT('Bulk User ', i), CONCAT('971000', LPAD(i, 4, '0')), 1, 20.00, '2027-01-05', CONCAT('ID-BLK-', i));
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

CALL sp_seed_bulk_low_balance();
DROP PROCEDURE sp_seed_bulk_low_balance;

SELECT 'plans' AS table_name, COUNT(*) AS row_count FROM plans
UNION ALL
SELECT 'subscribers', COUNT(*) FROM subscribers
UNION ALL
SELECT 'recharge_history', COUNT(*) FROM recharge_history;

/*
output
+------------------+-----------+
| table_name       | row_count |
+------------------+-----------+
| plans            |         4 |
| subscribers      |       155 |
| recharge_history |         3 |
+------------------+-----------+

this file creates the telecom followup database with plans, subscribers, recharge_history, and notifications.
it adds five named subscribers plus 150 bulk prepaid low balance rows for timing tests.
the final query prints total row counts across the main tables to confirm setup.
*/
