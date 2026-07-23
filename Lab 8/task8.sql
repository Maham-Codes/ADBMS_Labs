CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION employee_date(p_emp_id NUMBER)
RETURN VARCHAR2
IS
  v_hire DATE;
  v_end DATE;
BEGIN
  SELECT hire_date INTO v_hire
  FROM employees
  WHERE employee_id = p_emp_id;

  SELECT MAX(end_date)
  INTO v_end
  FROM job_history
  WHERE employee_id = p_emp_id;

  RETURN 'Hire Date: ' || v_hire ||
         ' | End Date: ' || NVL(TO_CHAR(v_end), 'Still Working');
END;
/
SELECT employee_date(100) FROM dual;