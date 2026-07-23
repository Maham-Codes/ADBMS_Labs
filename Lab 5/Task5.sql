CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON;

DECLARE
    v_emp_id    employees.employee_id%TYPE;
    v_hire_date employees.hire_date%TYPE;
    v_years     NUMBER;
BEGIN
    v_emp_id := &Enter_Employee_ID;

    SELECT hire_date
    INTO v_hire_date
    FROM employees
    WHERE employee_id = v_emp_id;

    v_years := FLOOR(MONTHS_BETWEEN(SYSDATE, v_hire_date)/12);

    DBMS_OUTPUT.PUT_LINE('Employee ID: ' || v_emp_id);
    DBMS_OUTPUT.PUT_LINE('Years Worked: ' || v_years);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found!');
END;
/