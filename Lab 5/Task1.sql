CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON;

DECLARE
   v_employee_id EMPLOYEES.EMPLOYEE_ID%TYPE;  
   v_first_name EMPLOYEES.FIRST_NAME%TYPE;
   v_last_name EMPLOYEES.LAST_NAME%TYPE;
   v_salary EMPLOYEES.SALARY%TYPE;
   v_department_id EMPLOYEES.DEPARTMENT_ID%TYPE;
   v_department_name DEPARTMENTS.DEPARTMENT_NAME%TYPE;
BEGIN
   v_employee_id := &Enter_Employee_ID;
   SELECT e.first_name, e.last_name, e.salary, e.department_id, d.department_name
   INTO v_first_name, v_last_name, v_salary, v_department_id, v_department_name
   FROM EMPLOYEES e
   LEFT JOIN DEPARTMENTS d ON e.department_id = d.department_id
   WHERE e.EMPLOYEE_ID = v_employee_id;
   
   DBMS_OUTPUT.PUT_LINE('Employee ID: ' || v_employee_id);
   DBMS_OUTPUT.PUT_LINE('Name: ' || v_first_name || ' ' || v_last_name);
   DBMS_OUTPUT.PUT_LINE('Salary: $' || v_salary);
   DBMS_OUTPUT.PUT_LINE('Department ID: ' || v_department_id);
   DBMS_OUTPUT.PUT_LINE('Department Name: ' || v_department_name);
   
EXCEPTION
   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('No employee found with ID ' || v_employee_id);
   WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/