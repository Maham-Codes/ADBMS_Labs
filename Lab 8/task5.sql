CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION get_emp_summary(p_emp_id IN NUMBER)
RETURN VARCHAR2
IS
  v_summary VARCHAR2(300);
BEGIN
  SELECT e.first_name || ' ' || e.last_name ||
         ' works as ' || j.job_title ||
         ' in ' || d.department_name ||
         ' Department, located in ' || l.city
  INTO v_summary
  FROM employees e
  JOIN jobs j ON e.job_id = j.job_id
  JOIN departments d ON e.department_id = d.department_id
  JOIN locations l ON d.location_id = l.location_id
  WHERE e.employee_id = p_emp_id;

  RETURN v_summary;
END;
/
SELECT get_emp_summary(100) FROM dual;
