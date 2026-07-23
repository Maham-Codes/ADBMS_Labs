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
-- graphicsstudiodb schema
-- ========================================

-- ========================================
-- step 1 - drop tables (in proper order)
-- ========================================

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE competition_entry CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE enrollment CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE one_on_one_session CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE studio_booking CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE competition CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE online_tutorial CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE course CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE customer CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

-- ========================================
-- step 2 - create table statements
-- ========================================

-- 1. customer table
CREATE TABLE customer (
    customer_id        NUMBER PRIMARY KEY,
    full_name          VARCHAR2(100) NOT NULL,
    email              VARCHAR2(100) UNIQUE NOT NULL,
    phone              VARCHAR2(20),
    skill_level        VARCHAR2(20) CHECK (skill_level IN ('Beginner','Intermediate','Advanced')),
    registration_date  DATE DEFAULT SYSDATE
);

-- 2. course table
CREATE TABLE course (
    course_id     NUMBER PRIMARY KEY,
    course_title  VARCHAR2(100) NOT NULL,
    course_type   VARCHAR2(20) CHECK (course_type IN ('Studio','Online')) NOT NULL,
    course_level  VARCHAR2(20) CHECK (course_level IN ('Beginner','Intermediate','Advanced')),
    start_date    DATE NOT NULL,
    end_date      DATE NOT NULL,
    fee           NUMBER(8,2) CHECK (fee > 0),
    max_capacity  NUMBER CHECK (max_capacity > 0)
);

-- 3. enrollment table
CREATE TABLE enrollment (
    enrollment_id   NUMBER PRIMARY KEY,
    customer_id     NUMBER NOT NULL,
    course_id       NUMBER NOT NULL,
    enrollment_date DATE DEFAULT SYSDATE,
    payment_status  VARCHAR2(20) DEFAULT 'Pending'
        CHECK (payment_status IN ('Paid','Pending')),

    CONSTRAINT fk_enroll_customer
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),

    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_id)
        REFERENCES course(course_id),

    CONSTRAINT uq_customer_course
        UNIQUE (customer_id, course_id)
);

-- 4. one_on_one_session table
CREATE TABLE one_on_one_session (
    session_id      NUMBER PRIMARY KEY,
    customer_id     NUMBER NOT NULL,
    session_date    DATE NOT NULL,
    duration_hours  NUMBER CHECK (duration_hours > 0),
    fee             NUMBER(8,2) CHECK (fee > 0),
    payment_status  VARCHAR2(20) DEFAULT 'Pending'
        CHECK (payment_status IN ('Paid','Pending')),

    CONSTRAINT fk_session_customer
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id)
);

-- 5. online_tutorial table
CREATE TABLE online_tutorial (
    tutorial_id  NUMBER PRIMARY KEY,
    topic_name   VARCHAR2(100) NOT NULL,
    description  VARCHAR2(500),
    is_active    CHAR(1) DEFAULT 'Y'
        CHECK (is_active IN ('Y','N'))
);

-- 6. competition table
CREATE TABLE competition (
    competition_id   NUMBER PRIMARY KEY,
    title            VARCHAR2(100) NOT NULL,
    start_date       DATE NOT NULL,
    end_date         DATE NOT NULL,
    prize_description VARCHAR2(200)
);

-- 7. competition_entry table
CREATE TABLE competition_entry (
    entry_id        NUMBER PRIMARY KEY,
    competition_id  NUMBER NOT NULL,
    customer_id     NUMBER NOT NULL,
    submission_date DATE DEFAULT SYSDATE,
    score           NUMBER(5,2) CHECK (score >= 0),
    status          VARCHAR2(20) DEFAULT 'Submitted'
        CHECK (status IN ('Submitted','Winner','Rejected')),

    CONSTRAINT fk_entry_competition
        FOREIGN KEY (competition_id)
        REFERENCES competition(competition_id),

    CONSTRAINT fk_entry_customer
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id)
);

-- 8. studio_booking table
CREATE TABLE studio_booking (
    booking_id      NUMBER PRIMARY KEY,
    customer_id     NUMBER NOT NULL,
    booking_date    DATE NOT NULL,
    duration_hours  NUMBER CHECK (duration_hours > 0),
    coffee_included CHAR(1) DEFAULT 'Y'
        CHECK (coffee_included IN ('Y','N')),

    CONSTRAINT fk_booking_customer
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id)
);

