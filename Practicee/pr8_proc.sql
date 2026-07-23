CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE inproc(p_empid IN NUMBER, p_bonus IN NUMBER) AS
BEGIN
    UPDATE employees
    SET salary = salary +  p_bonus
    WHERE employee_id = p_empid;
END;
/

CREATE OR REPLACE PROCEDURE outproc(p_empid IN NUMBER, p_sal OUT NUMBER) AS
BEGIN
    SELECT salary
    INTO p_sal
    FROM EMPLOYEES
    WHERE employee_id = p_empid;
END;
/

CREATE OR REPLACE PROCEDURE inout(p_empid IN NUMBER, p_inc IN OUT NUMBER) AS
BEGIN
    UPDATE employees
    SET salary = salary + p_inc
    WHERE employee_id = p_empid;

    SELECT salary INTO p_inc
    FROM employees
    WHERE employee_id = p_empid;
END;
/

CREATE OR REPLACE PROCEDURE dyna(p_table IN NUMBER, p_col IN NUMBER, p_value IN NUMBER) AS
v_sql VARCHAR2(100);
BEGIN
    v_sql := 'UPDATE ' || p_table || ' SET ' || p_col || ' = ' || p_col || '+ :1';
    EXECUTE IMMEDIATE v_sql USING p_value;

END;
/

