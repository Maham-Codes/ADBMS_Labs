CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

-- EX 1 --
-- DECLARE
-- num1 NUMBER;
-- num2 NUMBER;
-- res NUMBER;
-- BEGIN
--     num1 := &Enter_first_num;
--     num2 := &Enter_second_num;

--     res := num1 + num2;

--     DBMS_OUTPUT.PUT_LINE(num1 || ' + ' || num2 || ' = ' || res);
-- END;
-- /

-- EX 2 --
-- DECLARE
-- num NUMBER;
-- BEGIN
--     num := &Enter_a_num;
    
--     IF(MOD(num,2) = 0) THEN
--         DBMS_OUTPUT.PUT_LINE(num || ' is even ');
--     ELSE
--     DBMS_OUTPUT.PUT_LINE(num || ' is odd ');
--     END IF;
-- END;
-- /

-- -- EX 3 --
-- BEGIN
--     FOR i IN 1..10 LOOP
--         DBMS_OUTPUT.PUT_LINE(i);
--     END LOOP;
-- END;
-- /


-- -- EX 4 --
-- DECLARE
-- num1 NUMBER;
-- num2 NUMBER;
-- res NUMBER;
-- BEGIN
--     num1 := &Enter_first_num;
--     num2 := &Enter_second_num;

--     res := num1/num2;

--     DBMS_OUTPUT.PUT_LINE(num1 || ' / ' || num2 || ' = ' || res);

-- EXCEPTION
--     WHEN ZERO_DIVIDE THEN
--     DBMS_OUTPUT.PUT_LINE('ERROR: Division by 0 not allowed');
--     WHEN VALUE_ERROR THEN
--     DBMS_OUTPUT.PUT_LINE('Invalid Value Error');
--     WHEN OTHERS THEN
--     DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);

-- END;
-- /

-- --EX 5.1
-- CREATE OR REPLACE PROCEDURE emp_sal(p_empid IN NUMBER) AS
-- v_sal NUMBER;
-- BEGIN
--     SELECT salary
--     INTO v_sal
--     FROM employees
--     WHERE employee_id = p_empid;
-- DBMS_OUTPUT.PUT_LINE('Emp Sal: '|| v_sal);
-- END;
-- /


-- --EX 5.2
-- CREATE OR REPLACE PROCEDURE ret_emp_sal(p_empid IN NUMBER, p_sal OUT NUMBER) AS
-- v_sal NUMBER;
-- BEGIN
--     SELECT salary
--     INTO v_sal
--     FROM employees
--     WHERE employee_id = p_empid;
--     p_sal := v_sal;
-- END;
-- /

-- --EX 6
-- CREATE OR REPLACE FUNCTION square(p_num IN NUMBER)
-- RETURN NUMBER 
-- AS
-- v_sq NUMBER;
-- BEGIN
--     v_sq := p_num * p_num;
-- RETURN v_sq;
-- END;
-- /

-- DECLARE
-- num NUMBER;
-- BEGIN
--     num := &Enter_a_num;
--     DBMS_OUTPUT.PUT_LINE(num || ' * ' || num || ' = ' || square(num));

-- END;
-- /

-- EX 8 -- 
CREATE OR REPLACE TRIGGER sal_trig
BEFORE UPDATE OF salary ON EMPLOYEES 
FOR EACH ROW
BEGIN
    IF(:NEW.salary<3000) THEN
    RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be lower than 30000');
    END IF;
    
    IF(TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') IN ('SAT',';SUN')) THEN
    RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be updated on weekends.');
    END IF;

END;
/

    


-- EX 9 --
-- DECLARE
-- num NUMBER:= NULL;
-- BEGIN
    
--     IF num IS NULL THEN
--         DBMS_OUTPUT.PUT_LINE(num || ' is NULL ');
--         num := 5000;
--         DBMS_OUTPUT.PUT_LINE('NEw value of num:  '|| num);
--     ELSE
--         DBMS_OUTPUT.PUT_LINE(num || ' is not NULL ');
--     END IF;
-- END;
-- /

-- EX 10.1 --
-- DECLARE
-- salary NUMBER;
-- BEGIN
--     salary := &Enter_your_salary;
    
--     CASE 
--         WHEN salary>8000 THEN DBMS_OUTPUT.PUT_LINE('High Salary'); 
--         WHEN (salary BETWEEN 4000 AND 7000) THEN DBMS_OUTPUT.PUT_LINE('Medium Salary'); 
--         WHEN salary<4000 THEN DBMS_OUTPUT.PUT_LINE('Low Salary'); 
--         ELSE DBMS_OUTPUT.PUT_LINE('Average Salary'); 
--     END CASE;
-- END;
-- /

-- EX 10.2
-- DECLARE
-- dept_id NUMBER;
-- BEGIN
--     dept_id := &Enter_your_dept_id;
    
--     CASE dept_id
--         WHEN 1 THEN DBMS_OUTPUT.PUT_LINE('IT'); 
--         WHEN 2 THEN DBMS_OUTPUT.PUT_LINE('Business'); 
--         WHEN 3 THEN DBMS_OUTPUT.PUT_LINE('Branding'); 
--         ELSE DBMS_OUTPUT.PUT_LINE('Pata nahi'); 
--     END CASE;
-- END;
-- /