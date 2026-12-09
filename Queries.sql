USE university_management;

SELECT * FROM Majors;
SELECT student_id, first_name, last_name, major_id FROM Students;


SELECT * FROM teaching;

SELECT student_id, first_name, last_name, enrollment_year
FROM Students
WHERE enrollment_year >= 2025;

SELECT student_id, first_name, last_name, postal_code, major_id
FROM Students
WHERE major_id IN (1, 2)
  AND postal_code LIKE '101%';

SELECT enrollment_id, student_id, course_id, enrollment_date
FROM Enrollments
WHERE enrollment_date BETWEEN '2026-09-16' AND '2026-09-19';

SELECT enrollment_id, student_id, status, grade
FROM Enrollments
WHERE grade IS NULL;

SELECT enrollment_id, student_id, course_id, status, grade, enrollment_date
FROM Enrollments
WHERE (status = 'Completed' AND grade <= 1.7)
   OR (status = 'Active' AND enrollment_date = '2026-09-15');

UPDATE Lecturers
SET office_room = 'TH-310'
WHERE lecturer_id = 1;

SELECT enrollment_id, student_id, course_id, grade
FROM Enrollments
WHERE grade IS NOT NULL
ORDER BY grade ASC, enrollment_id ASC
LIMIT 3;

SELECT DISTINCT postal_code
FROM Students
ORDER BY postal_code;

SELECT SUM(credits) AS total_credits_offered
FROM Courses;

SELECT
    student_id,
    first_name,
    date_of_birth,
    YEAR(date_of_birth) AS birth_year,
    MONTH(date_of_birth) AS birth_month,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS approx_age_years
FROM Students
ORDER BY student_id;
