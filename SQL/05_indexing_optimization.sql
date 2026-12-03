USE student_performance;

-- 1. Check existing indexes
SHOW INDEX FROM student;

-- 2. Query performance before indexing
EXPLAIN ANALYZE
SELECT * FROM student
WHERE student_name = 'Priya';

-- 3. Create index
CREATE INDEX idx_student_name
ON student(student_name);

-- 4. Query performance after indexing
EXPLAIN ANALYZE
SELECT * FROM student
WHERE student_name = 'Priya';

-- 5. Verify created index
SHOW INDEX FROM student;