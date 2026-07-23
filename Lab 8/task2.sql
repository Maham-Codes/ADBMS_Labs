CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION get_annual_salary(p_emp_id NUMBER)
RETURN NUMBER
IS
  v_salary NUMBER;
BEGIN
  SELECT salary * 12
  INTO v_salary
  FROM employees
  WHERE employee_id = p_emp_id;

  RETURN v_salary;
END;
/
SELECT employee_id, get_annual_salary(employee_id) AS annual_salary
FROM employees
WHERE employee_id = 100;