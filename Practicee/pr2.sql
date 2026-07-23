CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

DECLARE
   v_emp_id employees.employee_id%TYPE;
   v_mgr_id employees.manager_id%TYPE;
   v_mgr_name employees.first_name%TYPE;

BEGIN
    v_emp_id := &Enter_Employee_ID;

    SELECT e.manager_id
    INTO v_mgr_id
    FROM employees e 
    WHERE e.employee_id = v_emp_id;

    IF v_mgr_id IS NULL THEN
    DBMS_OUTPUT.PUT_LINE('Emp has no Manager');
    ELSE
    SELECT first_name || ' ' || last_name
    INTO v_mgr_name 
    FROM employees 
    WHERE employee_id = v_mgr_id;
    DBMS_OUTPUT.PUT_LINE('Mgr ID: ' || v_mgr_id);
    DBMS_OUTPUT.PUT_LINE('Mgr Name: ' || v_mgr_name);
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN 
    DBMS_OUTPUT.PUT_LINE('Emp does not existt');
    WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);

END;
/

