CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

DECLARE
  v_job_title jobs.job_title%TYPE;
  v_max_salary jobs.max_salary%TYPE := 0;
BEGIN
  FOR job_rec IN (SELECT job_title, max_salary FROM jobs) LOOP
    
    IF job_rec.max_salary > v_max_salary THEN
      v_max_salary := job_rec.max_salary;
      v_job_title := job_rec.job_title;
    END IF;

  END LOOP;

  DBMS_OUTPUT.PUT_LINE(
    'Highest Paid Job: ' || v_job_title ||
    ' | Max Salary: ' || v_max_salary
  );
END;
/