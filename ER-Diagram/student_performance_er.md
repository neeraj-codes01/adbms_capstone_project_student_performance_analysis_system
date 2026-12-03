# Student Performance Analysis System

## Detailed Entity Relationship Diagram

```mermaid
erDiagram

    department {
        int department_id PK
        varchar(100) department_name
    }

    semester {
        int semester_id PK
        varchar(50) semester_name
    }

    faculty {
        int faculty_id PK
        varchar(100) faculty_name
        int department_id FK
    }

    student {
        int student_id PK
        varchar(100) student_name
        varchar(30) roll_number UK
        varchar(100) email
        int department_id FK
        int semester_id FK
    }

    course {
        int course_id PK
        varchar(100) course_name
        int department_id FK
        int faculty_id FK
        int semester_id FK
    }

    enrollment {
        int enrollment_id PK
        int student_id FK
        int course_id FK
        date enrollment_date
    }

    marks {
        int marks_id PK
        int enrollment_id FK
        varchar(50) exam_type
        decimal(5,2) marks_obtained
        decimal(5,2) total_marks
    }

    attendance {
        int attendance_id PK
        int enrollment_id FK
        date attendance_date
        enum status "Present or Absent"
    }

    department |o--o{ student : contains
    department |o--o{ faculty : employs
    department |o--o{ course : offers
    semester |o--o{ student : includes
    semester |o--o{ course : contains
    faculty |o--o{ course : teaches
    student ||--o{ enrollment : registers
    course ||--o{ enrollment : includes
    enrollment ||--o{ marks : records
    enrollment ||--o{ attendance : tracks
```
