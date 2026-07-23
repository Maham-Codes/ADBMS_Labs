CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

CREATE OR REPLACE PACKAGE emp_pkg AS
      PROCEDURE add_emp(p_id NUMBER, p_name VARCHAR2, p_salary NUMBER);
      FUNCTION get_salary(p_id NUMBER) RETURN NUMBER;
RETURN emp_pkg;
END;
/

CREATE OR REPLACE PACKAGE BODY emp_pkg AS 
      PROCEDURE add_emp(p_id NUMBER, p_name VARCHAR2, p_salary NUMBER) AS
      BEGIN
        INSERT INTO employees(emp_id, name, salary)
        VALUES(p_id, p_name, p_salary);
      END add_emp;

      FUNCTION get_salary(p_id number) 
      RETURN NUMBER 
      AS
      v_sal NUMBER;
      BEGIN
        SELECT salary into v_sal
        FROM employees
        WHERE employee_id = p_id;
        RETURN v_sal;
      END get_salary;
END emp_pkg;
/