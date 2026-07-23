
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
-- data insertion
-- ========================================

-- customer table - inserting 10 records
INSERT INTO customer VALUES (1,  'Ahmed Al-Rashidi',    'ahmed.rashidi@email.com',    '0300-1112233', 'Beginner',     TO_DATE('2024-01-10','YYYY-MM-DD'));
INSERT INTO customer VALUES (2,  'Fatima Zahra Malik',  'fatima.malik@email.com',     '0301-2223344', 'Intermediate', TO_DATE('2024-01-15','YYYY-MM-DD'));
INSERT INTO customer VALUES (3,  'Omar Farooq Siddiqui','omar.farooq@email.com',      '0302-3334455', 'Advanced',     TO_DATE('2024-02-01','YYYY-MM-DD'));
INSERT INTO customer VALUES (4,  'Aisha Noor Qureshi',  'aisha.noor@email.com',       '0303-4445566', 'Beginner',     TO_DATE('2024-02-14','YYYY-MM-DD'));
INSERT INTO customer VALUES (5,  'Yusuf Khalid Hassan', 'yusuf.khalid@email.com',     '0304-5556677', 'Intermediate', TO_DATE('2024-03-05','YYYY-MM-DD'));
INSERT INTO customer VALUES (6,  'Maryam Tariq Awan',   'maryam.tariq@email.com',     '0305-6667788', 'Advanced',     TO_DATE('2024-03-20','YYYY-MM-DD'));
INSERT INTO customer VALUES (7,  'Bilal Hussain Shah',  'bilal.hussain@email.com',    '0306-7778899', 'Beginner',     TO_DATE('2024-04-02','YYYY-MM-DD'));
INSERT INTO customer VALUES (8,  'Zainab Imran Butt',   'zainab.imran@email.com',     '0307-8889900', 'Intermediate', TO_DATE('2024-04-18','YYYY-MM-DD'));
INSERT INTO customer VALUES (9,  'Hamza Saeed Khan',    'hamza.saeed@email.com',      '0308-9990011', 'Advanced',     TO_DATE('2024-05-07','YYYY-MM-DD'));
INSERT INTO customer VALUES (10, 'Nadia Usman Chaudhry','nadia.usman@email.com',      '0309-0001122', 'Beginner',     TO_DATE('2024-05-22','YYYY-MM-DD'));

-- course table - inserting 5 records
INSERT INTO course VALUES (1, 'Digital Illustration Basics',    'Studio', 'Beginner',     TO_DATE('2024-02-01','YYYY-MM-DD'), TO_DATE('2024-04-01','YYYY-MM-DD'), 15000, 20);
INSERT INTO course VALUES (2, 'Advanced Photoshop Techniques',  'Studio', 'Advanced',     TO_DATE('2024-03-01','YYYY-MM-DD'), TO_DATE('2024-05-01','YYYY-MM-DD'), 25000, 15);
INSERT INTO course VALUES (3, 'Logo Design Fundamentals',       'Online', 'Intermediate', TO_DATE('2024-04-01','YYYY-MM-DD'), TO_DATE('2024-06-01','YYYY-MM-DD'), 12000, 30);
INSERT INTO course VALUES (4, 'Motion Graphics with After FX',  'Online', 'Advanced',     TO_DATE('2024-05-01','YYYY-MM-DD'), TO_DATE('2024-07-01','YYYY-MM-DD'), 20000, 25);
INSERT INTO course VALUES (5, 'UI/UX Design Principles',        'Studio', 'Intermediate', TO_DATE('2024-06-01','YYYY-MM-DD'), TO_DATE('2024-08-01','YYYY-MM-DD'), 18000, 20);

-- enrollment table - inserting 10 records
INSERT INTO enrollment VALUES (1,  1, 1, TO_DATE('2024-01-20','YYYY-MM-DD'), 'Paid');
INSERT INTO enrollment VALUES (2,  2, 3, TO_DATE('2024-01-25','YYYY-MM-DD'), 'Paid');
INSERT INTO enrollment VALUES (3,  3, 2, TO_DATE('2024-02-10','YYYY-MM-DD'), 'Paid');
INSERT INTO enrollment VALUES (4,  4, 1, TO_DATE('2024-02-15','YYYY-MM-DD'), 'Pending');
INSERT INTO enrollment VALUES (5,  5, 3, TO_DATE('2024-03-10','YYYY-MM-DD'), 'Paid');
INSERT INTO enrollment VALUES (6,  6, 4, TO_DATE('2024-03-25','YYYY-MM-DD'), 'Paid');
INSERT INTO enrollment VALUES (7,  7, 5, TO_DATE('2024-04-05','YYYY-MM-DD'), 'Pending');
INSERT INTO enrollment VALUES (8,  8, 3, TO_DATE('2024-04-20','YYYY-MM-DD'), 'Paid');
INSERT INTO enrollment VALUES (9,  9, 2, TO_DATE('2024-05-10','YYYY-MM-DD'), 'Paid');
INSERT INTO enrollment VALUES (10, 10, 1, TO_DATE('2024-05-25','YYYY-MM-DD'), 'Pending');

