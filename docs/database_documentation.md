# Деректер сөздігі
## faculties
`id INT PRIMARY KEY, name TEXT NOT NULL UNIQUE, dean TEXT NOT NULL, office TEXT, email TEXT UNIQUE`
Жазба саны: 10

## departments
`id INT PRIMARY KEY, faculty_id INT NOT NULL REFERENCES faculties(id), name TEXT NOT NULL UNIQUE, head TEXT, office TEXT`
Жазба саны: 10

## programs
`id INT PRIMARY KEY, department_id INT NOT NULL REFERENCES departments(id), name TEXT NOT NULL UNIQUE, degree TEXT, years INT CHECK(years>0)`
Жазба саны: 10

## groups
`id INT PRIMARY KEY, program_id INT NOT NULL REFERENCES programs(id), name TEXT NOT NULL UNIQUE, year_no INT CHECK(year_no BETWEEN 1 AND 4), language TEXT`
Жазба саны: 20

## academic_statuses
`id INT PRIMARY KEY, name TEXT NOT NULL UNIQUE, description TEXT, active INT DEFAULT 1 CHECK(active IN (0,1)), code TEXT UNIQUE`
Жазба саны: 10

## students
`id INT PRIMARY KEY, group_id INT NOT NULL REFERENCES groups(id), status_id INT NOT NULL REFERENCES academic_statuses(id), full_name TEXT NOT NULL, email TEXT NOT NULL UNIQUE, admission_date DATE NOT NULL`
Жазба саны: 150

## teachers
`id INT PRIMARY KEY, department_id INT NOT NULL REFERENCES departments(id), full_name TEXT NOT NULL, email TEXT UNIQUE, rank_name TEXT`
Жазба саны: 30

## courses
`id INT PRIMARY KEY, department_id INT NOT NULL REFERENCES departments(id), teacher_id INT NOT NULL REFERENCES teachers(id), name TEXT NOT NULL UNIQUE, credits INT NOT NULL CHECK(credits>0)`
Жазба саны: 30

## semesters
`id INT PRIMARY KEY, name TEXT NOT NULL UNIQUE, start_date DATE NOT NULL, end_date DATE NOT NULL, year_no INT, CHECK(end_date>start_date)`
Жазба саны: 11

## enrollments
`id INT PRIMARY KEY, student_id INT NOT NULL REFERENCES students(id), course_id INT NOT NULL REFERENCES courses(id), semester_id INT NOT NULL REFERENCES semesters(id), enrolled_on DATE NOT NULL, UNIQUE(student_id,course_id,semester_id)`
Жазба саны: 600

## grades
`id INT PRIMARY KEY, enrollment_id INT NOT NULL UNIQUE REFERENCES enrollments(id), score INT NOT NULL CHECK(score BETWEEN 0 AND 100), graded_on DATE, exam_type TEXT`
Жазба саны: 600

## classrooms
`id INT PRIMARY KEY, name TEXT NOT NULL UNIQUE, building TEXT, capacity INT CHECK(capacity>0), room_type TEXT`
Жазба саны: 20

## schedules
`id INT PRIMARY KEY, course_id INT NOT NULL REFERENCES courses(id), semester_id INT NOT NULL REFERENCES semesters(id), classroom_id INT NOT NULL REFERENCES classrooms(id), lesson_date DATE NOT NULL, hours INT CHECK(hours>0)`
Жазба саны: 30

## attendance
`id INT PRIMARY KEY, enrollment_id INT NOT NULL REFERENCES enrollments(id), schedule_id INT NOT NULL REFERENCES schedules(id), present INT NOT NULL CHECK(present IN (0,1)), recorded_on DATE, UNIQUE(enrollment_id,schedule_id)`
Жазба саны: 600

## tuition_fees
`id INT PRIMARY KEY, student_id INT NOT NULL REFERENCES students(id), semester_id INT NOT NULL REFERENCES semesters(id), amount NUMERIC(12,2) NOT NULL CHECK(amount>0), due_date DATE, UNIQUE(student_id,semester_id)`
Жазба саны: 150

## payments
`id INT PRIMARY KEY, fee_id INT NOT NULL REFERENCES tuition_fees(id), amount NUMERIC(12,2) NOT NULL CHECK(amount>0), paid_on DATE, method TEXT`
Жазба саны: 300

3NF: анықтамалықтар бөлек, enrollments студент пен пән арасындағы M:N байланысты шешеді. GPA және қарыз сұраныспен есептеледі.