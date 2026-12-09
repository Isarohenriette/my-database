

CREATE PROCEDURE GetStudentEnrollments(IN p_student_id INT)
BEGIN
    SELECT 
        s.student_id,
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        e.enrollment_id,
        c.course_code,
        e.academic_term,
        e.enrollment_date,
        e.status,
        e.grade
    FROM Enrollments e
    JOIN Students s ON e.student_id = s.student_id
    JOIN Courses c ON e.course_id = c.course_id
    WHERE e.student_id = p_student_id
    ORDER BY e.enrollment_date, e.enrollment_id;
END 

CALL GetStudentEnrollments(1);
SHOW PROCEDURE STATUS WHERE Name= 'GetStudentEnrollments';
CREATE TABLE IF NOT EXISTS Enrollment_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    status VARCHAR(50),
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER Enrollment_Log
AFTER INSERT ON Enrollments
FOR EACH ROW
BEGIN
    INSERT INTO Enrollment_Log (enrollment_id, student_id, course_id, status)
    VALUES (NEW.enrollment_id, NEW.student_id, NEW.course_id, NEW.status);
END;

INSERT INTO Enrollments (student_id, course_id, enrollment_date, academic_term, status, grade)
VALUES (1, 3, '2026-09-20', 'Fall 2026', 'Active', NULL);

SELECT * FROM Enrollment_Log;