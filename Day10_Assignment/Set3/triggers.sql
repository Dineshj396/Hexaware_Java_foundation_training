USE hospital_capacity;

DROP TRIGGER IF EXISTS trg_before_admission_insert;
DROP TRIGGER IF EXISTS trg_after_admission_insert;
DROP TRIGGER IF EXISTS trg_after_admission_update;
DROP TRIGGER IF EXISTS trg_after_admission_delete;

DELIMITER $$

CREATE TRIGGER trg_before_admission_insert
BEFORE INSERT ON admissions
FOR EACH ROW
BEGIN
    DECLARE v_cap INT;
    DECLARE v_occ INT;

    IF NEW.status = 'ADMITTED' THEN
        SELECT capacity, occupied_beds
        INTO v_cap, v_occ
        FROM wards
        WHERE ward_id = NEW.ward_id
        FOR UPDATE;

        IF v_occ >= v_cap THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Ward is at full bed capacity';
        END IF;
    END IF;
END$$

CREATE TRIGGER trg_after_admission_insert
AFTER INSERT ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit (admission_id, action_type, old_status, new_status, changed_at)
    VALUES (NEW.admission_id, 'INSERT', NULL, NEW.status, NOW());

    IF NEW.status = 'ADMITTED' THEN
        UPDATE wards
        SET occupied_beds = occupied_beds + 1
        WHERE ward_id = NEW.ward_id;
    END IF;
END$$

CREATE TRIGGER trg_after_admission_update
AFTER UPDATE ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit (admission_id, action_type, old_status, new_status, changed_at)
    VALUES (NEW.admission_id, 'UPDATE', OLD.status, NEW.status, NOW());

    IF OLD.status = 'ADMITTED' AND NEW.status = 'DISCHARGED' THEN
        UPDATE wards
        SET occupied_beds = occupied_beds - 1
        WHERE ward_id = NEW.ward_id;
    END IF;
END$$

CREATE TRIGGER trg_after_admission_delete
AFTER DELETE ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit (admission_id, action_type, old_status, new_status, changed_at)
    VALUES (OLD.admission_id, 'DELETE', OLD.status, NULL, NOW());

    IF OLD.status = 'ADMITTED' THEN
        UPDATE wards
        SET occupied_beds = occupied_beds - 1
        WHERE ward_id = OLD.ward_id;
    END IF;
END$$

DELIMITER ;

SELECT TRIGGER_NAME, EVENT_MANIPULATION, ACTION_TIMING, EVENT_OBJECT_TABLE
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_capacity'
ORDER BY TRIGGER_NAME;

/*
output
+-----------------------------+--------------------+---------------+--------------------+
| TRIGGER_NAME                | EVENT_MANIPULATION | ACTION_TIMING | EVENT_OBJECT_TABLE |
+-----------------------------+--------------------+---------------+--------------------+
| trg_after_admission_delete  | DELETE             | AFTER         | admissions         |
| trg_after_admission_insert  | INSERT             | AFTER         | admissions         |
| trg_after_admission_update  | UPDATE             | AFTER         | admissions         |
| trg_before_admission_insert | INSERT             | BEFORE        | admissions         |
+-----------------------------+--------------------+---------------+--------------------+

this file creates a before insert trigger that blocks new admissions when a ward is already full.
it adds after insert, update, and delete triggers to write admission_audit rows and sync occupied_beds.
the final query lists all four triggers from information_schema.triggers.
*/
