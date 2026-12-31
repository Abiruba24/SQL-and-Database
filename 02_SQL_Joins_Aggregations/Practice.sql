USE HclPracticeDb;
GO
CREATE TABLE Departments
(
    DepartmentId INT PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL
);
CREATE TABLE Employees
(
    EmployeeId INT IDENTITY PRIMARY KEY,
    EmployeeName NVARCHAR(100) NOT NULL,
    DepartmentId INT NULL REFERENCES Departments(DepartmentId),
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary > 0)
);
INSERT INTO Departments VALUES (1,'IT'),(2,'HR'),(3,'Finance');
INSERT INTO Employees (EmployeeName,DepartmentId,Salary)
VALUES ('Asha',1,45000),('Bala',1,52000),('Charan',2,38000),('Divya',NULL,40000);

-- TODO 1: INNER JOIN employees and departments.
-- TODO 2: LEFT JOIN to include employees without a department.
-- TODO 3: Count employees in each department.
-- TODO 4: Calculate average salary per department.
-- TODO 5: Show departments whose average salary is greater than 40000.
