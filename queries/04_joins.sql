-- 1
SELECT s.full_name,g.name FROM students s INNER JOIN groups g ON s.group_id=g.id;

-- 2
SELECT s.full_name,p.name FROM students s JOIN groups g ON s.group_id=g.id JOIN programs p ON g.program_id=p.id;

-- 3
SELECT s.full_name,c.name FROM students s JOIN enrollments e ON e.student_id=s.id JOIN courses c ON c.id=e.course_id;

-- 4
SELECT s.full_name,e.id FROM students s LEFT JOIN enrollments e ON e.student_id=s.id;

-- 5
SELECT t.full_name,c.name FROM teachers t RIGHT JOIN courses c ON c.teacher_id=t.id;

-- 6
SELECT f.name,d.name FROM faculties f FULL OUTER JOIN departments d ON d.faculty_id=f.id;

-- 7
SELECT e.id,g.score FROM enrollments e LEFT JOIN grades g ON g.enrollment_id=e.id;

-- 8
SELECT p.id,f.amount FROM payments p JOIN tuition_fees f ON f.id=p.fee_id;