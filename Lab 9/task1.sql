CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE TABLE salary_audit (
    audit_id     NUMBER GENERATED ALWAYS AS IDENTITY,
    emp_id       NUMBER,
    old_salary   NUMBER(10,2),
    new_salary   NUMBER(10,2),
    changed_on   DATE
);

CREATE OR REPLACE TRIGGER trg_salary_update
AFTER UPDATE OF salary ON employees
FOR EACH ROW
BEGIN
    INSERT INTO salary_audit (emp_id, old_salary, new_salary, changed_on)
    VALUES (:OLD.employee_id, :OLD.salary, :NEW.salary, SYSDATE);
END;
/

SELECT trigger_name, status
FROM user_triggers
WHERE trigger_name = 'TRG_SALARY_UPDATE';

UPDATE employees
SET salary = salary + 1000
WHERE employee_id = 101;

SELECT * FROM salary_audit;