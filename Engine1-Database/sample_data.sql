
USE attendance_db;

INSERT INTO students
(usn, name, email, division, semester)
VALUES
('01FE24BCA274', 'Soumya', 'soumya@example.com', 'A', 5),
('01FE24BCA275', 'Divya', 'divya@example.com', 'A', 5),
('01FE24BCA276', 'Akkamma', 'akkamma@example.com', 'B', 5);

INSERT INTO faculty (name, email)
VALUES
('Prof. Pavankumar Vadavi', 'pavankumar@example.com');

INSERT INTO subjects (subject_code, subject_name, semester)
VALUES
('BCA501', 'Database Management Systems', 5),
('BCA502', 'Artificial Intelligence', 5);

INSERT INTO faculty_subject (faculty_id, subject_code)
VALUES
(1, 'BCA501'),
(1, 'BCA502');

INSERT INTO attendance
(usn, subject_code, class_date, status)
VALUES
('01FE24BCA274', 'BCA501', '2026-12-01', 'P'),
('01FE24BCA274', 'BCA501', '2026-12-02', 'P'),
('01FE24BCA274', 'BCA501', '2026-12-03', 'A'),
('01FE24BCA275', 'BCA501', '2026-12-01', 'P'),
('01FE24BCA275', 'BCA501', '2026-12-02', 'A'),
('01FE24BCA275', 'BCA501', '2026-12-03', 'A'),
('01FE24BCA276', 'BCA501', '2026-12-01', 'A'),
('01FE24BCA276', 'BCA501', '2026-12-02', 'A'),
('01FE24BCA276', 'BCA501', '2026-12-03', 'P');

INSERT INTO audit_log (action_type, details)
VALUES ('SETUP', 'Initial sample data inserted');
