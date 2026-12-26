
USE attendance_db;

-- =========================================
-- 1. STUDENTS
-- Semester 5 = semester_id 5
-- Division A = division_id 1
-- =========================================

INSERT IGNORE INTO students
(usn, name, email, division_id, semester_id)
VALUES
('01FE24BCA274', 'Soumya', 'soumya274@example.com', 1, 5),
('01FE24BCA275', 'Divya', 'divya275@example.com', 1, 5),
('01FE24BCA276', 'Akkamma', 'akkamma276@example.com', 1, 5),
('01FE24BCA278', 'Kartik', 'kartik278@example.com', 1, 5),
('01FE24BCA279', 'Kartik2', 'kartik279@example.com', 1, 5),
('01FE24BCA314', 'Gouri', 'gouri314@example.com', 2, 5),
('01FE24BCA317', 'Sanjana', 'sanjana317@example.com', 2, 5);

-- =========================================
-- 2. SUBJECTS
-- Semester 5 = semester_id 5
-- =========================================

INSERT IGNORE INTO subjects
(subject_code, subject_name, semester_id, is_active)
VALUES
('BCA107', 'C Programming', 5, 1),
('BCA301', 'Database Management Systems', 5, 1),
('BCA101', 'Mini Project', 5, 1),
('BCA106', 'Operating System', 5, 1);

-- =========================================
-- 3. FACULTY
-- =========================================

INSERT IGNORE INTO faculty_data
(faculty_name, department, email, is_active)
VALUES
('Prof. Pavankumar Vadavi', 'BCA', 'pavankumar@example.com', 1),
('Prof. Anusha', 'BCA', 'anusha@example.com', 1),
('Prof. Arun', 'BCA', 'arun@example.com', 1);

-- =========================================
-- 4. FACULTY SUBJECT ALLOCATION
-- =========================================

INSERT IGNORE INTO faculty_subject
(faculty_id, subject_code)
VALUES
(1, 'BCA107'),
(1, 'BCA301'),
(2, 'BCA101'),
(2, 'BCA106'),
(3, 'BCA301');

-- =========================================
-- 5. ATTENDANCE RECORDS
-- P = Present
-- A = Absent
-- =========================================

INSERT IGNORE INTO attendance
(usn, subject_code, class_date, status)
VALUES
-- Soumya - 100%
('01FE24BCA274', 'BCA301', '2026-12-01', 'P'),
('01FE24BCA274', 'BCA301', '2026-12-02', 'P'),
('01FE24BCA274', 'BCA301', '2026-12-03', 'A'),
('01FE24BCA274', 'BCA301', '2026-12-04', 'P'),

-- Divya - 75%
('01FE24BCA275', 'BCA301', '2026-12-01', 'P'),
('01FE24BCA275', 'BCA301', '2026-12-02', 'P'),
('01FE24BCA275', 'BCA301', '2026-12-03', 'P'),
('01FE24BCA275', 'BCA301', '2026-12-04', 'A'),

-- Akkamma - 50%
('01FE24BCA276', 'BCA301', '2026-12-01', 'P'),
('01FE24BCA276', 'BCA301', '2026-12-02', 'A'),
('01FE24BCA276', 'BCA301', '2026-12-03', 'P'),
('01FE24BCA276', 'BCA301', '2026-12-04', 'A'),

-- Kartik - 75%
('01FE24BCA278', 'BCA107', '2026-12-01', 'P'),
('01FE24BCA278', 'BCA107', '2026-12-02', 'P'),
('01FE24BCA278', 'BCA107', '2026-12-03', 'A'),
('01FE24BCA278', 'BCA107', '2026-12-04', 'P'),

-- Kartik2 - 50%
('01FE24BCA279', 'BCA107', '2026-12-01', 'P'),
('01FE24BCA279', 'BCA107', '2026-12-02', 'A'),
('01FE24BCA279', 'BCA107', '2026-12-03', 'A'),
('01FE24BCA279', 'BCA107', '2026-12-04', 'P'),

-- Gouri - 100%
('01FE24BCA314', 'BCA106', '2026-12-01', 'P'),
('01FE24BCA314', 'BCA106', '2026-12-02', 'P'),
('01FE24BCA314', 'BCA106', '2026-12-03', 'P'),
('01FE24BCA314', 'BCA106', '2026-12-04', 'P'),

-- Sanjana - 50%
('01FE24BCA317', 'BCA101', '2026-12-01', 'P'),
('01FE24BCA317', 'BCA101', '2026-12-02', 'A'),
('01FE24BCA317', 'BCA101', '2026-12-03', 'P'),
('01FE24BCA317', 'BCA101', '2026-12-04', 'A');

-- =========================================
-- 6. AUDIT LOG
-- =========================================

INSERT IGNORE INTO audit_log
(action_type, details, action_by)
VALUES
('ADD_STUDENT', 'Sample students inserted into database', 'admin'),
('ADD_SUBJECT', 'Sample subjects inserted into database', 'admin'),
('ADD_FACULTY', 'Sample faculty records inserted', 'admin'),
('MARK_ATTENDANCE', 'Sample attendance records inserted', 'admin');

-- =========================================
-- END OF SAMPLE DATA
-- =========================================
