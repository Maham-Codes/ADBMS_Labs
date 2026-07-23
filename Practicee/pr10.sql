CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON
-- DECLARE
-- v_num NUMBER := 10;
-- v_result NUMBER;
-- BEGIN
-- v_result := v_num + NULL; -- Any operation with NULL results in NULL
-- DBMS_OUTPUT.PUT_LINE('Result: ' || v_result); -- Prints NULL
-- END;
-- /


-- DECLARE
--     v_salary NUMBER DEFAULT 50000;  -- DEFAULT instead of :=
--     v_bonus NUMBER DEFAULT 5000;
--     v_total_salary NUMBER;
-- BEGIN
--     v_total_salary := v_salary + v_bonus;  
--     DBMS_OUTPUT.PUT_LINE('Total Salary: ' || v_total_salary);
-- END;
-- /

-- DECLARE 
-- variable1 VARCHAR (2) := '10';
-- variable2 NUMBER := 0;
-- BEGIN
-- variable2 := variable1 +1;
-- dbms_output.put_line(variable2); 
-- END;

-- DECLARE s_address CHAR(100) := ' 951 Raimbow Dr '; BEGIN dbms_output.PUT_LINE('l' || s_address || 'r'); s_address := LTRIM(s_address); dbms_output.PUT_LINE('l' || s_address || 'r'); END; 

-- SET SERVEROUTPUT ON;

-- DECLARE
--   -- Fixed-length CHAR(20)
--   s_char CHAR(20) := ' 951 Raimbow Dr ';      
  
--   -- Variable-length VARCHAR2(20)
--   s_varchar VARCHAR2(20) := ' 951 Raimbow Dr ';  

-- BEGIN
--   DBMS_OUTPUT.PUT_LINE('=== Original Values ===');
--   DBMS_OUTPUT.PUT_LINE('CHAR:    l' || s_char || 'r');
--   DBMS_OUTPUT.PUT_LINE('VARCHAR: l' || s_varchar || 'r');

--   -- LTRIM
--   DBMS_OUTPUT.PUT_LINE('=== LTRIM ===');
--   DBMS_OUTPUT.PUT_LINE('CHAR:    l' || LTRIM(s_char) || 'r');
--   DBMS_OUTPUT.PUT_LINE('VARCHAR: l' || LTRIM(s_varchar) || 'r');

--   -- RTRIM
--   DBMS_OUTPUT.PUT_LINE('=== RTRIM ===');
--   DBMS_OUTPUT.PUT_LINE('CHAR:    l' || RTRIM(s_char) || 'r');
--   DBMS_OUTPUT.PUT_LINE('VARCHAR: l' || RTRIM(s_varchar) || 'r');

--   -- TRIM
--   DBMS_OUTPUT.PUT_LINE('=== TRIM ===');
--   DBMS_OUTPUT.PUT_LINE('CHAR:    l' || TRIM(s_char) || 'r');
--   DBMS_OUTPUT.PUT_LINE('VARCHAR: l' || TRIM(s_varchar) || 'r');

--   -- Assign trimmed back to variables
--   s_char := TRIM(s_char);
--   s_varchar := TRIM(s_varchar);

--   DBMS_OUTPUT.PUT_LINE('=== After assigning TRIM back ===');
--   DBMS_OUTPUT.PUT_LINE('CHAR:    l' || s_char || 'r');
--   DBMS_OUTPUT.PUT_LINE('VARCHAR: l' || s_varchar || 'r');

-- END;
-- /

-- --RECORD
-- DECLARE
-- TYPE rec1 IS RECORD( id NUMBER, name VARCHAR2(10), salary NUMBER);

-- CURSOR c1 IS (SELECT employee_id, first_name, salary FROM employees);
-- rec2 c1%ROWTYPE;

-- rec3 EMPLOYEES%ROWTYPE;

-- --ASSOCIATIVE ARRAY/TABLE
-- TYPE tab1 IS TABLE OF NUMBER
-- INDEX BY PLS_INTEGER;

-- TYPE tab2 IS TABLE OF EMPLOYEES%ROWTYPE;

-- TYPE tab3 IS TABLE OF NUMBER;

-- TYPE tab4 IS TABLE OF rec1;

-- --VARRAY
-- TYPE arr1 IS VARRAY(5) OF NUMBER;

-- TYPE arr2 IS VARRAY(5) OF rec1;

-- TYPE arr3 IS VARRAY(5) OF EMPLOYEES%ROWTYPE;


-- BEGIN
--   DBMS_OUTPUT.PUT_LINE(' Composite Data types');
-- END;
-- /



DECLARE
   CURSOR c1 IS (
    SELECT * 
    FROM EMPLOYEES);
   v_emp_cur1 EMPLOYEES%ROWTYPE;
BEGIN
  OPEN c1;
  LOOP
  FETCH c1 INTO v_emp_cur1;
  EXIT WHEN c1%NOTFOUND;
  DBMS_OUTPUT.PUT_LINE(v_emp_cur1.employee_id || ' ' || v_emp_cur1.first_name || ' ' || v_emp_cur1.salary);

  END LOOP;
  CLOSE c1;
END;
/



DECLARE
   CURSOR c1 IS (
    SELECT employee_id, first_name, salary
    FROM EMPLOYEES
    WHERE salary>5000);
   v_emp_cur1 c1%ROWTYPE; --use the cursore ROW TYPES itself
BEGIN
  OPEN c1;
  LOOP
  FETCH c1 INTO v_emp_cur1;
  EXIT WHEN c1%NOTFOUND;
  DBMS_OUTPUT.PUT_LINE(v_emp_cur1.employee_id || ' ' || v_emp_cur1.first_name || ' ' || v_emp_cur1.salary);

  END LOOP;
  DBMS_OUTPUT.PUT_LINE('Total rows Fetched: '|| c1%ROWCOUNT);
  CLOSE c1;
END;
/

DECLARE
    TYPE emp_cursor IS REF CURSOR
    RETURN EMPLOYEES%ROWTYPE;
    emp emp_cursor;
    v_emp EMPLOYEES%ROWTYPE;
BEGIN
  OPEN emp FOR
  SELECT *
  FROM EMPLOYEES
  WHERE salary<5000;

  LOOP
    FETCH emp INTO v_emp;
    EXIT WHEN emp%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE('Emp name: '|| v_emp.first_name);
  END LOOP;
END;
/


DECLARE
  TYPE dep_cur IS REF CURSOR;
  cdep dep_cur;
  v_dep_id EMPLOYEES.department_id%TYPE;
  v_total_sal NUMBER;

BEGIN
  OPEN cdep FOR
  SELECT department_id, SUM(salary)
  FROM EMPLOYEES
  GROUP BY department_id;

  LOOP 
    FETCH cdep INTO v_dep_id, v_total_sal;
    EXIT WHEN cdep%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE('Dep id: ' || v_dep_id || ' Total Salary: ' ||v_total_sal);
  END LOOP;

CLOSE cdep;
END;
/

CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
DECLARE
   job_cur SYS_REFCURSOR;
   v_name EMPLOYEES.first_name%TYPE;
   v_jobid EMPLOYEES.job_id%TYPE;
   
BEGIN
  OPEN job_cur FOR
  'SELECT first_name, job_id FROM EMPLOYEES WHERE job_id = :job'
  USING 'SA_REP';

  LOOP
    FETCH job_cur INTO v_name, v_jobid;
    EXIT WHEN job_cur%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE('Name: '|| v_name || ' Job id: ' || v_jobid);
  END LOOP;

  CLOSE job_cur;

END;
/