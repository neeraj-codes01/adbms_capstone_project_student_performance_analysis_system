USE student_performance;

-- 1. Display all students
SELECT * FROM student;

-- 2. Display student-wise marks
SELECT s.student_name,
       m.exam_type,
       m.marks_obtained,
       m.total_marks
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN marks m
ON e.enrollment_id = m.enrollment_id;

-- 3. Calculate student percentage
SELECT s.student_name,
       SUM(m.marks_obtained) AS obtained_marks,
       SUM(m.total_marks) AS total_marks,
       ROUND(SUM(m.marks_obtained) * 100 /
       SUM(m.total_marks), 2) AS percentage
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN marks m
ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id, s.student_name
ORDER BY percentage DESC;

-- 4. Calculate student attendance
SELECT s.student_name,
       COUNT(a.attendance_id) AS total_classes,
       SUM(CASE WHEN a.status = 'Present'
           THEN 1 ELSE 0 END) AS present_classes,
       ROUND(100.0 * SUM(CASE
           WHEN a.status = 'Present'
           THEN 1 ELSE 0 END) /
           COUNT(a.attendance_id), 2)
           AS attendance_percentage
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN attendance a
ON e.enrollment_id = a.enrollment_id
GROUP BY s.student_id, s.student_name;

-- 5. Find the topper
SELECT s.student_name,
       ROUND(SUM(m.marks_obtained) * 100 /
       SUM(m.total_marks), 2) AS percentage
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN marks m
ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id, s.student_name
ORDER BY percentage DESC
LIMIT 1;

-- 6. Calculate pass or fail result
SELECT s.student_name,
       ROUND(SUM(m.marks_obtained) * 100 /
       SUM(m.total_marks), 2) AS percentage,
       CASE
           WHEN SUM(m.marks_obtained) * 100 /
                SUM(m.total_marks) >= 40
           THEN 'Pass'
           ELSE 'Fail'
       END AS result
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN marks m
ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id, s.student_name;

-- 7. Department-wise performance
SELECT s.department_id,
       COUNT(DISTINCT s.student_id)
       AS total_students,
       ROUND(SUM(m.marks_obtained) * 100 /
       SUM(m.total_marks), 2)
       AS department_percentage
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN marks m
ON e.enrollment_id = m.enrollment_id
GROUP BY s.department_id;