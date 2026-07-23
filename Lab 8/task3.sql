CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION compare_salaries(p_emp1 IN NUMBER, p_emp2 IN NUMBER)
RETURN VARCHAR2
IS
  s1 NUMBER;
  s2 NUMBER;
BEGIN
  SELECT salary INTO s1 FROM employees WHERE employee_id = p_emp1;
  SELECT salary INTO s2 FROM employees WHERE employee_id = p_emp2;

  IF s1 > s2 THEN
    RETURN 'Employee 1 earns more';
  ELSIF s2 > s1 THEN
    RETURN 'Employee 2 earns more';
  ELSE
    RETURN 'Both earn the same';
  END IF;
END;
/
SELECT compare_salaries(100, 101) AS salary_comparison
FROM dual;
