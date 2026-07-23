CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

BEGIN
  FOR emp_rec IN (SELECT first_name, last_name, salary FROM employees) LOOP
    DBMS_OUTPUT.PUT_LINE(
      'Name: ' || emp_rec.first_name || ' ' || emp_rec.last_name ||
      ' | Salary: ' || emp_rec.salary
    );
  END LOOP;
END;
/