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
-- task 4: advanced sql queries (15 marks)
-- ========================================

-- ========================================
-- query 1: analytical query using group by and having
-- ========================================
-- purpose: find courses that have more than 1 enrollment to see which courses are popular
-- this query shows total enrollments, revenue from paid students only, and seats left
-- helps management identify high-demand courses that might need more capacity
-- business value: can decide which courses to repeat or expand based on revenue

SELECT
    c.course_id,
    c.course_title,
    c.course_type,
    c.course_level,
    c.fee AS unit_fee,
    COUNT(e.enrollment_id) AS total_enrolments,
    SUM(CASE WHEN e.payment_status = 'Paid' THEN c.fee ELSE 0 END) AS total_revenue_paid,
    ROUND(AVG(c.fee), 2) AS avg_fee,
    c.max_capacity - COUNT(e.enrollment_id) AS seats_remaining
FROM
    course c
    LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY
    c.course_id,
    c.course_title,
    c.course_type,
    c.course_level,
    c.fee,
    c.max_capacity
HAVING
    COUNT(e.enrollment_id) > 1
ORDER BY
    total_revenue_paid DESC;

-- ========================================
-- query 2: analytical query using group by and having  
-- ========================================
-- purpose: identify high-value customers who spent more than pkr 10,000 total
-- calculates total spending from both courses and one-on-one sessions (only paid amounts)
-- this helps identify vip customers for loyalty programs or special offers
-- business value: understand which customers contribute most to revenue

SELECT
    cu.customer_id,
    cu.full_name,
    cu.skill_level,
    NVL(SUM(CASE WHEN e.payment_status = 'Paid' THEN c.fee ELSE 0 END), 0) AS course_spend,
    NVL((SELECT SUM(s.fee)
         FROM one_on_one_session s
         WHERE s.customer_id = cu.customer_id
           AND s.payment_status = 'Paid'), 0) AS session_spend,
    NVL(SUM(CASE WHEN e.payment_status = 'Paid' THEN c.fee ELSE 0 END), 0)
    + NVL((SELECT SUM(s.fee)
           FROM one_on_one_session s
           WHERE s.customer_id = cu.customer_id
             AND s.payment_status = 'Paid'), 0) AS total_spend
FROM
    customer cu
    LEFT JOIN enrollment e ON cu.customer_id = e.customer_id
    LEFT JOIN course c ON e.course_id = c.course_id
GROUP BY
    cu.customer_id,
    cu.full_name,
    cu.skill_level
HAVING
    NVL(SUM(CASE WHEN e.payment_status = 'Paid' THEN c.fee ELSE 0 END), 0)
    + NVL((SELECT SUM(s.fee)
           FROM one_on_one_session s
           WHERE s.customer_id = cu.customer_id
             AND s.payment_status = 'Paid'), 0) > 10000
ORDER BY
    total_spend DESC;

-- ========================================
-- query 3: subquery based query
-- ========================================
-- purpose: find customers who never participated in any competition
-- uses not in subquery to exclude customers who have competition entries
-- shows their enrollment count and studio bookings to see their engagement level
-- business value: identify customers who might need encouragement to join competitions

SELECT
    cu.customer_id,
    cu.full_name,
    cu.email,
    cu.skill_level,
    cu.registration_date,
    (SELECT COUNT(*)
     FROM enrollment e
     WHERE e.customer_id = cu.customer_id) AS courses_enrolled,
    (SELECT COUNT(*)
     FROM studio_booking sb
     WHERE sb.customer_id = cu.customer_id) AS studio_bookings
FROM
    customer cu
WHERE
    cu.customer_id NOT IN (
        SELECT DISTINCT customer_id
        FROM competition_entry
    )
ORDER BY
    cu.registration_date ASC;

-- ========================================
-- query 4: window function using dense_rank
-- ========================================
-- purpose: rank all participants in each competition based on their scores
-- uses dense_rank to handle ties properly (multiple people can have same rank)
-- also calculates gap from top score to see how close others were to winning
-- shows total entries per competition for context
-- business value: transparent competition results and performance analysis

SELECT
    comp.title AS competition_title,
    cu.full_name AS customer_name,
    ce.score,
    ce.status,
    DENSE_RANK() OVER (
        PARTITION BY ce.competition_id
        ORDER BY ce.score DESC
    ) AS rank_in_competition,
    FIRST_VALUE(ce.score) OVER (
        PARTITION BY ce.competition_id
        ORDER BY ce.score DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS top_score,
    ROUND(
        FIRST_VALUE(ce.score) OVER (
            PARTITION BY ce.competition_id
            ORDER BY ce.score DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
        ) - ce.score, 2
    ) AS score_gap_from_top,
    SUM(1) OVER (
        PARTITION BY ce.competition_id
    ) AS total_entries
FROM
    competition_entry ce
    JOIN competition comp ON ce.competition_id = comp.competition_id
    JOIN customer cu ON ce.customer_id = cu.customer_id
ORDER BY
    comp.competition_id,
    rank_in_competition;

-- ========================================
-- query 5: multi-table join query
-- ========================================
-- purpose: create complete 360 degree view of each customer's activities
-- joins all 6 main tables to show enrollments, sessions, bookings, and competitions
-- this comprehensive report helps see full customer journey in one place
-- useful for customer relationship management and understanding engagement patterns
-- business value: holistic view of customer interactions with the studio

SELECT
    cu.customer_id,
    cu.full_name,
    cu.skill_level,
    c.course_title,
    c.course_type,
    e.enrollment_date,
    e.payment_status AS enrolment_payment,
    s.session_date,
    s.duration_hours AS session_hours,
    s.fee AS session_fee,
    s.payment_status AS session_payment,
    sb.booking_date,
    sb.duration_hours AS booking_hours,
    sb.coffee_included,
    comp.title AS competition_name,
    ce.score AS competition_score,
    ce.status AS entry_status
FROM
    customer cu
    LEFT JOIN enrollment e ON cu.customer_id = e.customer_id
    LEFT JOIN course c ON e.course_id = c.course_id
    LEFT JOIN one_on_one_session s ON cu.customer_id = s.customer_id
    LEFT JOIN studio_booking sb ON cu.customer_id = sb.customer_id
    LEFT JOIN competition_entry ce ON cu.customer_id = ce.customer_id
    LEFT JOIN competition comp ON ce.competition_id = comp.competition_id
ORDER BY
    cu.customer_id,
    e.enrollment_date,
    s.session_date,
    sb.booking_date;

