-- Combined copy of sql/01_schema.sql, sql/02_sample_data.sql and sql/03_queries.sql for one-step import.
-- Edit those three files, not this one.

-- =====================================================================
-- 01_schema.sql
-- Creates the database and its three related tables.
-- =====================================================================

CREATE DATABASE student_performance_db;
USE student_performance_db;

-- students: one row per student
CREATE TABLE students (
    student_id   INT PRIMARY KEY,
    first_name   VARCHAR(50)  NOT NULL,
    last_name    VARCHAR(50)  NOT NULL,
    email        VARCHAR(100) NOT NULL,
    major        VARCHAR(50)  NOT NULL,
    study_year   INT          NOT NULL
);

-- courses: one row per course
CREATE TABLE courses (
    course_id     INT PRIMARY KEY,
    course_code   VARCHAR(10)  NOT NULL,
    course_name   VARCHAR(100) NOT NULL,
    credit_hours  INT          NOT NULL,
    instructor    VARCHAR(100) NOT NULL
);

-- academic_records: one row per student per course
-- This table links students and courses (relationship table)
CREATE TABLE academic_records (
    record_id         INT PRIMARY KEY,
    student_id        INT          NOT NULL,
    course_id         INT          NOT NULL,
    semester          VARCHAR(20)  NOT NULL,
    attendance_rate   DECIMAL(5,2) NOT NULL,
    assignment_score  DECIMAL(5,2) NOT NULL,
    midterm_score     DECIMAL(5,2) NOT NULL,
    final_exam_score  DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- =====================================================================
-- 02_sample_data.sql
-- Inserts fictional sample data: 10 students, 10 courses, 20 records.
-- All names and email addresses are fictional.
-- =====================================================================

USE student_performance_db;

INSERT INTO students (student_id, first_name, last_name, email, major, study_year) VALUES
(1001, 'Ahmed',  'Al Mansoori', 'ahmed.almansoori@example.com', 'Artificial Intelligence', 2),
(1002, 'Fatima', 'Al Hammadi',  'fatima.alhammadi@example.com', 'Computer Science',        2),
(1003, 'Omar',   'Khalid',      'omar.khalid@example.com',      'Information Systems',     1),
(1004, 'Sara',   'Mohamed',     'sara.mohamed@example.com',     'Artificial Intelligence', 3),
(1005, 'Yousef', 'Al Nuaimi',   'yousef.alnuaimi@example.com',  'Computer Science',        1),
(1006, 'Mariam', 'Al Shamsi',   'mariam.alshamsi@example.com',  'Artificial Intelligence', 2),
(1007, 'Khalid', 'Al Zaabi',    'khalid.alzaabi@example.com',   'Information Systems',     1),
(1008, 'Noura',  'Al Ketbi',    'noura.alketbi@example.com',    'Computer Science',        3),
(1009, 'Hamdan', 'Al Falasi',   'hamdan.alfalasi@example.com',  'Artificial Intelligence', 2),
(1010, 'Aisha',  'Rahman',      'aisha.rahman@example.com',     'Information Systems',     3);

INSERT INTO courses (course_id, course_code, course_name, credit_hours, instructor) VALUES
(101, 'DB101',   'Database Management Systems',             3, 'Dr. Nadia Karim'),
(102, 'AI101',   'Introduction to Artificial Intelligence', 3, 'Dr. Omar Siddiqui'),
(103, 'MATH101', 'Calculus I',                              3, 'Dr. Laila Hassan'),
(104, 'CS101',   'Programming Fundamentals',                3, 'Dr. Rami Nasser'),
(105, 'CS201',   'Data Structures',                         3, 'Dr. Rami Nasser'),
(106, 'STAT201', 'Statistics and Probability',              3, 'Dr. Laila Hassan'),
(107, 'ENG101',  'Academic English',                        2, 'Ms. Jane Porter'),
(108, 'WEB201',  'Web Development',                         3, 'Dr. Tariq Haddad'),
(109, 'AI301',   'Machine Learning',                        3, 'Dr. Omar Siddiqui'),
(110, 'MATH201', 'Discrete Mathematics',                    3, 'Dr. Salma Youssef');

INSERT INTO academic_records (record_id, student_id, course_id, semester, attendance_rate, assignment_score, midterm_score, final_exam_score) VALUES
(1,  1001, 101, 'Fall 2026', 95.00, 92.00, 88.00, 90.00),
(2,  1001, 102, 'Fall 2026', 92.00, 88.00, 85.00, 87.00),
(3,  1002, 101, 'Fall 2026', 88.00, 80.00, 75.00, 78.00),
(4,  1002, 103, 'Fall 2026', 85.00, 78.00, 70.00, 72.00),
(5,  1003, 104, 'Fall 2026', 62.00, 55.00, 48.00, 45.00),
(6,  1003, 106, 'Fall 2026', 58.00, 50.00, 52.00, 40.00),
(7,  1004, 105, 'Fall 2026', 97.00, 95.00, 93.00, 96.00),
(8,  1004, 109, 'Fall 2026', 94.00, 90.00, 91.00, 89.00),
(9,  1005, 107, 'Fall 2026', 75.00, 70.00, 65.00, 60.00),
(10, 1005, 108, 'Fall 2026', 70.00, 68.00, 58.00, 55.00),
(11, 1006, 102, 'Fall 2026', 90.00, 85.00, 82.00, 84.00),
(12, 1006, 110, 'Fall 2026', 89.00, 80.00, 79.00, 81.00),
(13, 1007, 103, 'Fall 2026', 55.00, 45.00, 50.00, 42.00),
(14, 1007, 104, 'Fall 2026', 65.00, 60.00, 55.00, 58.00),
(15, 1008, 108, 'Fall 2026', 93.00, 91.00, 87.00, 92.00),
(16, 1008, 101, 'Fall 2026', 91.00, 89.00, 84.00, 88.00),
(17, 1009, 109, 'Fall 2026', 80.00, 72.00, 68.00, 70.00),
(18, 1009, 105, 'Fall 2026', 78.00, 74.00, 66.00, 63.00),
(19, 1010, 106, 'Fall 2026', 86.00, 82.00, 77.00, 80.00),
(20, 1010, 107, 'Fall 2026', 99.00, 96.00, 94.00, 95.00);

-- =====================================================================
-- 03_queries.sql
-- Retrieves and calculates grades, then labels each record
-- 'At Risk' or 'On Track' with a fixed rule (weighted grade below 60).
-- =====================================================================

USE student_performance_db;

-- Query 1: Display all student information
SELECT * FROM students;

-- Query 2: Display all course information
SELECT * FROM courses;

-- Query 3: Retrieve the grades of all students
SELECT student_id, course_id, assignment_score, midterm_score, final_exam_score
FROM academic_records;

-- Query 4: Retrieve the grades of one student (student 1003)
SELECT student_id, course_id, attendance_rate, assignment_score, midterm_score, final_exam_score
FROM academic_records
WHERE student_id = 1003;

-- Query 5: Calculate the average grade of each record
-- (average of assignment, midterm and final exam)
SELECT record_id, student_id, course_id,
       (assignment_score + midterm_score + final_exam_score) / 3 AS average_grade
FROM academic_records;

-- Query 6: Calculate the weighted final grade of each record
-- (Assignment 30% + Midterm 30% + Final Exam 40%)
SELECT record_id, student_id, course_id,
       assignment_score * 0.30 + midterm_score * 0.30 + final_exam_score * 0.40 AS weighted_grade
FROM academic_records;

-- Query 7: Total and average final exam score of student 1001
-- (each student is registered in exactly 2 courses, so the total is divided by 2)
SELECT SUM(final_exam_score) AS total_final_score,
       SUM(final_exam_score) / 2 AS average_final_score
FROM academic_records
WHERE student_id = 1001;

-- Query 8: Total credit hours of all courses
SELECT SUM(credit_hours) AS total_credit_hours
FROM courses;

-- Query 9: UPDATE - correct a student's attendance rate
-- (done before the labelling steps, so every later table uses the corrected value)
UPDATE academic_records
SET attendance_rate = 72.00
WHERE record_id = 10;

SELECT record_id, student_id, attendance_rate
FROM academic_records
WHERE record_id = 10;

-- Query 10: ALTER - add a column that stores the performance status
ALTER TABLE academic_records ADD performance_status VARCHAR(20);

-- Query 11: UPDATE - label each record as 'At Risk' or 'On Track'
-- (rule: weighted grade below 60 = At Risk)
UPDATE academic_records
SET performance_status = 'At Risk'
WHERE assignment_score * 0.30 + midterm_score * 0.30 + final_exam_score * 0.40 < 60;

UPDATE academic_records
SET performance_status = 'On Track'
WHERE assignment_score * 0.30 + midterm_score * 0.30 + final_exam_score * 0.40 >= 60;

SELECT record_id, student_id, course_id, attendance_rate, performance_status
FROM academic_records;

-- Query 12: CREATE TABLE FROM TABLE - save the records that need academic support
CREATE TABLE at_risk_records AS
SELECT record_id, student_id, course_id, attendance_rate,
       assignment_score, midterm_score, final_exam_score
FROM academic_records
WHERE performance_status = 'At Risk';

-- CREATE TABLE ... AS SELECT does not copy keys, so add the primary key
ALTER TABLE at_risk_records ADD PRIMARY KEY (record_id);

SELECT * FROM at_risk_records;

-- Query 13: DELETE - insert a test student by mistake, then delete that record
INSERT INTO students (student_id, first_name, last_name, email, major, study_year)
VALUES (1099, 'Test', 'Student', 'test.student@example.com', 'Computer Science', 1);

DELETE FROM students
WHERE student_id = 1099;

SELECT * FROM students WHERE student_id = 1099;

-- Query 14: DROP - create a temporary backup table, then delete the full table
CREATE TABLE students_backup AS
SELECT * FROM students;

DROP TABLE students_backup;
