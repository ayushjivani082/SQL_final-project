CREATE DATABASE University_Course_Management;
USE University_Course_Management;

-- 1. Create tables
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Information Technology'),
(4, 'Commerce'),
(5, 'Physics'),
(6, 'Chemistry'),
(7, 'Management'),
(8, 'Statistics');

INSERT INTO Students VALUES
(1, 'Aarav', 'Shah', 'aarav.shah@gmail.com', '2004-05-12', '2021-07-10'),
(2, 'Diya', 'Patel', 'diya.patel@gmail.com', '2005-02-18', '2023-06-15'),
(3, 'Rohan', 'Mehta', 'rohan.mehta@gmail.com', '2003-11-25', '2020-08-01'),
(4, 'Ananya', 'Desai', 'ananya.desai@gmail.com', '2004-09-09', '2022-07-20'),
(5, 'Vivaan', 'Joshi', 'vivaan.joshi@gmail.com', '2005-01-30', '2024-06-12'),
(6, 'Isha', 'Trivedi', 'isha.trivedi@gmail.com', '2003-04-14', '2019-07-05'),
(7, 'Kabir', 'Parmar', 'kabir.parmar@gmail.com', '2004-12-03', '2025-06-18'),
(8, 'Meera', 'Rao', 'meera.rao@gmail.com', '2005-08-22', '2026-07-01');

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Python Programming', 1, 4),
(104, 'Statistics', 2, 3),
(105, 'Database Management', 3, 4),
(106, 'Calculus', 2, 3),
(107, 'Web Development', 3, 3),
(108, 'Business Mathematics', 4, 2);

INSERT INTO Instructors VALUES
(1, 'Neha', 'Sharma', 'neha.sharma@university.in', 1, 65000.00),
(2, 'Amit', 'Verma', 'amit.verma@university.in', 2, 72000.00),
(3, 'Pooja', 'Nair', 'pooja.nair@university.in', 1, 68000.00),
(4, 'Rahul', 'Iyer', 'rahul.iyer@university.in', 3, 61000.00),
(5, 'Kavya', 'Singh', 'kavya.singh@university.in', 2, 75000.00),
(6, 'Sahil', 'Kapoor', 'sahil.kapoor@university.in', 4, 59000.00),
(7, 'Nisha', 'Kulkarni', 'nisha.kulkarni@university.in', 5, 63000.00),
(8, 'Karan', 'Mishra', 'karan.mishra@university.in', 1, 70000.00);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2021-07-12'),
(2, 1, 102, '2021-07-13'),
(3, 2, 101, '2023-06-16'),
(4, 2, 102, '2023-06-17'),
(5, 3, 101, '2020-08-03'),
(6, 4, 101, '2022-07-22'),
(7, 5, 101, '2024-06-14'),
(8, 6, 101, '2019-07-07');

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;

-- QUERY 1: Perform CRUD operations on all tables.
INSERT INTO Departments VALUES (99, 'Temporary Department');
INSERT INTO Students VALUES (99, 'Test', 'Student', 'test.student@gmail.com', '2005-01-01', '2026-01-01');
INSERT INTO Courses VALUES (199, 'Temporary Course', 99, 2);
INSERT INTO Instructors VALUES (99, 'Test', 'Teacher', 'test.teacher@university.in', 99, 30000.00);
INSERT INTO Enrollments VALUES (99, 99, 199, '2026-01-02');

SELECT * FROM Departments WHERE DepartmentID = 99;
SELECT * FROM Students WHERE StudentID = 99;
SELECT * FROM Courses WHERE CourseID = 199;
SELECT * FROM Instructors WHERE InstructorID = 99;
SELECT * FROM Enrollments WHERE EnrollmentID = 99;

UPDATE Departments SET DepartmentName = 'Updated Department' WHERE DepartmentID = 99;
UPDATE Students SET FirstName = 'Updated' WHERE StudentID = 99;
UPDATE Courses SET Credits = 3 WHERE CourseID = 199;
UPDATE Instructors SET Salary = 35000.00 WHERE InstructorID = 99;
UPDATE Enrollments SET EnrollmentDate = '2026-01-03' WHERE EnrollmentID = 99;

DELETE FROM Enrollments WHERE EnrollmentID = 99;
DELETE FROM Instructors WHERE InstructorID = 99;
DELETE FROM Courses WHERE CourseID = 199;
DELETE FROM Students WHERE StudentID = 99;
DELETE FROM Departments WHERE DepartmentID = 99;

-- QUERY 2: Retrieve students who enrolled after 2022.
SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31';

-- QUERY 3: Retrieve Mathematics department courses, maximum 5 courses.
SELECT c.CourseID, c.CourseName, c.Credits
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- QUERY 4: Count students in each course and show courses with more than 5 students.
SELECT c.CourseID, c.CourseName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5;

-- QUERY 5: Find students enrolled in both Introduction to SQL and Data Structures.
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- QUERY 6: Find students enrolled in either Introduction to SQL or Data Structures.
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- QUERY 7: Calculate the average credits for all courses.
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- QUERY 8: Find the maximum instructor salary in the Computer Science department.
SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- QUERY 9: Count students enrolled in each department.
SELECT d.DepartmentID, d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY d.DepartmentID;

-- QUERY 10: INNER JOIN - Retrieve students and their corresponding courses.
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY s.StudentID, c.CourseID;

-- QUERY 11: LEFT JOIN - Retrieve all students and their courses, if any.
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY s.StudentID, c.CourseID;

-- QUERY 12: Subquery - Find students enrolled in courses having more than 10 students.
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    WHERE e.CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(DISTINCT StudentID) > 10
    )
);

-- QUERY 13: Extract the year from the students' EnrollmentDate.
SELECT StudentID, FirstName, LastName,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- QUERY 14: Concatenate instructor first name and last name.
SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;

-- QUERY 15: Calculate the running total of students enrolled in courses.
SELECT EnrollmentID, StudentID, CourseID, EnrollmentDate,
       COUNT(*) OVER (ORDER BY EnrollmentDate, EnrollmentID) AS RunningTotal
FROM Enrollments;

-- QUERY 16: Label students Senior or Junior based on enrollment date.
-- More than 4 years before today's date = Senior; otherwise = Junior.
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
               THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;