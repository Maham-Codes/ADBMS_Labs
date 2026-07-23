CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

DECLARE
  -- IS TABLE OF type (cannot use var directly) or IS TABLE OF table%ROWTYPE
  TYPE emp_table_type IS TABLE OF employees%ROWTYPE;
  emp_table emp_table_type;

BEGIN
    SELECT *
    BULK COLLECT INTO emp_table
    FROM employees 
    WHERE ROWNUM <= 10;  -- use ROWNUM instead of LIMIT as Oracle doenot accept LIMIT
     
    FOR i IN 1 .. emp_table.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE(emp_table(i).first_name || ' ' || emp_table(i).last_name);
    END LOOP;
    

END;
/