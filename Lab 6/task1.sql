CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

DECLARE
  v_emp_id EMPLOYEES.EMPLOYEE_ID%TYPE;
  v_emp_name EMPLOYEES.FIRST_NAME%TYPE;
  v_emp_hire EMPLOYEES.HIRE_DATE%TYPE;
  v_years NUMBER;
BEGIN
    v_emp_id := &Enter_Emp_ID;
    SELECT first_name, hire_date
    INTO v_emp_name, v_emp_hire
    FROM EMPLOYEES
    WHERE EMPLOYEE_ID = v_emp_id;

    v_years := FLOOR(MONTHS_BETWEEN(SYSDATE, v_emp_hire)/12);
    IF v_years<1 THEN
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_emp_name || ' - New Employee' );
    ELSIF v_years BETWEEN 1 AND 5 THEN
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_emp_name || ' - Experienced Employee' );
    ELSE
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_emp_name || ' - Senior Employee' );
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No employee found with ID: ' || v_emp_id);
END;
/

