CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON;

DECLARE
    v_emp_id     employees.employee_id%TYPE;
    v_first_name employees.first_name%TYPE;
    v_last_name  employees.last_name%TYPE;
    v_salary     employees.salary%TYPE;
    v_bonus      NUMBER;
BEGIN
    v_emp_id := &Enter_Employee_ID;

    SELECT first_name, last_name, salary
    INTO v_first_name, v_last_name, v_salary
    FROM employees
    WHERE employee_id = v_emp_id;

    v_bonus := v_salary * 0.2;

    DBMS_OUTPUT.PUT_LINE('Employee: ' || v_first_name || ' ' || v_last_name);
    DBMS_OUTPUT.PUT_LINE('Estimated Bonus: ' || v_bonus);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found!');
END;
/