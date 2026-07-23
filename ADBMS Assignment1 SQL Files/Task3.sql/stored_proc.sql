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
-- component 1: stored procedure
-- ========================================
-- purpose: enroll a customer into a course (business transaction)
-- business logic:
-- • checks customer exists
-- • checks course exists and has available capacity
-- • prevents duplicate enrollments
-- • inserts enrollment record and confirms via dbms_output
-- • includes proper exception handling
-- ========================================

SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE enrol_customer (
    p_customer_id  IN enrollment.customer_id%TYPE,
    p_course_id    IN enrollment.course_id%TYPE,
    p_payment      IN enrollment.payment_status%TYPE DEFAULT 'Pending'
)
AS
    v_customer_name  customer.full_name%TYPE;
    v_course_title   course.course_title%TYPE;
    v_max_capacity   course.max_capacity%TYPE;
    v_enrolled_count NUMBER;
    v_new_id         enrollment.enrollment_id%TYPE;

    -- custom exceptions
    ex_customer_not_found  EXCEPTION;
    ex_course_not_found    EXCEPTION;
    ex_already_enrolled    EXCEPTION;
    ex_course_full         EXCEPTION;
BEGIN
    -- step 1: validate customer
    BEGIN
        SELECT full_name
        INTO   v_customer_name
        FROM   customer
        WHERE  customer_id = p_customer_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE ex_customer_not_found;
    END;

    -- step 2: validate course
    BEGIN
        SELECT course_title, max_capacity
        INTO   v_course_title, v_max_capacity
        FROM   course
        WHERE  course_id = p_course_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE ex_course_not_found;
    END;

    -- step 3: check for duplicate enrolment
    SELECT COUNT(*)
    INTO   v_enrolled_count
    FROM   enrollment
    WHERE  customer_id = p_customer_id
      AND  course_id   = p_course_id;

    IF v_enrolled_count > 0 THEN
        RAISE ex_already_enrolled;
    END IF;

    -- step 4: check course capacity
    SELECT COUNT(*)
    INTO   v_enrolled_count
    FROM   enrollment
    WHERE  course_id = p_course_id;

    IF v_enrolled_count >= v_max_capacity THEN
        RAISE ex_course_full;
    END IF;

    -- step 5: generate new enrollment_id
    SELECT NVL(MAX(enrollment_id), 0) + 1
    INTO   v_new_id
    FROM   enrollment;

    -- step 6: insert enrolment
    INSERT INTO enrollment (enrollment_id, customer_id, course_id,
                            enrollment_date, payment_status)
    VALUES (v_new_id, p_customer_id, p_course_id, SYSDATE, p_payment);

    COMMIT;

    -- step 7: confirmation output
    DBMS_OUTPUT.PUT_LINE('       ENROLMENT SUCCESSFUL             ');
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('Enrollment ID  : ' || v_new_id);
    DBMS_OUTPUT.PUT_LINE('Customer       : ' || v_customer_name);
    DBMS_OUTPUT.PUT_LINE('Course         : ' || v_course_title);
    DBMS_OUTPUT.PUT_LINE('Payment Status : ' || p_payment);
    DBMS_OUTPUT.PUT_LINE('Date           : ' || TO_CHAR(SYSDATE,'DD-MON-YYYY'));
    DBMS_OUTPUT.PUT_LINE('========================================');

EXCEPTION
    WHEN ex_customer_not_found THEN
        DBMS_OUTPUT.PUT_LINE('[ERROR] Customer ID ' || p_customer_id || ' does not exist.');
        ROLLBACK;
    WHEN ex_course_not_found THEN
        DBMS_OUTPUT.PUT_LINE('[ERROR] Course ID ' || p_course_id || ' does not exist.');
        ROLLBACK;
    WHEN ex_already_enrolled THEN
        DBMS_OUTPUT.PUT_LINE('[ERROR] Customer is already enrolled in this course.');
        ROLLBACK;
    WHEN ex_course_full THEN
        DBMS_OUTPUT.PUT_LINE('[ERROR] Course is full. Maximum capacity reached.');
        ROLLBACK;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[ERROR] Unexpected error: ' || SQLERRM);
        ROLLBACK;
END enrol_customer;
/


-- test cases for stored procedure


-- test 1: valid enrolment (should succeed yayy)
BEGIN
    enrol_customer(1, 3, 'Paid');
END;
/

-- test 2: invalid customer (should fail -_-)
BEGIN
    enrol_customer(99, 1);
END;
/

-- test 3: already enrolled (should fail -_-)
BEGIN
    enrol_customer(1, 1);
END;
/
