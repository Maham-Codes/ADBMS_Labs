# GraphicsStudioDB - Oracle Database Project

---

## cs 236: adv. database management system
**assignment 1**

**team members:**
- maham mansoor 
- mehak chaudhry 
- arham fatima 


---

## case study 12: it's all about graphics

Justine Batter is a graphic designer with several years' experience in the design field. She specialises in graphic design but now wishes to broaden this further to also cater for the following areas:
- Expand from printed graphic design to the web environment
- Courses
- Training 1 on 1
- Online training
- Enjoy a coffee in our relaxing meeting room

She has contracted you to design a completely new website from scratch. She would like the site to convey an atmosphere which is friendly and inviting, and which targets the key areas mentioned above. She also wishes for the following features to be developed as well.

A basic graphic design online tutorial which covers the following:
- Layout design
- Importance of colours
- The resulting graphics design
- Descriptions of professional graphics packages available
- Backing up files

Justine Batter is also planning to run short courses in graphic design & development at her studio which would cater for absolute beginners to advanced. These would run one night a week for three weeks and online. She also offers one-on-one tuition as well. In addition to this she also wishes to run regular competitions to attract her target markets.

**Some comments from Justine Batter's potential customers:**

"… The teaching and instruction are absolutely dynamic; they have the ability to break down and teach it at a level suited to the student. I just look at the number of students that have had different skill levels and what he has managed to do for them."

"... the idea of having a coffee (was a good one) in a lovely relaxing setting was exciting, but the manner and professionalism of their work made me what to tell all my friends."

"… I feel like I really am behind the times with all the new wiz bang gadgets that we have these days. So to get a professional do such a great job but my mind at ease."

---

## database system overview

Complete database system for a Graphics Design Studio with customer management, course enrollment, competitions, and booking features.

---

## project structure

```
ADBMS Assignment/
├── setup_user_complete.sql          # user setup (run as sys)
├── Task2_Creation.sql                # schema creation (8 tables)
├── Task2_Insertion.sql               # sample data insertion
├── test.sql                          # data verification queries
├── Task4.sql                         # advanced sql queries
└── Task3.sql/
    ├── stored_proc.sql               # enrollment procedure
    ├── function.sql                  # revenue calculation function
    ├── trigger.sql                   # course capacity trigger
    └── cursor_proc.sql               # customer activity report
```

---

## execution order

### **STEP 1: User Setup (Run as SYS)**

**connection required:** sys user with sysdba role

**file to execute:** `setup_user_complete.sql`

**what it does:**
- drops existing c##graphics_user if present
- creates new user: `c##graphics_user` with password `oracle123`
- grants all necessary privileges (create session, connect, resource, etc.)
- verifies user and privileges

**after this step:** disconnect from sys

---

### **STEP 2: Create New Connection**

**in sql developer:**
1. click the green `+` icon (new connection)
2. fill in:
   - **connection name:** graphicsstudio
   - **username:** `c##graphics_user`
   - **password:** `oracle123`
   - **role:** **default** (not sysdba!)
   - keep other settings same as your sys connection
3. click **test** → should show "status: success"
4. click **save**
5. click **connect**

---

### **STEP 3: Schema and Data Setup (Run as c##graphics_user)**

#### **3.1 Create Database Schema**

**file:** `Task2_Creation.sql`

**what it does:**
- drops existing tables (if any) using error-handled pl/sql blocks
- creates 8 tables:
  1. CUSTOMER
  2. COURSE
  3. ENROLLMENT
  4. ONE_ON_ONE_SESSION
  5. ONLINE_TUTORIAL
  6. COMPETITION
  7. COMPETITION_ENTRY
  8. STUDIO_BOOKING
- all constraints included: primary key, foreign key, not null, unique, check, default

**expected result:** all 8 tables created successfully

---

#### **3.2 Insert Sample Data**

**File:** `Task2_Insertion.sql`

**what it does:**
- inserts 10 customers
- inserts 5 courses
- inserts 10 enrollments
- inserts 7 one-on-one sessions
- inserts 5 online tutorials
- inserts 3 competitions
- inserts 10 competition entries
- inserts 10 studio bookings
- commits all data

**expected result:** 60 rows inserted successfully

---

#### **3.3 Verify Data**

**File:** `test.sql`

**what it does:**
- shows row count for each table
- displays all data from each table
- summary report of total rows

**expected output:**
- CUSTOMER: 10 rows
- COURSE: 5 rows
- ENROLLMENT: 10 rows
- ONE_ON_ONE_SESSION: 7 rows
- ONLINE_TUTORIAL: 5 rows
- COMPETITION: 3 rows
- COMPETITION_ENTRY: 10 rows
- STUDIO_BOOKING: 10 rows

---

### **STEP 4: PL/SQL Components (Run as c##graphics_user)**

#### **4.1 Stored Procedure**

**File:** `Task3.sql/stored_proc.sql`

