CREATE DATABASE universitydb;
use universitydb;

CREATE TABLE Departments(
    DepartmentID INT PRIMARY key,
    DepartmentName VARCHAR(100)
);


INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');


SELECT * FROM Departments;


CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);


INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');


SELECT * FROM Students;


CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);


INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);


SELECT * FROM Courses;

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    FOREIGN KEY(DepartmentID)
    REFERENCES Departments(DepartmentID)
);


DROP TABLE IF EXISTS Instructors;

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2);


DESC Instructors;

SELECT * FROM Instructors;


CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);


INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');


SELECT * FROM Enrollments;


-- 1
INSERT INTO students VALUES
(3, 'Rahul', 'Patel', 'rahul@gmail.com',
'2002-05-10', '2023-08-01');

SELECT * FROM Students;


UPDATE Students
SET FirstName = 'Rohit'
WHERE StudentID = 3;


SELECT * FROM Students;


DELETE FROM Students
WHERE StudentID = 3;


SELECT * FROM Students;


INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(103, 'Python Programming', 1, 4);


SELECT * FROM Courses;


UPDATE Courses
SET CourseName = 'Advanced Python'
WHERE CourseID = 103;


DELETE FROM Courses
WHERE CourseID = 103;


SELECT * FROM Courses;


INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(3, 'Rahul', 'Shah', 'rahul@univ.com', 1);


SELECT * FROM Instructors;


UPDATE Instructors
SET FirstName = 'Rohit'
WHERE InstructorID = 3;


SELECT * FROM Instructors;

DELETE FROM Instructors
WHERE InstructorID = 3;

SELECT * FROM Instructors;

-- 2
SELECT * FROM students WHERE EnrollmentDate > '2022-12-31';

-- 3
SELECT
    c.CourseName,
    COUNT(e.StudentID) AS Total_Students
FROM Courses c
INNER JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- 4
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- 5
SELECT DISTINCT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- 6
SELECT AVG(Credits) AS Average_Credits
FROM Courses;
-- 7
ALTER TABLE instructors ADD salary DECIMAL(10,2);
UPDATE Instructors
SET Salary = 70000
WHERE InstructorID = 1;

UPDATE Instructors
SET Salary = 65000
WHERE InstructorID = 2;
-- 8
SELECT MAX(Instructors.Salary) AS Maximum_Salary
FROM Instructors
INNER JOIN Departments
ON Instructors.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Computer Science';

-- 9
SELECT
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS Total_Students
FROM Departments d
LEFT JOIN Courses c
ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- 10
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;

-- 11
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;

-- 12
SELECT DISTINCT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- 13
SELECT
    StudentID,
    FirstName,
    LastName,
    YEAR(EnrollmentDate) AS Enrollment_Year
FROM Students;

-- 14
SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS Full_Name
FROM Instructors;

--15
SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentDate, EnrollmentID
    ) AS Running_Total
FROM Enrollments;

--16
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS Student_Status
FROM Students;
