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
-- test queries for graphicsstudiodb
-- ========================================

-- check customer table
SELECT 'CUSTOMER Table' AS table_name, COUNT(*) AS row_count FROM customer;
SELECT * FROM customer;

-- check course table
SELECT 'COURSE Table' AS table_name, COUNT(*) AS row_count FROM course;
SELECT * FROM course;

-- check enrollment table
SELECT 'ENROLLMENT Table' AS table_name, COUNT(*) AS row_count FROM enrollment;
SELECT * FROM enrollment;

-- check one_on_one_session table
SELECT 'ONE_ON_ONE_SESSION Table' AS table_name, COUNT(*) AS row_count FROM one_on_one_session;
SELECT * FROM one_on_one_session;

-- check online_tutorial table
SELECT 'ONLINE_TUTORIAL Table' AS table_name, COUNT(*) AS row_count FROM online_tutorial;
SELECT * FROM online_tutorial;

-- check competition table
SELECT 'COMPETITION Table' AS table_name, COUNT(*) AS row_count FROM competition;
SELECT * FROM competition;

-- check competition_entry table
SELECT 'COMPETITION_ENTRY Table' AS table_name, COUNT(*) AS row_count FROM competition_entry;
SELECT * FROM competition_entry;

-- check studio_booking table
SELECT 'STUDIO_BOOKING Table' AS table_name, COUNT(*) AS row_count FROM studio_booking;
SELECT * FROM studio_booking;

-- summary of all tables
SELECT 'CUSTOMER' AS table_name, COUNT(*) AS total_rows FROM customer
UNION ALL
SELECT 'COURSE', COUNT(*) FROM course
UNION ALL
SELECT 'ENROLLMENT', COUNT(*) FROM enrollment
UNION ALL
SELECT 'ONE_ON_ONE_SESSION', COUNT(*) FROM one_on_one_session
UNION ALL
SELECT 'ONLINE_TUTORIAL', COUNT(*) FROM online_tutorial
UNION ALL
SELECT 'COMPETITION', COUNT(*) FROM competition
UNION ALL
SELECT 'COMPETITION_ENTRY', COUNT(*) FROM competition_entry
UNION ALL
SELECT 'STUDIO_BOOKING', COUNT(*) FROM studio_booking;



