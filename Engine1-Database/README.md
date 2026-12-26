# Engine 1 – Existing MySQL database

This compatibility package is designed to use the existing `attendance_db` database and the column layouts supplied by the user. **Do not run a CREATE/DROP/ALTER schema script from this folder.** No schema migration is required by this package.

Expected tables and columns used by the app:
- `students(usn, name, email, division, semester)`
- `subjects(code, name, semester)`
- `faculty(faculty_id, faculty_name, department, email)`
- `attendance(id, usn, subject_code, class_date, status, marked_at)`

The app reads the existing faculty table but does not write faculty data. Attendance writes use only `usn`, `subject_code`, `class_date`, and `status`. Status values are restricted to `P` and `A`, matching the current ENUM. It does not require `marked_by`, `updated_at`, `created_at`, or `OD`.

Before running the app, verify the four tables exist in `attendance_db`. Back up your database before any future schema changes.
