CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

DECLARE
  CURSOR emp IS 
  SELECT * FROM employees WHERE ROWNUM <= 10;
  emp_rec emp%ROWTYPE;
BEGIN
    OPEN emp;
    LOOP
        FETCH emp INTO emp_rec;
        EXIT WHEN emp%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(emp_rec.employee_id || ' ' ||
         emp_rec.first_name || ' ' ||
         emp_rec.salary);
         END LOOP;
        DBMS_OUTPUT.PUT_LINE('Total records = ' || emp%ROWCOUNT);
        CLOSE emp;
END;
/