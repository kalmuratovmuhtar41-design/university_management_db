-- 1
SELECT COUNT(*) AS n FROM students;

-- 2
SELECT SUM(amount) AS total FROM payments;

-- 3
SELECT AVG(score) AS average FROM grades;

-- 4
SELECT MIN(score) AS minimum FROM grades;

-- 5
SELECT MAX(score) AS maximum FROM grades;

-- 6
SELECT group_id, COUNT(*) AS n FROM students WHERE id>0 GROUP BY group_id HAVING COUNT(*)>1;

-- 7
SELECT course_id, COUNT(*) AS n FROM enrollments WHERE id>0 GROUP BY course_id HAVING COUNT(*)>1;

-- 8
SELECT fee_id, COUNT(*) AS n FROM payments WHERE id>0 GROUP BY fee_id HAVING COUNT(*)>1;

-- 9
SELECT department_id, COUNT(*) AS n FROM teachers WHERE id>0 GROUP BY department_id HAVING COUNT(*)>1;

-- 10
SELECT present, COUNT(*) AS n FROM attendance WHERE id>0 GROUP BY present HAVING COUNT(*)>1;