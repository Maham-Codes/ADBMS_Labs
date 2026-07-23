CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

CREATE OR REPLACE TRIGGER dmlTrig
BEFORE INSERT ON EMPLOYEES
FOR EACH ROW
BEGIN
   IF :NEW.salary < 0
   THEN DBMS_OUTPUT.PUT_LINE('Sal cant be neg');
   ELSE
   DBMS_OUTPUT.PUT_LINE('Old sal: ' || :OLD.salary || ' ' || 'New sal: ' || :NEW.salary);
   END IF;

END;
/

CREATE OR REPLACE TRIGGER sysTrig
AFTER LOGON ON DATABASE
BEGIN
    DBMS_OUTPUT.PUT_LINE('Somebody logged in');
END;
/
CREATE OR REPLACE TRIGGER compTrig
FOR UPDATE ON EMPLOYEES
COMPOUND TRIGGER

TYPE emp_table_type IS TABLE OF employees.employee_id%TYPE;
emp_ids emp_table_type := emp_table_type();


    BEFORE STATEMENT IS 
    BEGIN
       DBMS_OUTPUT.PUT_LINE('Before stat');
    END BEFORE STATEMENT;

    BEFORE EACH ROW IS 
    BEGIN
      emp_ids.EXTEND;
      emp_ids(emp_ids.COUNT) := :NEW.employee_id;
    END BEFORE EACH ROW;

    AFTER EACH ROW IS 
    BEGIN
      DBMS_OUTPUT.PUT_LINE('emp added: '|| :NEW.employee_id);
    END AFTER EACH ROW;

    AFTER STATEMENT IS 
    BEGIN
      DBMS_OUTPUT.PUT_LINE('after stat');
    END AFTER STATEMENT;

END compTrig;
/


CREATE OR REPLACE TRIGGER insteadTrig
INSTEAD OF INSERT ON empView
FOR EACH ROW
BEGIN
    INSERT INTO EMPLOYEES(emp_id, name, salary)
    VALUES(:NEW.emp_id, :NEW.name, :NEW.salary);

END;
/





 CREATE OR REPLACE TRIGGER empTrig
 FOR UPDATE ON EMPLOYEES
 COMPOUND TRIGGER

 TYPE emp_tab IS TABLE OF employees.employee_id%TYPE;
 emp_ids emp_tab := emp_tab();

 BEFORE STATEMENT IS
 BEGIN
    DBMS_OUTPUT.PUT_LINE('Counting rows updated');
END BEFORE STATEMENT;

BEFORE EACH ROW IS
BEGIN
    emp_ids.EXTEND;
    emp_ids(emp_ids.COUNT) := :NEW.employee_id;
END BEFORE EACH ROW;

AFTER EACH ROW IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Row added: ' || :NEW.employee_id);
END AFTER EACH ROW;

AFTER STATEMENT IS 
BEGIN
    DBMS_OUTPUT.PUT_LINE('Total Rows Added: ' || emp_ids.COUNT);
END AFTER STATEMENT;

END empTrig;


