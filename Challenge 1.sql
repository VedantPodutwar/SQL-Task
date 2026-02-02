-- Challenge 1: Student & Course Enrollment

-- Create students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Create courses table
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

-- Create enrollments table
CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Insert students
INSERT INTO students VALUES
(1, 'Amit', 'Nagpur'),
(2, 'Riya', 'Pune'),
(3, 'Kunal', 'Mumbai'),
(4, 'Sneha', 'Delhi'),
(5, 'Rahul', 'Bangalore');

-- Insert courses
INSERT INTO courses VALUES
(101, 'Java'),
(102, 'Python'),
(103, 'Database');

-- Insert enrollments
INSERT INTO enrollments VALUES
(1, 1, 101, '2025-01-10'),
(2, 2, 102, '2025-01-12'),
(3, 3, 101, '2025-01-15'),
(4, 3, 103, '2025-01-20');

-- Student name + Course name
SELECT s.name AS student_name, c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Students not enrolled in any course
SELECT s.name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;
