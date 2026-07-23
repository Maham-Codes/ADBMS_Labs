CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON;

DECLARE
    v_emp_id     employees.employee_id%TYPE;
    v_salary     employees.salary%TYPE;
    v_annual     NUMBER;
BEGIN
    v_emp_id := &Enter_Employee_ID;

    SELECT salary
    INTO v_salary
    FROM employees
    WHERE employee_id = v_emp_id;

    v_annual := v_salary * 12;

    DBMS_OUTPUT.PUT_LINE('Monthly Salary: ' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Annual Salary: ' || v_annual);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found!');
END;
/