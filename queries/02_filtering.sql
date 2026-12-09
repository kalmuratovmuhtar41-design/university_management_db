-- 1
SELECT * FROM grades WHERE score BETWEEN 70 AND 90;

-- 2
SELECT * FROM students WHERE group_id IN (1,2,3) AND status_id=1;

-- 3
SELECT * FROM grades WHERE (score<50 OR score>=90) AND exam_type='Final';

-- 4
SELECT * FROM payments WHERE NOT amount=50000;