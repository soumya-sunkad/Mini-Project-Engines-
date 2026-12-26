# Student Attendance Shortage Report System – Existing Database Compatible ZIP

This edition is adapted to the table structures supplied from the user's existing `attendance_db`. It is designed to preserve current rows and avoid schema changes.

## Important compatibility notes
- Existing `attendance.status` is `ENUM('P','A')`; this version offers Present and Absent only. OD is intentionally not offered.
- Existing attendance fields are `id, usn, subject_code, class_date, status, marked_at`; backend writes only the four non-generated fields `usn, subject_code, class_date, status` and reads `id, marked_at`.
- The app does not require `marked_by`, `updated_at`, or `created_at`.
- It reads faculty records using `faculty_id, faculty_name, department, email`.
- It does not create, drop, alter, truncate, or seed tables. Existing attendance data is not intentionally deleted or replaced.

## Run order
1. Ensure MySQL Server is running and `attendance_db` exists. No SQL script needs to be executed from this ZIP.
2. Open PowerShell in `Engine3-Backend` and create/activate a venv, install requirements, set DB environment variables, then run `uvicorn main:app --reload`. See `Engine3-Backend/README.md`.
3. Open `http://127.0.0.1:8000/` for the Engine 2 dashboard. Swagger is at `/docs`.
4. Run Engine 4 tests as shown in `Engine4-Testing/README.md`.

## Before use
This package was adapted to the column listings shared in chat. The exact indexes, foreign keys, and uniqueness constraints were not provided; the backend therefore checks for an existing attendance row by student, subject, and date before updating, and otherwise inserts. Test with a small number of records and confirm results in MySQL Workbench.
