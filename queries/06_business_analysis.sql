-- 1
SELECT f.name, ROUND(SUM((CASE WHEN g.score>=95 THEN 4.0 WHEN g.score>=90 THEN 3.67 WHEN g.score>=85 THEN 3.33 WHEN g.score>=80 THEN 3.0 WHEN g.score>=75 THEN 2.67 WHEN g.score>=70 THEN 2.33 WHEN g.score>=65 THEN 2.0 WHEN g.score>=60 THEN 1.67 WHEN g.score>=55 THEN 1.33 WHEN g.score>=50 THEN 1.0 ELSE 0 END)*c.credits)/SUM(c.credits),2) AS gpa FROM faculties f JOIN departments d ON d.faculty_id=f.id JOIN programs p ON p.department_id=d.id JOIN groups gr ON gr.program_id=p.id JOIN students s ON s.group_id=gr.id JOIN enrollments e ON e.student_id=s.id JOIN grades g ON g.enrollment_id=e.id JOIN courses c ON c.id=e.course_id GROUP BY f.name ORDER BY gpa DESC;

-- 2
SELECT s.full_name, COUNT(*) AS failed FROM students s JOIN enrollments e ON e.student_id=s.id JOIN grades g ON g.enrollment_id=e.id WHERE g.score<50 GROUP BY s.full_name ORDER BY failed DESC;

-- 3
SELECT t.full_name,SUM(sc.hours) AS hours FROM teachers t JOIN courses c ON c.teacher_id=t.id JOIN schedules sc ON sc.course_id=c.id GROUP BY t.full_name ORDER BY hours DESC;

-- 4
SELECT s.full_name,f.amount-COALESCE(SUM(p.amount),0) AS debt FROM students s JOIN tuition_fees f ON f.student_id=s.id LEFT JOIN payments p ON p.fee_id=f.id GROUP BY s.full_name,f.id,f.amount HAVING f.amount>COALESCE(SUM(p.amount),0) ORDER BY debt DESC;

-- 5
SELECT s.full_name, ROUND(SUM((CASE WHEN g.score>=95 THEN 4.0 WHEN g.score>=90 THEN 3.67 WHEN g.score>=85 THEN 3.33 WHEN g.score>=80 THEN 3.0 WHEN g.score>=75 THEN 2.67 WHEN g.score>=70 THEN 2.33 WHEN g.score>=65 THEN 2.0 WHEN g.score>=60 THEN 1.67 WHEN g.score>=55 THEN 1.33 WHEN g.score>=50 THEN 1.0 ELSE 0 END)*c.credits)/SUM(c.credits),2) AS gpa FROM students s JOIN enrollments e ON e.student_id=s.id JOIN grades g ON g.enrollment_id=e.id JOIN courses c ON c.id=e.course_id GROUP BY s.full_name ORDER BY gpa DESC;

-- 6
SELECT ROUND(100.0*AVG(present),2) AS attendance_pct FROM attendance;

-- 7
SELECT SUM(amount) AS billed FROM tuition_fees;

-- 8
SELECT SUM(amount) AS paid FROM payments;

-- 9
SELECT COUNT(*) AS failed_exams FROM grades WHERE score<50;

-- 10
SELECT COUNT(DISTINCT student_id) AS enrolled_students FROM enrollments;