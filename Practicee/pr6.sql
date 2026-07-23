CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON 

DECLARE
    v_emp_id employees.employee_id%TYPE;
    v_salary employees.salary%TYPE;
    v_new_salary employees.salary%TYPE;

BEGIN
    v_emp_id := &Enter_Employee_ID;
    SELECT salary
    INTO v_salary
    FROM employees
    where employee_id = v_emp_id; 

    IF v_salary <= 5000
    THEN v_new_salary := v_salary + (v_salary*0.10);
    ELSE
        v_new_salary := v_salary;
    END IF;

    DBMS_OUTPUT.PUT_LINE('Emp ID: ' || v_emp_id);
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_new_salary);
EXCEPTION 
    WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Emp Not FOund');

END;
/

