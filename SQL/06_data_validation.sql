USE student_performance;

-- 1. Check invalid marks
SELECT * FROM marks
WHERE marks_obtained > total_marks
OR marks_obtained < 0
OR marks_obtained IS NULL
OR total_marks IS NULL
OR total_marks <= 0;

-- 2. Check duplicate roll numbers
SELECT roll_number, COUNT(*) AS duplicates
FROM student
GROUP BY roll_number
HAVING COUNT(*) > 1;

-- 3. Check invalid attendance
SELECT * FROM attendance
WHERE status NOT IN ('Present', 'Absent')
OR status IS NULL;