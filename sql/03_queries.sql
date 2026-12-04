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
