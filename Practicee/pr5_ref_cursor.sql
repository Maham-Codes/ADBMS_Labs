CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

DECLARE
  TYPE emp_ref IS REF CURSOR
  RETURN employees%ROWTYPE;
  emp_cur emp_ref;
  v_emp employees%ROWTYPE;

BEGIN
    OPEN emp_cur FOR
    SELECT *
    FROM employees
    WHERE ROWNUM<=10;
    LOOP
        FETCH emp_cur INTO v_emp;
        EXIT WHEN emp_cur%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_emp.first_name || ' ' || v_emp.salary);
        END LOOP;

        CLOSE emp_cur;

END;
/