CONNECT hr/hr@localhost:1521/XEPDB1
SET SERVEROUTPUT ON
BEGIN
  FOR rec IN (
    SELECT e.employee_id, e.first_name, e.last_name,
           jh.job_id,
           MONTHS_BETWEEN(jh.end_date, jh.start_date) AS duration
    FROM employees e
    JOIN job_history jh
      ON e.employee_id = jh.employee_id
  ) LOOP

    DBMS_OUTPUT.PUT_LINE(
      'Emp ID: ' || rec.employee_id ||
      '   Name: ' || rec.first_name || ' ' || rec.last_name ||
      '   Job ID: ' || rec.job_id ||
      '   Duration (months): ' || ROUND(rec.duration, 2)
    );

  END LOOP;
END;
/