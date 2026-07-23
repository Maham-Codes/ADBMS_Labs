CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION get_full_name(p_emp_id NUMBER)
RETURN VARCHAR2
IS
  v_name VARCHAR2(100);
BEGIN
  SELECT first_name || ' ' || last_name
  INTO v_name
  FROM employees
  WHERE employee_id = p_emp_id;

  RETURN v_name;
END;
/

SELECT employee_id, get_full_name(employee_id) AS full_name
FROM employees;

