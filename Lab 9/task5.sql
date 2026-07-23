CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE TRIGGER trg_prevent_dept_delete
BEFORE DELETE ON departments
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM employees
    WHERE department_id = :OLD.department_id;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Cannot delete department with employees!');
    END IF;
END;
/
BEGIN
    DELETE FROM departments
    WHERE department_id = 60;
    DBMS_OUTPUT.PUT_LINE('Department deleted successfully.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/