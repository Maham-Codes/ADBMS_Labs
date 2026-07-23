CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION get_bonus_eligibility(p_emp_id IN NUMBER)
RETURN VARCHAR2
IS
  v_years NUMBER;
BEGIN
  SELECT FLOOR(MONTHS_BETWEEN(SYSDATE, hire_date)/12)
  INTO v_years
  FROM employees
  WHERE employee_id = p_emp_id;

  IF v_years > 5 THEN
    RETURN 'Eligible for Bonus';
  ELSE
    RETURN 'Not Eligible';
  END IF;
END;
/
SELECT employee_id, get_bonus_eligibility(employee_id)
FROM employees;