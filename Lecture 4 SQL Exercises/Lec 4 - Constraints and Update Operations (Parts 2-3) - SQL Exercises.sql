-- =====================================================================
--  Introduction to Database Systems (62153)
--  Lecture 4, Parts 2 and 3: Constraints and Update Operations
--  SQL EXERCISES
--  Instructor: Mohamed Al-Kumati
--  SQL Server 2022 (SSMS)
--
--  Write each statement, highlight it and press F5.
-- =====================================================================


-- SETUP (run once)
USE master;
GO
DROP DATABASE IF EXISTS lec4_hospital;
GO
CREATE DATABASE lec4_hospital;
GO
USE lec4_hospital;
GO


-- =====================================================================
-- PART 2. CONSTRAINTS
-- =====================================================================

-- Ex 1. Create a table called department with two columns, in this order:
--   - dept_name: the department name, text of up to 20 characters (VARCHAR(20)).
--     It cannot be empty (NOT NULL) and no two departments can have the
--     same name (UNIQUE).
--   - dept_no: the department number, a whole number (INT). It is the
--     primary key.
-- Syntax:
--   CREATE TABLE table_name (
--       column_name  data_type  constraint,
--       ...
--       PRIMARY KEY (column, ...),
--       FOREIGN KEY (column) REFERENCES other_table (column)
--   );
--   Constraints: NOT NULL, UNIQUE, PRIMARY KEY, CHECK (condition)
-- Your answer:


-- Ex 2. Create a table called doctor with six columns, in this order:
--   - fname: first name, text of up to 15 characters (VARCHAR(15)), cannot be empty.
--   - lname: last name, text of up to 15 characters (VARCHAR(15)), cannot be empty.
--   - doctor_id: the doctor's ID, exactly 5 characters (CHAR(5)), like 'D1001'.
--     It is the primary key.
--   - sex: one character (CHAR(1)). Add a CHECK so it can only be 'M' or 'F'.
--   - salary: a number with 2 decimal places (DECIMAL(10,2)). Add a CHECK so
--     it must be more than 0.
--   - dept_no: the doctor's department number, a whole number (INT), cannot be
--     empty. It is a foreign key that refers to dept_no in the department table.
-- Syntax: same as Ex 1. A CHECK looks like  CHECK (salary > 0)
--         or  CHECK (sex IN ('M', 'F'))
-- Your answer:


-- Ex 3. Create two more tables.
--   First, a table called patient with three columns, in this order:
--   - patient_name: the patient's full name, text of up to 30 characters
--     (VARCHAR(30)). It cannot be empty.
--   - patient_id: the patient's number, a whole number (INT). It is the
--     primary key.
--   - dept_no: the department the patient is staying in, a whole number (INT),
--     cannot be empty. It is a foreign key that refers to dept_no in department.
--   Then, a table called treats (which doctor treats which patient) with
--   three columns, in this order:
--   - doctor_id: the doctor's ID, exactly 5 characters (CHAR(5)). It is a
--     foreign key that refers to doctor_id in doctor.
--   - patient_id: the patient's number, a whole number (INT). It is a
--     foreign key that refers to patient_id in patient.
--   - visits: how many times the doctor visits the patient per week, a whole
--     number (INT).
--   The primary key of treats is the two columns together: (doctor_id, patient_id).
-- Syntax: same as Ex 1.
-- Your answer:


-- Ex 4. Fill the tables with data. Some rows are already written; you
--   write the others yourself. Do the steps in order, because a row can
--   only refer to a department, doctor or patient that already exists.
-- Syntax:
--   INSERT INTO table_name VALUES (value1, value2, ...);
--   The values go in the same order as the columns in CREATE TABLE.
--   Text goes in single quotes ('Cardiology'); numbers do not (5).

-- Step 1. Two departments are written for you. Add a third one yourself:
--   department number 5, named Cardiology.
INSERT INTO department VALUES ('Emergency', 1);
INSERT INTO department VALUES ('Surgery', 4);
-- Your answer:

GO

-- Step 2. Four doctors are written for you. Add a fifth one yourself:
--   Ali Hassan, doctor ID D1005, sex M, salary 30000, in department 5.
INSERT INTO doctor VALUES ('Omar',   'Salem', 'D1001', 'M', 55000, 1);
INSERT INTO doctor VALUES ('Huda',   'Ali',   'D1002', 'F', 43000, 4);
INSERT INTO doctor VALUES ('Sara',   'Nouri', 'D1003', 'F', 25000, 4);
INSERT INTO doctor VALUES ('Khaled', 'Fathi', 'D1004', 'M', 40000, 5);
-- Your answer:

