CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON
DECLARE
 TYPE job_titles IS TABLE OF JOBS.JOB_TITLE%TYPE;
 v_jt job_titles;
BEGIN
    SELECT job_title
    BULK COLLECT INTO v_jt
    FROM JOBS;
    FOR i IN 1..20 LOOP
    IF v_jt(i) LIKE '%Manager%' THEN
    DBMS_OUTPUT.PUT_LINE( v_jt(i) || ' - Leadership' );
    ELSIF v_jt(i) LIKE '%Engineer%' OR v_jt(i) LIKE '%Developer%' THEN
    DBMS_OUTPUT.PUT_LINE( v_jt(i) || ' - Technical' );
    ELSE
    DBMS_OUTPUT.PUT_LINE( v_jt(i) || ' - Doin Something' );
    END IF;

    END LOOP;
END;
/
