

SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    m.name AS major_name,
    m.degree_type
FROM Students s
INNER JOIN Majors m
    ON s.major_id = m.major_id
ORDER BY s.student_id;



SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    m.name AS major_name,
    m.degree_type
FROM Students s
INNER JOIN Majors m
    ON s.major_id = m.major_id
ORDER BY s.student_id;

SELECT
    s.first_name,
    s.last_name,
    c.course_code,
    c.name AS course_name,
    e.academic_term,
    e.status,
    e.grade
FROM Students s
JOIN Enrollments e
    ON s.student_id = e.student_id
JOIN Courses c
    ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_code;

SELECT
    c.course_code,
    c.name AS course_name,
    t.teaching_role,
    t.academic_term,
    l.first_name AS lecturer_first_name,
    l.last_name AS lecturer_last_name
FROM Courses c
LEFT JOIN Teaching t
    ON c.course_id = t.course_id
LEFT JOIN Lecturers l
    ON t.lecturer_id = l.lecturer_id
ORDER BY c.course_code, t.teaching_role;

SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    m.name AS major_name,
    m.required_credits,
    d.name AS department_name,
    d.building,
    GROUP_CONCAT(CONCAT(c.course_code, ' (', e.status, ')') SEPARATOR ', ') AS enrolled_courses
FROM Students s
JOIN Majors m ON s.major_id = m.major_id
JOIN Departments d ON m.department_id = d.department_id
LEFT JOIN Enrollments e ON s.student_id = e.student_id
LEFT JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_id, student_name, m.name, m.required_credits, d.name, d.building;

USE university_management;

SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    e.status,
    d.name AS department_name
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
JOIN Majors m ON s.major_id = m.major_id
JOIN Departments d ON m.department_id = d.department_id
WHERE s.student_id IN (1, 2, 3)
ORDER BY s.student_id, c.course_code;

SELECT * FROM Enrollments LIMIT 5;
SELECT * FROM Departments;
SELECT * FROM Majors;