-- one_on_one_session table - inserting 7 records
INSERT INTO one_on_one_session VALUES (1, 1, TO_DATE('2024-02-05','YYYY-MM-DD'), 2, 5000,  'Paid');
INSERT INTO one_on_one_session VALUES (2, 2, TO_DATE('2024-02-12','YYYY-MM-DD'), 3, 7500,  'Paid');
INSERT INTO one_on_one_session VALUES (3, 3, TO_DATE('2024-03-08','YYYY-MM-DD'), 1, 3000,  'Pending');
INSERT INTO one_on_one_session VALUES (4, 5, TO_DATE('2024-03-22','YYYY-MM-DD'), 2, 5000,  'Paid');
INSERT INTO one_on_one_session VALUES (5, 6, TO_DATE('2024-04-10','YYYY-MM-DD'), 4, 10000, 'Paid');
INSERT INTO one_on_one_session VALUES (6, 8, TO_DATE('2024-04-28','YYYY-MM-DD'), 2, 5000,  'Pending');
INSERT INTO one_on_one_session VALUES (7, 9, TO_DATE('2024-05-15','YYYY-MM-DD'), 3, 7500,  'Paid');

-- online_tutorial table - inserting 5 records
INSERT INTO online_tutorial VALUES (1, 'Colour Theory for Designers',     'Learn the fundamentals of colour palettes and psychology.',        'Y');
INSERT INTO online_tutorial VALUES (2, 'Typography Mastery',               'Deep dive into fonts, spacing, and typographic hierarchy.',        'Y');
INSERT INTO online_tutorial VALUES (3, 'Vector Art in Illustrator',        'Step-by-step guide to creating clean vector illustrations.',       'Y');
INSERT INTO online_tutorial VALUES (4, 'Social Media Graphic Templates',   'Design eye-catching posts for Instagram, Facebook, and LinkedIn.', 'Y');
INSERT INTO online_tutorial VALUES (5, 'Introduction to 3D Modelling',     'Basics of Blender for graphic design purposes.',                   'N');

-- competition table - inserting 3 records
INSERT INTO competition VALUES (1, 'National Poster Design Challenge', TO_DATE('2024-03-01','YYYY-MM-DD'), TO_DATE('2024-03-31','YYYY-MM-DD'), 'Cash prize PKR 50,000 + Certificate');
INSERT INTO competition VALUES (2, 'Brand Identity Competition',       TO_DATE('2024-05-01','YYYY-MM-DD'), TO_DATE('2024-05-31','YYYY-MM-DD'), 'Trophy + PKR 30,000 + Feature in Magazine');
INSERT INTO competition VALUES (3, 'Digital Art Showcase 2024',        TO_DATE('2024-07-01','YYYY-MM-DD'), TO_DATE('2024-07-31','YYYY-MM-DD'), 'PKR 25,000 + Exhibition Slot');

-- competition_entry table - inserting 10 records
INSERT INTO competition_entry VALUES (1,  1, 1,  TO_DATE('2024-03-10','YYYY-MM-DD'), 88.50, 'Winner');
INSERT INTO competition_entry VALUES (2,  1, 2,  TO_DATE('2024-03-12','YYYY-MM-DD'), 79.00, 'Submitted');
INSERT INTO competition_entry VALUES (3,  1, 3,  TO_DATE('2024-03-15','YYYY-MM-DD'), 92.00, 'Submitted');
INSERT INTO competition_entry VALUES (4,  2, 4,  TO_DATE('2024-05-08','YYYY-MM-DD'), 65.00, 'Rejected');
INSERT INTO competition_entry VALUES (5,  2, 5,  TO_DATE('2024-05-10','YYYY-MM-DD'), 87.50, 'Winner');
INSERT INTO competition_entry VALUES (6,  2, 6,  TO_DATE('2024-05-14','YYYY-MM-DD'), 80.00, 'Submitted');
INSERT INTO competition_entry VALUES (7,  3, 7,  TO_DATE('2024-07-05','YYYY-MM-DD'), 74.00, 'Submitted');
INSERT INTO competition_entry VALUES (8,  3, 8,  TO_DATE('2024-07-09','YYYY-MM-DD'), 91.50, 'Winner');
INSERT INTO competition_entry VALUES (9,  3, 9,  TO_DATE('2024-07-12','YYYY-MM-DD'), 83.00, 'Submitted');
INSERT INTO competition_entry VALUES (10, 3, 10, TO_DATE('2024-07-20','YYYY-MM-DD'), 55.00, 'Rejected');

-- studio_booking table - inserting 10 records
INSERT INTO studio_booking VALUES (1,  1,  TO_DATE('2024-02-08','YYYY-MM-DD'), 3, 'Y');
INSERT INTO studio_booking VALUES (2,  2,  TO_DATE('2024-02-20','YYYY-MM-DD'), 2, 'N');
INSERT INTO studio_booking VALUES (3,  3,  TO_DATE('2024-03-05','YYYY-MM-DD'), 4, 'Y');
INSERT INTO studio_booking VALUES (4,  4,  TO_DATE('2024-03-18','YYYY-MM-DD'), 1, 'Y');
INSERT INTO studio_booking VALUES (5,  5,  TO_DATE('2024-04-02','YYYY-MM-DD'), 3, 'N');
INSERT INTO studio_booking VALUES (6,  6,  TO_DATE('2024-04-15','YYYY-MM-DD'), 5, 'Y');
INSERT INTO studio_booking VALUES (7,  7,  TO_DATE('2024-05-01','YYYY-MM-DD'), 2, 'Y');
INSERT INTO studio_booking VALUES (8,  8,  TO_DATE('2024-05-14','YYYY-MM-DD'), 3, 'N');
INSERT INTO studio_booking VALUES (9,  9,  TO_DATE('2024-06-03','YYYY-MM-DD'), 4, 'Y');
INSERT INTO studio_booking VALUES (10, 10, TO_DATE('2024-06-20','YYYY-MM-DD'), 2, 'Y');

COMMIT;

