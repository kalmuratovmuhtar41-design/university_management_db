-- CREATE DATABASE university_case2; -- бөлек іске қосыңыз
CREATE TABLE faculties (id INT PRIMARY KEY, name TEXT NOT NULL UNIQUE, dean TEXT NOT NULL, office TEXT, email TEXT UNIQUE);
CREATE TABLE departments (id INT PRIMARY KEY, faculty_id INT NOT NULL REFERENCES faculties(id), name TEXT NOT NULL UNIQUE, head TEXT, office TEXT);
CREATE TABLE programs (id INT PRIMARY KEY, department_id INT NOT NULL REFERENCES departments(id), name TEXT NOT NULL UNIQUE, degree TEXT, years INT CHECK(years>0));
CREATE TABLE groups (id INT PRIMARY KEY, program_id INT NOT NULL REFERENCES programs(id), name TEXT NOT NULL UNIQUE, year_no INT CHECK(year_no BETWEEN 1 AND 4), language TEXT);
CREATE TABLE academic_statuses (id INT PRIMARY KEY, name TEXT NOT NULL UNIQUE, description TEXT, active INT DEFAULT 1 CHECK(active IN (0,1)), code TEXT UNIQUE);
CREATE TABLE students (id INT PRIMARY KEY, group_id INT NOT NULL REFERENCES groups(id), status_id INT NOT NULL REFERENCES academic_statuses(id), full_name TEXT NOT NULL, email TEXT NOT NULL UNIQUE, admission_date DATE NOT NULL);
CREATE TABLE teachers (id INT PRIMARY KEY, department_id INT NOT NULL REFERENCES departments(id), full_name TEXT NOT NULL, email TEXT UNIQUE, rank_name TEXT);
CREATE TABLE courses (id INT PRIMARY KEY, department_id INT NOT NULL REFERENCES departments(id), teacher_id INT NOT NULL REFERENCES teachers(id), name TEXT NOT NULL UNIQUE, credits INT NOT NULL CHECK(credits>0));
CREATE TABLE semesters (id INT PRIMARY KEY, name TEXT NOT NULL UNIQUE, start_date DATE NOT NULL, end_date DATE NOT NULL, year_no INT, CHECK(end_date>start_date));
CREATE TABLE enrollments (id INT PRIMARY KEY, student_id INT NOT NULL REFERENCES students(id), course_id INT NOT NULL REFERENCES courses(id), semester_id INT NOT NULL REFERENCES semesters(id), enrolled_on DATE NOT NULL, UNIQUE(student_id,course_id,semester_id));
CREATE TABLE grades (id INT PRIMARY KEY, enrollment_id INT NOT NULL UNIQUE REFERENCES enrollments(id), score INT NOT NULL CHECK(score BETWEEN 0 AND 100), graded_on DATE, exam_type TEXT);
CREATE TABLE classrooms (id INT PRIMARY KEY, name TEXT NOT NULL UNIQUE, building TEXT, capacity INT CHECK(capacity>0), room_type TEXT);
CREATE TABLE schedules (id INT PRIMARY KEY, course_id INT NOT NULL REFERENCES courses(id), semester_id INT NOT NULL REFERENCES semesters(id), classroom_id INT NOT NULL REFERENCES classrooms(id), lesson_date DATE NOT NULL, hours INT CHECK(hours>0));
CREATE TABLE attendance (id INT PRIMARY KEY, enrollment_id INT NOT NULL REFERENCES enrollments(id), schedule_id INT NOT NULL REFERENCES schedules(id), present INT NOT NULL CHECK(present IN (0,1)), recorded_on DATE, UNIQUE(enrollment_id,schedule_id));
CREATE TABLE tuition_fees (id INT PRIMARY KEY, student_id INT NOT NULL REFERENCES students(id), semester_id INT NOT NULL REFERENCES semesters(id), amount NUMERIC(12,2) NOT NULL CHECK(amount>0), due_date DATE, UNIQUE(student_id,semester_id));
CREATE TABLE payments (id INT PRIMARY KEY, fee_id INT NOT NULL REFERENCES tuition_fees(id), amount NUMERIC(12,2) NOT NULL CHECK(amount>0), paid_on DATE, method TEXT);