USE retail_price_audit;

DROP TRIGGER IF EXISTS trg_before_price_update;
DROP TRIGGER IF EXISTS trg_after_price_update;

DELIMITER $$

CREATE TRIGGER trg_before_price_update
BEFORE UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF NEW.selling_price < NEW.cost_price THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Selling price cannot be below cost price';
    END IF;
END$$

CREATE TRIGGER trg_after_price_update
AFTER UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF OLD.selling_price <> NEW.selling_price THEN
        INSERT INTO price_audit (product_id, old_price, new_price, changed_by, changed_at)
        VALUES (NEW.product_id, OLD.selling_price, NEW.selling_price, USER(), NOW());
    END IF;
END$$

DELIMITER ;

SELECT TRIGGER_NAME, EVENT_MANIPULATION, ACTION_TIMING, EVENT_OBJECT_TABLE
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'retail_price_audit'
ORDER BY TRIGGER_NAME;

/*
output
+-------------------------+--------------------+---------------+--------------------+
| TRIGGER_NAME            | EVENT_MANIPULATION | ACTION_TIMING | EVENT_OBJECT_TABLE |
+-------------------------+--------------------+---------------+--------------------+
| trg_after_price_update  | UPDATE             | AFTER         | product_price      |
| trg_before_price_update | UPDATE             | BEFORE        | product_price      |
+-------------------------+--------------------+---------------+--------------------+

this file creates a before update trigger that blocks selling prices below cost price.
it also creates an after update trigger that writes old price, new price, user, and time to price_audit.
the final query lists both triggers from information_schema.triggers.
*/
