USE student_performance;

CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE semester (
    semester_id INT PRIMARY KEY,
    semester_name VARCHAR(50) NOT NULL
);

CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    roll_number VARCHAR(30) UNIQUE,
    email VARCHAR(100),
    department_id INT,
    semester_id INT,
    FOREIGN KEY (department_id)
        REFERENCES department(department_id),
    FOREIGN KEY (semester_id)
        REFERENCES semester(semester_id)
);

CREATE TABLE course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department_id INT,
    faculty_id INT,
    semester_id INT,
    FOREIGN KEY (department_id)
        REFERENCES department(department_id),
    FOREIGN KEY (faculty_id)
        REFERENCES faculty(faculty_id),
    FOREIGN KEY (semester_id)
        REFERENCES semester(semester_id)
);

CREATE TABLE enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id)
        REFERENCES student(student_id),
    FOREIGN KEY (course_id)
        REFERENCES course(course_id)
);

CREATE TABLE marks (
    marks_id INT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    exam_type VARCHAR(50),
    marks_obtained DECIMAL(5,2),
    total_marks DECIMAL(5,2),
    FOREIGN KEY (enrollment_id)
        REFERENCES enrollment(enrollment_id),
    CHECK (total_marks > 0),
    CHECK (marks_obtained >= 0 
        AND marks_obtained <= total_marks)
);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent') NOT NULL,
    UNIQUE (enrollment_id, attendance_date),
    FOREIGN KEY (enrollment_id)
        REFERENCES enrollment(enrollment_id)
);

SHOW TABLES;