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

