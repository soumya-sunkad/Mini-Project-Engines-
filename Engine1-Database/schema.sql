-- Student Attendance Shortage Report System - MySQL 8+
-- Run schema.sql first, then optionally sample_data.sql.
CREATE DATABASE IF NOT EXISTS attendance_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE attendance_db;

CREATE TABLE IF NOT EXISTS semesters (
 semester_id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 semester_number TINYINT UNSIGNED NOT NULL UNIQUE,
 semester_name VARCHAR(30) NOT NULL,
 is_active BOOLEAN NOT NULL DEFAULT TRUE,
 CONSTRAINT chk_semester_number CHECK (semester_number BETWEEN 1 AND 8)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS divisions (
 division_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 division_name VARCHAR(10) NOT NULL UNIQUE,
 is_active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS students (
 usn VARCHAR(12) PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 division_id SMALLINT UNSIGNED NOT NULL,
 semester_id TINYINT UNSIGNED NOT NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (division_id) REFERENCES divisions(division_id),
 FOREIGN KEY (semester_id) REFERENCES semesters(semester_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS subjects (
 subject_code VARCHAR(20) PRIMARY KEY,
 subject_name VARCHAR(100) NOT NULL,
 semester_id TINYINT UNSIGNED NOT NULL,
 is_active BOOLEAN NOT NULL DEFAULT TRUE,
 FOREIGN KEY (semester_id) REFERENCES semesters(semester_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS faculty_data (
 faculty_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 faculty_name VARCHAR(100) NOT NULL,
 department VARCHAR(100) NOT NULL DEFAULT 'BCA',
 email VARCHAR(150) NOT NULL UNIQUE,
 is_active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS faculty_subject (
 allocation_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 faculty_id INT UNSIGNED NOT NULL,
 subject_code VARCHAR(20) NOT NULL,
 assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE KEY uq_faculty_subject (faculty_id, subject_code),
 FOREIGN KEY (faculty_id) REFERENCES faculty_data(faculty_id) ON DELETE CASCADE,
 FOREIGN KEY (subject_code) REFERENCES subjects(subject_code) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS attendance (
 attendance_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 usn VARCHAR(12) NOT NULL,
 subject_code VARCHAR(20) NOT NULL,
 class_date DATE NOT NULL,
 status ENUM('P','A') NOT NULL,
 marked_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE KEY uq_attendance (usn, subject_code, class_date),
 FOREIGN KEY (usn) REFERENCES students(usn) ON DELETE CASCADE,
 FOREIGN KEY (subject_code) REFERENCES subjects(subject_code) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS audit_log (
 audit_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 action_type VARCHAR(50) NOT NULL,
 details TEXT,
 action_by VARCHAR(100) DEFAULT 'admin',
 action_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS admin_users (
 admin_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 username VARCHAR(50) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 is_active BOOLEAN NOT NULL DEFAULT TRUE,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT IGNORE INTO semesters(semester_number,semester_name) VALUES
(1,'Semester 1'),(2,'Semester 2'),(3,'Semester 3'),(4,'Semester 4'),
(5,'Semester 5'),(6,'Semester 6'),(7,'Semester 7'),(8,'Semester 8');
INSERT IGNORE INTO divisions(division_name) VALUES('A'),('B'),('C'),('D'),('E'),('F');

CREATE OR REPLACE VIEW v_attendance_summary AS
SELECT
    s.usn,
    s.name AS student_name,
    s.division_id,
    s.semester_id,
    sub.subject_code,
    sub.subject_name,
    COUNT(a.attendance_id) AS total_classes,
    SUM(CASE
        WHEN a.status = 'P' THEN 1
        ELSE 0
    END) AS attended_classes,
    ROUND(
        100.0 * SUM(CASE
            WHEN a.status = 'P' THEN 1
            ELSE 0
        END) / NULLIF(COUNT(a.attendance_id), 0),
        2
    ) AS attendance_percentage
FROM students s
JOIN attendance a
    ON s.usn = a.usn
JOIN subjects sub
    ON a.subject_code = sub.subject_code
GROUP BY
    s.usn,
    s.name,
    s.division_id,
    s.semester_id,
    sub.subject_code,
    sub.subject_name;

CREATE OR REPLACE VIEW view_attendance_shortage AS
SELECT *,CASE WHEN attendance_percentage>=75 THEN 'Safe'
 WHEN attendance_percentage>=65 THEN 'Shortage Warning' ELSE 'Critical Detention' END AS shortage_status
FROM v_attendance_summary;
