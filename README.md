# University Management System ('university_management')

A normalized relational database built in **MySQL** to manage university academic operations including departments, majors, students, lecturers, courses, teaching assignments, student enrollments, and automated enrollment auditing.

---

## Database Architecture (3NF)

The database is structured to **Third Normal Form (3NF)** to eliminate data redundancy and maintain referential integrity across 7 core tables plus an audit log table:

| Table | Purpose | Key Attributes |
 
 **'Departments'**  Academic faculties and administrative units  'department_id' (PK), 'department_name', 'building', 'budget` 
 **'Majors'**  Degree programs offered by departments  'major_id' (PK),'major_name', 'degree_type', 'department_id` (FK) 
 **'Students'** Student records and program affiliations  'student_id' (PK), 'first_name', 'last_name', 'email', 'postal_code', 'enrollment_year', 'major_id' (FK) 
 **'Lecturers'**  Faculty members assigned to departments  'lecturer_id' (PK), 'first_name', 'last_name', 'email', 'department_id' (FK) 
 **'Courses'**  Academic courses and credit allocations  'course_id' (PK), 'course_code', 'course_title', 'credits', 'department_id' (FK) 
 **'Teaching'**  Junction table linking lecturers to courses  'teaching_id' (PK), 'lecturer_id' (FK), 'course_id' (FK), 'academic_term' 
 **'Enrollments'**  Junction table tracking student course registrations and grades  'enrollment_id' (PK), 'student_id' (FK), 'course_id' (FK), 'enrollment_date', 'academic_term', 'status', 'grade' 
 **'Enrollment_Log'**  Audit log populated automatically via trigger on new enrollments  'log_id' (PK), 'enrollment_id', 'student_id', 'course_id', 'status', 'logged_at' 

---

## Features & SQL Objects

* Filtered & Analytical Queries: Student cohort filtering ('enrollment_year', 'postal_code'), chronological enrollment tracking, active vs. graded course lookups, 'DISTINCT' value extraction, 'SUM' credit aggregations, and multi-table 'INNER JOIN' views.
* Stored Procedure ('GetStudentEnrollments'): Accepts a 'student_id' parameter and returns a formatted transcript of that student's enrolled courses, academic terms, statuses, and grades.
* Audit Trigger ('Enrollment_Log'):An 'AFTER INSERT' trigger on 'Enrollments' that automatically records every newly created enrollment into 'Enrollment_Log' with a timestamp.

---

## How to Run

1. **Create and select the database** in MySQL / DBeaver:
   sql
   CREATE DATABASE IF NOT EXISTS university_management;
   USE university_management;