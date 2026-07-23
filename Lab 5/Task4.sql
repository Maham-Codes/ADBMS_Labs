CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON;

DECLARE
    v_emp_id     employees.employee_id%TYPE;
    v_manager_id employees.manager_id%TYPE;
    v_mgr_name   employees.first_name%TYPE;
BEGIN
    v_emp_id := &Enter_Employee_ID;

    SELECT manager_id
    INTO v_manager_id
    FROM employees
    WHERE employee_id = v_emp_id;

    IF v_manager_id IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('This employee has no manager.');
    ELSE
        SELECT first_name || ' ' || last_name
        INTO v_mgr_name
        FROM employees
        WHERE employee_id = v_manager_id;

        DBMS_OUTPUT.PUT_LINE('Manager: ' || v_mgr_name);
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found!');
END;
/