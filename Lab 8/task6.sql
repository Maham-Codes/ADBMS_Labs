CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION team_members(p_emp_id NUMBER)
RETURN NUMBER
IS
  v_count NUMBER;
BEGIN
  SELECT COUNT(*)
  INTO v_count
  FROM employees
  WHERE manager_id = (
    SELECT manager_id FROM employees WHERE employee_id = p_emp_id
  );

  RETURN v_count;
END;
/
SELECT employee_id, team_members(employee_id) AS team_size
FROM employees;