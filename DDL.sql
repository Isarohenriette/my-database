CREATE DATABASE IF NOT EXISTS university_management;
USE university_management;


CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(100) NOT NULL
);


CREATE TABLE Majors (
    major_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    degree_type VARCHAR(20) NOT NULL,
    required_credits INT NOT NULL CHECK (required_credits > 0),
    department_id INT NOT NULL,
    CONSTRAINT fk_majors_department
        FOREIGN KEY (department_id) REFERENCES Departments(department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone_number VARCHAR(30) NOT NULL,
    date_of_birth DATE NOT NULL,
    enrollment_year YEAR NOT NULL,
    street VARCHAR(120) NOT NULL,
    city VARCHAR(80) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    major_id INT NOT NULL,
    CONSTRAINT fk_students_major
        FOREIGN KEY (major_id) REFERENCES Majors(major_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE Lecturers (
    lecturer_id INT AUTO_INCREMENT PRIMARY KEY,
    academic_title VARCHAR(30),
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    office_room VARCHAR(30),
    department_id INT NOT NULL,
    CONSTRAINT fk_lecturers_department
        FOREIGN KEY (department_id) REFERENCES Departments(department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    semester_level INT NOT NULL CHECK (semester_level > 0),
    department_id INT NOT NULL,
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id) REFERENCES Departments(department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE Course_Lecturers (
    course_id INT NOT NULL,
    lecturer_id INT NOT NULL,
    teaching_role VARCHAR(60) NOT NULL,
    academic_term VARCHAR(30) NOT NULL,
    PRIMARY KEY (course_id, lecturer_id, academic_term),
    CONSTRAINT fk_cl_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_cl_lecturer
        FOREIGN KEY (lecturer_id) REFERENCES Lecturers(lecturer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    academic_term VARCHAR(30) NOT NULL,
    status ENUM('Active', 'Completed', 'Dropped') NOT NULL DEFAULT 'Active',
    grade DECIMAL(3, 1) NULL,
    CONSTRAINT uq_student_course_term UNIQUE (student_id, course_id, academic_term),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);



RENAME TABLE Course_Lecturers TO Teaching;
SHOW TABLES;