CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION employee_region(p_emp_id NUMBER)
RETURN VARCHAR2
IS
  v_region VARCHAR2(100);
BEGIN
  SELECT r.region_name
  INTO v_region
  FROM employees e
  JOIN departments d ON e.department_id = d.department_id
  JOIN locations l ON d.location_id = l.location_id
  JOIN countries c ON l.country_id = c.country_id
  JOIN regions r ON c.region_id = r.region_id
  WHERE e.employee_id = p_emp_id;

  RETURN v_region;
END;
/
SELECT employee_id, employee_region(employee_id)
FROM employees;