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