**what it does:**
- creates procedure: `enrol_customer`
- validates customer and course existence
- checks for duplicate enrollment
- verifies course capacity
- inserts enrollment record
- runs 3 test cases:
  1. valid enrollment (should succeed)
  2. invalid customer id (should fail)
  3. duplicate enrollment (should fail)

**expected result:** procedure created + formatted test outputs

---

#### **4.2 Function**

**File:** `Task3.sql/function.sql`

**what it does:**
- creates function: `get_customer_total_revenue`
- calculates total revenue from paid courses and sessions
- returns revenue breakdown
- runs 4 test cases:
  1. customer with revenue
  2. customer with only enrollments
  3. invalid customer id
  4. high revenue customer

**expected result:** function created + revenue summaries displayed

---

#### **4.3 Trigger**

**File:** `Task3.sql/trigger.sql`

**what it does:**
- creates trigger: `trg_check_course_capacity`
- prevents enrollment when course is full
- runs 4 test cases:
  1. valid enrollment (succeeds)
  2. fill course to capacity (succeeds)
  3. attempt to exceed capacity (fails - expected)
  4. invalid course id (fails - expected)

**expected result:** trigger created + shows capacity protection working

---

#### **4.4 Cursor-Based Procedure**

**File:** `Task3.sql/cursor_proc.sql`

**what it does:**
- creates procedure: `generate_customer_activity_report`
- uses cursor to loop through all customers
- shows comprehensive activity for each:
  - course enrollments
  - one-on-one sessions
  - competition entries
  - studio bookings
  - total revenue paid
- automatically executes report

**expected result:** detailed activity report for all 10 customers

---

### **STEP 5: Advanced SQL Queries**

#### **5.1 Run Advanced Queries**

**File:** `Task4.sql`

**what it does:**
- **query 1:** analytical query using group by/having - finds popular courses
- **query 2:** analytical query - identifies high-value customers (>10k spend)
- **query 3:** subquery - finds customers who never entered competitions
- **query 4:** window function using dense_rank - ranks competition participants
- **query 5:** multi-table join - complete 360° customer activity view

**expected result:** 5 comprehensive query outputs showing various analytical insights

---

## quick start checklist

- [ ] connect to oracle as **sys** with **sysdba** role
- [ ] run `setup_user_complete.sql`
- [ ] disconnect from sys
- [ ] create new connection as **c##graphics_user** (password: oracle123, role: default)
- [ ] run `Task2_Creation.sql`
- [ ] run `Task2_Insertion.sql`
- [ ] run `test.sql` (verify 60 total rows)
- [ ] run `Task3.sql/stored_proc.sql`
- [ ] run `Task3.sql/function.sql`
- [ ] run `Task3.sql/trigger.sql`
- [ ] run `Task3.sql/cursor_proc.sql`
- [ ] run `Task4.sql` (advanced queries)

---

## database schema overview

### Tables
1. **CUSTOMER** - customer information and skill levels
2. **COURSE** - design courses (studio/online)
3. **ENROLLMENT** - course registrations with payment tracking
4. **ONE_ON_ONE_SESSION** - individual tutoring sessions
5. **ONLINE_TUTORIAL** - self-paced learning resources
6. **COMPETITION** - design competitions
7. **COMPETITION_ENTRY** - competition submissions with scores
8. **STUDIO_BOOKING** - physical studio space reservations

### PL/SQL Components
- **Procedure:** `enrol_customer` - business transaction for enrollment
- **Function:** `get_customer_total_revenue` - calculate customer revenue
- **Trigger:** `trg_check_course_capacity` - enforce course capacity limits
- **Cursor Procedure:** `generate_customer_activity_report` - comprehensive customer report

### Advanced SQL Queries
- analytical queries with group by/having
- subquery-based queries
- window functions (dense_rank)
- multi-table joins

---

## troubleshooting

### Issue: "ORA-00942: table or view does not exist" during DROP
**solution:** this is normal on first run. the error-handled blocks will skip non-existent tables.

### Issue: "ORA-01045: user lacks CREATE SESSION privilege"
**solution:** re-run `setup_user_complete.sql` as sys to grant proper privileges.

### Issue: "ORA-04089: cannot create triggers on objects owned by SYS"
**solution:** make sure you're connected as **c##graphics_user**, not as sys.

### Issue: DBMS_OUTPUT not showing
**solution:** run `SET SERVEROUTPUT ON;` or use the "run script" button (f5) instead of "run statement" (ctrl+enter).

---

## notes

- **username:** c##graphics_user
- **password:** oracle123
- **container database:** uses c## prefix for cdb compatibility
- **serveroutput:** automatically enabled in all pl/sql scripts
- **all scripts use proper error handling and display formatted output**

---

## assignment components covered

- **task 1: requirement analysis & design** - er diagram, normalization, business rules
- **task 2: database implementation** - 8 tables with all constraint types, sample data
- **task 3: pl/sql implementation** - stored procedure, function, trigger, cursor
- **task 4: advanced sql queries** - analytical queries, subqueries, window functions, joins

---

**created:** february 2026

**database:** oracle 12c+

**project:** graphicsstudiodb
