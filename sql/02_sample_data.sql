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
