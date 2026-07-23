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
-- component 4: cursor-based procedure
-- ========================================
-- purpose: generate a comprehensive customer activity report
-- for each customer, shows:
--   • skill level and registration date
--   • number of courses enrolled
--   • number of one-on-one sessions
--   • number of competition entries
--   • number of studio bookings
--   • total revenue paid
-- uses explicit cursor to loop through all customers
-- ========================================

SET SERVEROUTPUT ON SIZE UNLIMITED;

CREATE OR REPLACE PROCEDURE generate_customer_activity_report
AS
    -- main cursor: loop over all customers
    CURSOR cur_customers IS
        SELECT customer_id, full_name, skill_level,
               TO_CHAR(registration_date, 'DD-MON-YYYY') AS reg_date
        FROM   customer
        ORDER  BY customer_id;

    -- variables for aggregated data per customer
    v_course_count    NUMBER;
    v_session_count   NUMBER;
    v_entry_count     NUMBER;
    v_booking_count   NUMBER;
    v_total_revenue   NUMBER;

BEGIN
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('          GRAPHICS STUDIO — CUSTOMER ACTIVITY REPORT        ');
    DBMS_OUTPUT.PUT_LINE('          Generated: ' || TO_CHAR(SYSDATE,'DD-MON-YYYY HH24:MI'));
    DBMS_OUTPUT.PUT_LINE('============================================================');

    FOR rec IN cur_customers LOOP

        -- count course enrollmentssss
        SELECT COUNT(*)
        INTO   v_course_count
        FROM   enrollment
        WHERE  customer_id = rec.customer_id;

        -- count one-on-one sessions
        SELECT COUNT(*)
        INTO   v_session_count
        FROM   one_on_one_session
        WHERE  customer_id = rec.customer_id;

        -- count competition entries
        SELECT COUNT(*)
        INTO   v_entry_count
        FROM   competition_entry
        WHERE  customer_id = rec.customer_id;

        -- count studio bookings
        SELECT COUNT(*)
        INTO   v_booking_count
        FROM   studio_booking
        WHERE  customer_id = rec.customer_id;

        -- calculate total paid revenue (courses ++ sessions)
        SELECT NVL(SUM(c.fee), 0)
        INTO   v_total_revenue
        FROM   enrollment e
        JOIN   course     c ON e.course_id = c.course_id
        WHERE  e.customer_id    = rec.customer_id
          AND  e.payment_status = 'Paid';

        SELECT v_total_revenue + NVL(SUM(fee), 0)
        INTO   v_total_revenue
        FROM   one_on_one_session
        WHERE  customer_id    = rec.customer_id
          AND  payment_status = 'Paid';

        -- print customer block
        DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
        DBMS_OUTPUT.PUT_LINE('Customer ID   : ' || rec.customer_id);
        DBMS_OUTPUT.PUT_LINE('Full Name     : ' || rec.full_name);
        DBMS_OUTPUT.PUT_LINE('Skill Level   : ' || NVL(rec.skill_level, 'Not Set'));
        DBMS_OUTPUT.PUT_LINE('Registered    : ' || rec.reg_date);
        DBMS_OUTPUT.PUT_LINE('  Courses Enrolled    : ' || v_course_count);
        DBMS_OUTPUT.PUT_LINE('  1-on-1 Sessions     : ' || v_session_count);
        DBMS_OUTPUT.PUT_LINE('  Competition Entries : ' || v_entry_count);
        DBMS_OUTPUT.PUT_LINE('  Studio Bookings     : ' || v_booking_count);
        DBMS_OUTPUT.PUT_LINE('  Total Revenue Paid  : PKR ' || v_total_revenue);

    END LOOP;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('[ERROR] Report generation failed: ' || SQLERRM);
END generate_customer_activity_report;
/

-- ========================================
-- test case: generate customer activity report
-- ========================================

PROMPT ============================================
PROMPT executing customer activity report...
PROMPT ============================================

BEGIN
    generate_customer_activity_report;
END;
/



