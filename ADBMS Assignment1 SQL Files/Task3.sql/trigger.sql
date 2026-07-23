-- ========================================
-- cs 236: adv. database management system 
-- assignment 1
-- 
-- team members:
-- 1. maham mansoor 
-- 2. mehak chaudhry 
-- 3. arham fatima 
-- 
-- case study 12: it's all about graphics 
-- ========================================

-- ========================================
-- task 3: pl/sql implementation
-- component 3: trigger
-- ========================================
-- purpose: prevent enrollment if course has reached maximum capacity
-- trigger type: before insert on enrollment table
-- fires: for each row being inserted
-- acts as a database-level safety net (in addition to the procedure)
-- ensures data integrity at the database level
-- ========================================

CREATE OR REPLACE TRIGGER trg_check_course_capacity
BEFORE INSERT ON enrollment
FOR EACH ROW
DECLARE
    v_max_capacity   course.max_capacity%TYPE;
    v_enrolled_count NUMBER;
    ex_course_full   EXCEPTION;
BEGIN
    -- get max capacity for the course being enrolled into
    SELECT max_capacity
    INTO   v_max_capacity
    FROM   course
    WHERE  course_id = :NEW.course_id;

    -- count current enrolments for that course
    SELECT COUNT(*)
    INTO   v_enrolled_count
    FROM   enrollment
    WHERE  course_id = :NEW.course_id;

    -- raise error if capacity is exceeded
    IF v_enrolled_count >= v_max_capacity THEN
        RAISE ex_course_full;
    END IF;

EXCEPTION
    WHEN ex_course_full THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            '[TRIGGER ERROR] Enrolment blocked. Course ID ' ||
            :NEW.course_id || ' has reached its maximum capacity of ' ||
            v_max_capacity || ' students.'
        );
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            '[TRIGGER ERROR] Course ID ' || :NEW.course_id || ' does not exist.'
        );
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            '[TRIGGER ERROR] Unexpected error: ' || SQLERRM
        );
END trg_check_course_capacity;
/


-- test cases for trigger


SET SERVEROUTPUT ON;

PROMPT test 1: checking enrollment 
PROMPT ============================================

-- test 1: check current enrollment status before tests
SELECT c.course_id, c.course_title, c.max_capacity,
       COUNT(e.enrollment_id) AS current_enrollments,
       (c.max_capacity - COUNT(e.enrollment_id)) AS available_slots
FROM course c
LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_title, c.max_capacity
ORDER BY c.course_id;


PROMPT test 2: valid enrollment (should succeed)
PROMPT ============================================

-- enroll customer 3 in course 5 (has available capacity)
BEGIN
    INSERT INTO enrollment VALUES (50, 3, 5, SYSDATE, 'Pending');
    DBMS_OUTPUT.PUT_LINE('SUCCESS: Enrollment inserted for Course ID 5');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        ROLLBACK;
END;
/


PROMPT test 3: fill course to capacity
PROMPT ============================================

-- first, let's check course 1 capacity (max 20, currently has 3 enrollments)
-- add enrollments to fill it up
DECLARE
    v_max_capacity NUMBER;
    v_current_count NUMBER;
    v_slots_to_fill NUMBER;
    v_enrollment_id NUMBER := 100;
BEGIN
    -- get course 1 details
    SELECT max_capacity INTO v_max_capacity FROM course WHERE course_id = 1;
    SELECT COUNT(*) INTO v_current_count FROM enrollment WHERE course_id = 1;
    
    v_slots_to_fill := v_max_capacity - v_current_count;
    
    DBMS_OUTPUT.PUT_LINE('Course 1 - Max Capacity: ' || v_max_capacity);
    DBMS_OUTPUT.PUT_LINE('Current Enrollments: ' || v_current_count);
    DBMS_OUTPUT.PUT_LINE('Filling ' || v_slots_to_fill || ' remaining slots...');
    
    -- fill remaining slots (customers 11-30 don't exist in our data, but we can use them for testing)
    FOR i IN 1..v_slots_to_fill LOOP
        INSERT INTO customer VALUES (100 + i, 'Test Customer ' || i, 'test' || i || '@test.com', '0300-000000' || i, 'Beginner', SYSDATE);
        INSERT INTO enrollment VALUES (v_enrollment_id + i, 100 + i, 1, SYSDATE, 'Pending');
    END LOOP;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('SUCCESS: Course 1 is now at full capacity');
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        ROLLBACK;
END;
/


PROMPT test 4: attempt to exceed capacity (should fail -_-)
PROMPT ============================================

-- try to enroll another customer in the now-full course 1
BEGIN
    INSERT INTO enrollment VALUES (999, 5, 1, SYSDATE, 'Pending');
    DBMS_OUTPUT.PUT_LINE('ERROR: This should not have succeeded!');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('EXPECTED ERROR CAUGHT:');
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        DBMS_OUTPUT.PUT_LINE('TRIGGER WORKING CORRECTLY!');
        ROLLBACK;
END;
/


PROMPT test 5: invalid course id (should fail)
PROMPT ============================================

-- try to enroll in non-existent course
BEGIN
    INSERT INTO enrollment VALUES (998, 5, 999, SYSDATE, 'Pending');
    DBMS_OUTPUT.PUT_LINE('ERROR: This should not have succeeded!');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('EXPECTED ERROR CAUGHT:');
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        ROLLBACK;
END;
/


-- check final state after all tests
SELECT c.course_id, c.course_title, c.max_capacity,
       COUNT(e.enrollment_id) AS current_enrollments,
       (c.max_capacity - COUNT(e.enrollment_id)) AS available_slots,
       CASE 
           WHEN COUNT(e.enrollment_id) >= c.max_capacity THEN 'FULL'
           ELSE 'AVAILABLE'
       END AS status
FROM course c
LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_title, c.max_capacity
ORDER BY c.course_id;
