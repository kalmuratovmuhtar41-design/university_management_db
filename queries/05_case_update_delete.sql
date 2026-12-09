-- 1
SELECT id, CASE WHEN score>=50 THEN 'Pass' ELSE 'Fail' END AS status FROM grades;

-- 2
SELECT id, CASE WHEN present=1 THEN 'Present' ELSE 'Absent' END AS status FROM attendance;

-- 3
SELECT id, CASE WHEN amount>=100000 THEN 'Standard' ELSE 'Partial' END AS segment FROM payments;

-- 4
SELECT id, CASE WHEN credits>=4 THEN 'High' ELSE 'Normal' END AS load FROM courses;

BEGIN;
UPDATE students SET group_id=2 WHERE id=1;
UPDATE grades SET score=85 WHERE id=1;
DELETE FROM attendance WHERE id=1;
ALTER TABLE students ADD COLUMN note TEXT;
ALTER TABLE teachers ADD COLUMN phone TEXT;
CREATE TABLE demo_drop(id INT PRIMARY KEY);
DROP TABLE demo_drop;
ROLLBACK;