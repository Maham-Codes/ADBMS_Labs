CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE TABLE dept_transfer_log (
    log_id        NUMBER GENERATED ALWAYS AS IDENTITY,
    emp_id        NUMBER,
    old_dept      NUMBER,
    new_dept      NUMBER,
    change_date   DATE
);
CREATE OR REPLACE TRIGGER trg_department_change
AFTER UPDATE OF department_id ON employees
FOR EACH ROW
BEGIN
    IF :OLD.department_id != :NEW.department_id THEN
        INSERT INTO dept_transfer_log (emp_id, old_dept, new_dept, change_date)
        VALUES (:OLD.employee_id, :OLD.department_id, :NEW.department_id, SYSDATE);
    END IF;
END;
/
UPDATE employees
SET department_id = 60
WHERE employee_id = 101;

SELECT * FROM dept_transfer_log;