CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE TRIGGER trg_restrict_manager_update
BEFORE UPDATE OF manager_id ON employees
FOR EACH ROW
BEGIN
    IF :OLD.department_id = 90 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Manager cannot be changed for this department!');
    END IF;
END;
/

