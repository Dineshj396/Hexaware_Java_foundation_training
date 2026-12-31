USE bank_balance_guard;

DROP TRIGGER IF EXISTS trg_before_account_update;
DROP TRIGGER IF EXISTS trg_after_txn_insert;
DROP TRIGGER IF EXISTS trg_after_txn_update;
DROP TRIGGER IF EXISTS trg_after_txn_delete;

DELIMITER $$

CREATE TRIGGER trg_before_account_update
BEFORE UPDATE ON accounts
FOR EACH ROW
BEGIN
    IF NEW.account_type = 'SAVINGS' AND NEW.balance < 0.00 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Savings account balance cannot be negative';
    END IF;
END$$

CREATE TRIGGER trg_after_txn_insert
AFTER INSERT ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO txn_audit (txn_id, action_type, old_amount, new_amount, changed_at)
    VALUES (NEW.txn_id, 'INSERT', NULL, NEW.amount, NOW());

    UPDATE accounts
    SET last_txn_date = NEW.txn_date
    WHERE account_id = NEW.account_id;
END$$

CREATE TRIGGER trg_after_txn_update
AFTER UPDATE ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO txn_audit (txn_id, action_type, old_amount, new_amount, changed_at)
    VALUES (NEW.txn_id, 'UPDATE', OLD.amount, NEW.amount, NOW());
END$$

CREATE TRIGGER trg_after_txn_delete
AFTER DELETE ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO txn_audit (txn_id, action_type, old_amount, new_amount, changed_at)
    VALUES (OLD.txn_id, 'DELETE', OLD.amount, NULL, NOW());
END$$

DELIMITER ;

SELECT TRIGGER_NAME, EVENT_MANIPULATION, ACTION_TIMING, EVENT_OBJECT_TABLE
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'bank_balance_guard'
ORDER BY TRIGGER_NAME;

/*
output
+---------------------------+--------------------+---------------+---------------------+
| TRIGGER_NAME              | EVENT_MANIPULATION | ACTION_TIMING | EVENT_OBJECT_TABLE  |
+---------------------------+--------------------+---------------+---------------------+
| trg_after_txn_delete      | DELETE             | AFTER         | account_transaction |
| trg_after_txn_insert      | INSERT             | AFTER         | account_transaction |
| trg_after_txn_update      | UPDATE             | AFTER         | account_transaction |
| trg_before_account_update | UPDATE             | BEFORE        | accounts            |
+---------------------------+--------------------+---------------+---------------------+

this file creates a before update trigger that blocks negative balances on savings accounts.
it adds after insert, update, and delete triggers on account_transaction to record audit history.
the after insert trigger also keeps the derived accounts.last_txn_date column up to date.
*/
