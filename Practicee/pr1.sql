CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

DECLARE
   v_emp_id EMPLOYEES.EMPLOYEE_ID%TYPE;
   v_first_name EMPLOYEES.FIRST_NAME%TYPE;
   v_last_name EMPLOYEES.LAST_NAME%TYPE;
   v_salary EMPLOYEES.SALARY%TYPE;
   v_dep_id DEPARTMENTS.DEPARTMENT_ID%TYPE;
   v_dep_name DEPARTMENTS.DEPARTMENT_NAME%TYPE;

BEGIN
    v_emp_id := &Enter_Employee_ID;
    SELECT e.first_name,e.last_name,e.salary,d.department_id,d.department_name
    INTO v_first_name,v_last_name,v_salary,v_dep_id,v_dep_name
    FROM EMPLOYEES e
    LEFT JOIN DEPARTMENTS d
    ON e.department_id=d.department_id
    WHERE e.employee_id = v_emp_id;

    DBMS_OUTPUT.PUT_LINE('Emp ID:' || v_emp_id);
    DBMS_OUTPUT.PUT_LINE('Name:' || v_first_name || ' ' || v_last_name);
    DBMS_OUTPUT.PUT_LINE('Salary:' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Dep ID:' || v_dep_id);
    DBMS_OUTPUT.PUT_LINE('Dep Name:' || v_dep_name);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Emp does not exist');
    WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Error:' || SQLERRM);


END;
/