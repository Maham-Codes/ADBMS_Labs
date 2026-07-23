CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

CREATE OR REPLACE FUNCTION grade_func(p_score IN NUMBER) 
RETURN VARCHAR2
IS 
v_grade VARCHAR2(10);
BEGIN
    IF p_score >= 90 THEN
    v_grade := 'A';
    ELSIF p_score >= 70 THEN
    v_grade := 'B';
    ELSIF p_score >= 45 THEN
    v_grade := 'C';
    ELSE 
    v_garde := 'F';
    END IF;
RETURN v_grade;
END;
/

CREATE OR REPLACE FUNCTION final_sal(p_sal IN NUMBER, P_tax OUT NUMBER, p_bonus OUT NUMBER)
RETURN NUMBER
AS
v_final NUMBER;
BEGIN
    p_bonus := p_sal* 0.10;
    p_tax := p_sal *0.50;

    v_final := p_sal + p_bonus - p_tax;

RETURN v_final;
END;
/

CREATE OR REPLACE FUNCTION dyna(p_col IN NUMBER, p_empid IN NUMBER)
RETURN NUMBER 
AS
v_sal NUMBER;
v_sql VARCHAR(200);
BEGIN
    v_sql := 'SELECT ' || p_col || ' FROM EMPLOYEES WHERE employee_id = :id';
    EXECUTE IMMEDIATE v_sql INTO v_sal USING p_empid;

RETURN v_sal;
END dyna;
/
    