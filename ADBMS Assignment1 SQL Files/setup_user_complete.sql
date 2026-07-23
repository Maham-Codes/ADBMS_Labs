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
-- complete user setup for graphicsstudiodb
-- run this entire script as sys user
-- ========================================

-- ========================================
-- step 1: check if user already exists and drop if needed
-- ========================================

DECLARE
    user_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO user_count FROM dba_users WHERE username = 'C##GRAPHICS_USER';
    IF user_count > 0 THEN
        EXECUTE IMMEDIATE 'DROP USER C##graphics_user CASCADE';
        DBMS_OUTPUT.PUT_LINE('Existing user C##GRAPHICS_USER dropped.');
    END IF;
END;
/

-- ========================================
-- step 2: create new user for graphicsstudiodb
-- ========================================

CREATE USER C##graphics_user IDENTIFIED BY Oracle123;

PROMPT User C##GRAPHICS_USER created successfully!

-- ========================================
-- step 3: grant all necessary privileges with container=all
-- ========================================

GRANT CREATE SESSION TO C##graphics_user CONTAINER=ALL;
GRANT CONNECT TO C##graphics_user CONTAINER=ALL;
GRANT RESOURCE TO C##graphics_user CONTAINER=ALL;
GRANT CREATE VIEW TO C##graphics_user CONTAINER=ALL;
GRANT CREATE PROCEDURE TO C##graphics_user CONTAINER=ALL;
GRANT CREATE TRIGGER TO C##graphics_user CONTAINER=ALL;
GRANT CREATE SEQUENCE TO C##graphics_user CONTAINER=ALL;
GRANT UNLIMITED TABLESPACE TO C##graphics_user CONTAINER=ALL;

PROMPT All privileges granted to C##GRAPHICS_USER

-- ========================================
-- step 4: verify user and privileges
-- ========================================

PROMPT ============================================
PROMPT user information:
PROMPT ============================================

SELECT username, account_status, created, default_tablespace
FROM dba_users 
WHERE username = 'C##GRAPHICS_USER';

PROMPT ============================================
PROMPT granted privileges:
PROMPT ============================================

SELECT privilege, common
FROM dba_sys_privs 
WHERE grantee = 'C##GRAPHICS_USER'
ORDER BY privilege;

PROMPT ============================================
PROMPT granted roles:
PROMPT ============================================

SELECT granted_role, common
FROM dba_role_privs
WHERE grantee = 'C##GRAPHICS_USER'
ORDER BY granted_role;

-- ========================================
-- setup complete
-- ========================================

PROMPT
PROMPT ============================================
PROMPT setup complete!
PROMPT ============================================
PROMPT Username: C##graphics_user
PROMPT Password: Oracle123
PROMPT 
PROMPT next steps:
PROMPT 1. disconnect from sys
PROMPT 2. create new connection in sql developer:
PROMPT    - connection name: graphicsstudio
PROMPT    - username: c##graphics_user
PROMPT    - password: oracle123
PROMPT    - role: default (not sysdba!)
PROMPT 3. connect as c##graphics_user
PROMPT 4. run the following files in order:
PROMPT    a. task2_creation.sql
PROMPT    b. task2_insertion.sql
PROMPT    c. test.sql
PROMPT    d. task3 pl/sql files
PROMPT    e. task4.sql
PROMPT ============================================
