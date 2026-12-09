USE university_management;


INSERT INTO Departments (name, building) VALUES
    ('Science', 'Turing Hall'),
    ('Business', 'Weber Center');


INSERT INTO Majors (name, degree_type, required_credits, department_id) VALUES
    ('Computer Science', 'B.Sc.', 180, 1),
    ('Data Science', 'B.Sc.', 180, 1),
    ('Business Analytics', 'B.Sc.', 180, 2);


INSERT INTO Students (
    first_name, last_name, email, phone_number,
    date_of_birth, enrollment_year,
    street, city, postal_code, major_id
) VALUES
    ('Clara', 'Weber', 'clara.weber@example.edu', '+49 30 5550141', '2005-03-14', 2024, 'Torstrasse 48', 'Berlin', '10119', 1),
    ('Liam', 'O''Connor', 'liam.oconnor@example.edu', '+49 30 5550142', '2004-11-22', 2024, 'Oranienburger Str. 92', 'Berlin', '10178', 1),
    ('Amira', 'Hassan', 'amira.hassan@example.edu', '+49 30 5550143', '2005-07-09', 2025, 'Bergmannstrasse 17', 'Berlin', '10961', 2),
    ('Lukas', 'Lindner', 'lukas.lindner@example.edu', '+49 30 5550144', '2004-01-30', 2024, 'Kastanienallee 63', 'Berlin', '10119', 1),
    ('Sofia', 'Rossi', 'sofia.rossi@example.edu', '+49 30 5550145', '2005-09-18', 2025, 'Warschauer Str. 29', 'Berlin', '10243', 2),
    ('Noah', 'Patel', 'noah.patel@example.edu', '+49 30 5550146', '2004-06-04', 2024, 'Friedrichstrasse 114', 'Berlin', '10117', 3),
    ('Hannah', 'Novak', 'hannah.novak@example.edu', '+49 30 5550147', '2005-12-11', 2025, 'Simon-Dach-Str. 12', 'Berlin', '10245', 3),
    ('Mateo', 'Silva', 'mateo.silva@example.edu', '+49 30 5550148', '2004-08-25', 2024, 'Skalitzer Str. 84', 'Berlin', '10997', 1),
    ('Chloe', 'Laurent', 'chloe.laurent@example.edu', '+49 30 5550149', '2005-04-02', 2025, 'Rosenthaler Str. 36', 'Berlin', '10178', 2),
    ('David', 'Kim', 'david.kim@example.edu', '+49 30 5550150', '2004-10-19', 2024, 'Frankfurter Allee 105', 'Berlin', '10247', 3);


INSERT INTO Lecturers (academic_title, first_name, last_name, email, office_room, department_id) VALUES
    ('Prof. Dr.', 'Martin', 'Becker', 'm.becker@example.edu', 'TH-304', 1),
    ('Dr.', 'Elena', 'Vance', 'e.vance@example.edu', 'TH-212', 1),
    ('Prof.', 'Thomas', 'Weber', 't.weber@example.edu', 'WC-108', 2);


INSERT INTO Courses (course_code, name, credits, semester_level, department_id) VALUES
    ('SCI-101', 'Relational Databases', 5, 1, 1),
    ('SCI-204', 'Algorithms and Data Structures', 5, 2, 1),
    ('BUS-102', 'Quantitative Methods', 5, 1, 2);


INSERT INTO Course_Lecturers (course_id, lecturer_id, teaching_role, academic_term) VALUES
    (1, 1, 'Lead Lecturer', 'Fall 2026'),
    (1, 2, 'Lab Instructor', 'Fall 2026'),
    (2, 2, 'Lead Lecturer', 'Fall 2026'),
    (3, 3, 'Lead Lecturer', 'Fall 2026');


INSERT INTO Enrollments (student_id, course_id, enrollment_date, academic_term, status, grade) VALUES
    (1, 1, '2026-09-15', 'Fall 2026', 'Active', NULL),
    (1, 2, '2026-09-15', 'Fall 2026', 'Active', NULL),
    (2, 1, '2026-09-16', 'Fall 2026', 'Completed', 1.7),
    (3, 2, '2026-09-16', 'Fall 2026', 'Active', NULL),
    (4, 1, '2026-09-17', 'Fall 2026', 'Completed', 2.0),
    (5, 2, '2026-09-17', 'Fall 2026', 'Active', NULL),
    (6, 3, '2026-09-18', 'Fall 2026', 'Active', NULL),
    (7, 3, '2026-09-18', 'Fall 2026', 'Completed', 1.3),
    (8, 1, '2026-09-19', 'Fall 2026', 'Active', NULL),
    (9, 2, '2026-09-19', 'Fall 2026', 'Active', NULL),
    (10, 3, '2026-09-20', 'Fall 2026', 'Active', NULL);