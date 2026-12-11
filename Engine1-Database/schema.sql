
CREATE DATABASE IF NOT EXISTS attendance_db;
USE attendance_db;

CREATE TABLE students (
    usn VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    division CHAR(1) NOT NULL,
    semester TINYINT NOT NULL
);

CREATE TABLE faculty (
    faculty_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL
);

CREATE TABLE subjects (
    subject_code VARCHAR(20) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    semester TINYINT NOT NULL
);

CREATE TABLE faculty_subject (
    id INT AUTO_INCREMENT PRIMARY KEY,
    faculty_id INT NOT NULL,
    subject_code VARCHAR(20) NOT NULL,
    UNIQUE (faculty_id, subject_code),
    FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id),
    FOREIGN KEY (subject_code) REFERENCES subjects(subject_code)
);

CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    usn VARCHAR(20) NOT NULL,
    subject_code VARCHAR(20) NOT NULL,
    class_date DATE NOT NULL,
    status ENUM('P','A','OD') NOT NULL,
    marked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usn) REFERENCES students(usn),
    FOREIGN KEY (subject_code) REFERENCES subjects(subject_code),
    UNIQUE (usn, subject_code, class_date)
);

CREATE TABLE audit_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action_type VARCHAR(50) NOT NULL,
    details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE VIEW v_attendance_summary AS
SELECT
    s.usn,
    s.name,
    sub.subject_code,
    sub.subject_name,
    COUNT(a.attendance_id) AS total_classes,
    SUM(CASE WHEN a.status IN ('P','OD') THEN 1 ELSE 0 END) AS attended_classes,
    ROUND(
        100.0 * SUM(CASE WHEN a.status IN ('P','OD') THEN 1 ELSE 0 END)
        / NULLIF(COUNT(a.attendance_id), 0), 2
    ) AS attendance_percentage
FROM students s
CROSS JOIN subjects sub
LEFT JOIN attendance a
    ON a.usn = s.usn
    AND a.subject_code = sub.subject_code
GROUP BY s.usn, s.name, sub.subject_code, sub.subject_name;
