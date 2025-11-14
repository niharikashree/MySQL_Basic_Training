CREATE DATABASE training_db;
USE training_db;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    department VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);

CREATE TABLE Enrollments (
    id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1, 'Niharika', 20, 'CSE'),
(2, 'Ananya', 22, 'ECE'),
(3, 'Rahul', 21, 'MECH');

INSERT INTO Courses VALUES
(101, 'DBMS', 4),
(102, 'OOPS', 3),
(103, 'Operating Systems', 4);

INSERT INTO Enrollments VALUES
(1, 1, 101, 'A'),
(2, 1, 102, 'B'),
(3, 2, 103, 'A'),
(4, 3, 101, 'C');

SELECT * FROM Students;
SELECT name, department FROM Students;
SELECT * FROM Students WHERE department = 'CSE';
SELECT * FROM Students ORDER BY age DESC;

SELECT * FROM Students WHERE age > 20;
SELECT * FROM Students WHERE department IN ('CSE', 'ECE');
SELECT * FROM Students WHERE age BETWEEN 20 AND 22;

UPDATE Students SET age = 23 WHERE student_id = 2;

DELETE FROM Students WHERE student_id = 3;

-- Inner Join
SELECT s.name, c.course_name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- Left Join
SELECT s.name, e.grade
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id;

-- Right Join
SELECT c.course_name, e.grade
FROM Courses c
RIGHT JOIN Enrollments e ON c.course_id = e.course_id;

SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department;

SELECT course_id, AVG(credits) AS avg_credits
FROM Courses
GROUP BY course_id;

SELECT grade, COUNT(*)
FROM Enrollments
GROUP BY grade;

SELECT name AS StudentName, department AS Dept
FROM Students;

SELECT * FROM Students LIMIT 2;

CREATE VIEW student_grades AS
SELECT s.name, c.course_name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

DROP VIEW student_grades;
DROP TABLE Enrollments;
