CREATE DATABASE HclPracticeDb;
GO
USE HclPracticeDb;
GO

CREATE TABLE Students
(
    StudentId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Department NVARCHAR(50) NOT NULL,
    Age INT CHECK (Age BETWEEN 16 AND 60),
    Email NVARCHAR(150) UNIQUE
);
GO

INSERT INTO Students (FullName, Department, Age, Email)
VALUES
('Ruby', 'AI & DS', 21, 'ruby@example.com'),
('Harini', 'CSE', 22, 'harini@example.com'),
('Arun', 'ECE', 20, 'arun@example.com'),
('Meena', 'AI & DS', 21, 'meena@example.com');

-- TODO 1: Select all students.
-- TODO 2: Select AI & DS students.
-- TODO 3: Find students aged between 20 and 22.
-- TODO 4: Find students in ('CSE', 'ECE').
-- TODO 5: Find names starting with 'R'.
-- TODO 6: Update Arun's department to 'CSE'.
-- TODO 7: Delete Meena's row.
