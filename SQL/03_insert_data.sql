USE student_performance;

-- 1. Department
INSERT INTO department VALUES
(1, 'Computer Applications'),
(2, 'Computer Science'),
(3, 'Information Technology');

-- 2. Semester
INSERT INTO semester VALUES
(1, 'Semester 1'),
(2, 'Semester 2'),
(3, 'Semester 3'),
(4, 'Semester 4');

-- 3. Faculty
INSERT INTO faculty VALUES
(101, 'Amit Sharma', 1),
(102, 'Neha Verma', 1),
(103, 'Rahul Singh', 2),
(104, 'Priya Gupta', 3);

-- 4. Student
INSERT INTO student VALUES
(1, 'Abhishek', 'MCA001', 'student1@example.com', 1, 1),
(2, 'Rahul', 'MCA002', 'student2@example.com', 1, 1),
(3, 'Priya', 'MCA003', 'student3@example.com', 1, 1),
(4, 'Neha', 'MCA004', 'student4@example.com', 1, 1),
(5, 'Rohit', 'MCA005', 'student5@example.com', 1, 1);

-- 5. Course
INSERT INTO course VALUES
(201, 'Advanced DBMS', 1, 101, 1),
(202, 'Python Programming', 1, 102, 1),
(203, 'Data Structures', 1, 101, 1);

-- 6. Enrollment
INSERT INTO enrollment VALUES
(1, 1, 201, '2026-08-01'),
(2, 1, 202, '2026-08-01'),
(3, 2, 201, '2026-08-01'),
(4, 2, 203, '2026-08-01'),
(5, 3, 201, '2026-08-01'),
(6, 3, 202, '2026-08-01'),
(7, 4, 202, '2026-08-01'),
(8, 4, 203, '2026-08-01'),
(9, 5, 201, '2026-08-01'),
(10, 5, 203, '2026-08-01');

-- 7. Marks
INSERT INTO marks VALUES
(1, 1, 'Mid Term', 85, 100),
(2, 2, 'Mid Term', 90, 100),
(3, 3, 'Mid Term', 72, 100),
(4, 4, 'Mid Term', 68, 100),
(5, 5, 'Mid Term', 95, 100),
(6, 6, 'Mid Term', 88, 100),
(7, 7, 'Mid Term', 78, 100),
(8, 8, 'Mid Term', 82, 100),
(9, 9, 'Mid Term', 35, 100),
(10, 10, 'Mid Term', 42, 100);

-- 8. Attendance
INSERT INTO attendance VALUES
(1, 1, '2026-09-01', 'Present'),
(2, 2, '2026-09-01', 'Present'),
(3, 3, '2026-09-01', 'Absent'),
(4, 4, '2026-09-01', 'Present'),
(5, 5, '2026-09-01', 'Present'),
(6, 6, '2026-09-01', 'Present'),
(7, 7, '2026-09-01', 'Absent'),
(8, 8, '2026-09-01', 'Present'),
(9, 9, '2026-09-01', 'Absent'),
(10, 10, '2026-09-01', 'Absent');

-- Verify inserted data
SELECT * FROM student;
SELECT * FROM marks;
SELECT * FROM attendance;