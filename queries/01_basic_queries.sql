-- 1
SELECT * FROM students LIMIT 10;

-- 2
SELECT DISTINCT language FROM groups;

-- 3
SELECT * FROM courses ORDER BY credits DESC LIMIT 10;

-- 4
SELECT * FROM teachers WHERE rank_name LIKE 'Lect%';