GO

-- Step 3. Add all three patients yourself:
--   Mona Saad, patient number 101, staying in department 5.
--   Yousef Adel, patient number 102, staying in department 5.
--   Rami Tarek, patient number 110, staying in department 4.
-- Your answer:


GO

-- Step 4. Two treats rows are written for you. Add two more yourself:
--   Ali Hassan (D1005) visits patient 101 three times a week.
--   Ali Hassan (D1005) visits patient 102 twice a week.
INSERT INTO treats VALUES ('D1004', 102, 1);
INSERT INTO treats VALUES ('D1003', 110, 4);
-- Your answer:


GO

-- Step 5. Look at what is in each table now.
SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM treats;
GO

-- Ex 5. The treats table already exists. Change it with ALTER TABLE to
--   add a CHECK constraint called treats_visits_chk, so that visits must be
--   0 or more.
-- Syntax:
--   ALTER TABLE table_name ADD CONSTRAINT constraint_name CHECK (condition);
-- Your answer:


-- =====================================================================
-- PART 3. UPDATE OPERATIONS
-- Each statement below is already written for you. Before you run it,
-- write after "Answer:" whether the DBMS will ACCEPT it or REJECT it.
-- If it is rejected, also write which constraint it breaks: domain, key,
-- entity integrity or referential integrity. Then run it to check.
-- =====================================================================

-- Ex 6. INSERT: add new rows.
-- (a) Add doctor Ahmad Kamal, ID D1006, sex M, salary 25000, in department 4.
--     Answer:
INSERT INTO doctor VALUES ('Ahmad', 'Kamal', 'D1006', 'M', 25000, 4);
GO
-- (b) Add doctor Nadia Faraj with ID D1005 (Ali Hassan already has this ID).
--     Answer:
INSERT INTO doctor VALUES ('Nadia', 'Faraj', 'D1005', 'F', 25000, 5);
GO
-- (c) Add doctor Tarek Zaid with no ID at all (NULL).
--     Answer:
INSERT INTO doctor VALUES ('Tarek', 'Zaid', NULL, 'M', 38000, 5);
GO
-- (d) Add doctor Laila Mansour in department 7 (there is no department 7).
--     Answer:
INSERT INTO doctor VALUES ('Laila', 'Mansour', 'D1007', 'F', 28000, 7);
GO
-- (e) Add doctor Samir Bakr with sex 'X'.
--     Answer:
INSERT INTO doctor VALUES ('Samir', 'Bakr', 'D1008', 'X', 58000, 1);
GO
-- (f) Record that Khaled Fathi visits patient 110 -5 times a week.
--     Answer:
INSERT INTO treats VALUES ('D1004', 110, -5);
GO

-- Ex 7. DELETE: remove rows.
-- (a) Remove the row saying Sara Nouri (D1003) treats patient 110.
--     Answer:
DELETE FROM treats WHERE doctor_id = 'D1003' AND patient_id = 110;
GO
-- (b) Remove the doctor Ali Hassan (D1005). He still treats patients 101 and 102.
--     Answer:
DELETE FROM doctor WHERE doctor_id = 'D1005';
GO
-- (c) Remove the doctor Sara Nouri (D1003).
--     Answer:
DELETE FROM doctor WHERE doctor_id = 'D1003';
GO

-- Ex 8. UPDATE: change existing rows.
-- (a) Change Ali Hassan's salary to 32000.
--     Answer:
UPDATE doctor SET salary = 32000 WHERE doctor_id = 'D1005';
GO
-- (b) Move Ali Hassan to department 7.
--     Answer:
UPDATE doctor SET dept_no = 7 WHERE doctor_id = 'D1005';
GO
-- (c) Change Ali Hassan's ID to D1001 (Omar Salem already has this ID).
--     Answer:
UPDATE doctor SET doctor_id = 'D1001' WHERE doctor_id = 'D1005';
GO
-- (d) Change Khaled Fathi's salary to -100.
--     Answer:
UPDATE doctor SET salary = -100 WHERE doctor_id = 'D1004';
GO

SELECT * FROM doctor;
SELECT * FROM treats;
GO
