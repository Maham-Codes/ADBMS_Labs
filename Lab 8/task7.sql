CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
CREATE OR REPLACE FUNCTION department_stats(p_dept_id NUMBER)
RETURN VARCHAR2
IS
  v_count NUMBER;
  v_name VARCHAR2(100);
  v_city VARCHAR2(100);
BEGIN
  SELECT d.department_name, l.city, COUNT(e.employee_id)
  INTO v_name, v_city, v_count
  FROM departments d
  JOIN locations l ON d.location_id = l.location_id
  LEFT JOIN employees e ON d.department_id = e.department_id
  WHERE d.department_id = p_dept_id
  GROUP BY d.department_name, l.city;

  RETURN v_name || ' department has ' || v_count ||
         ' employees and is located in ' || v_city;
END;
/
SELECT department_stats(50) FROM dual;