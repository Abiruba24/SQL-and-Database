# Lab 02 – Sample answers

```sql
SELECT e.EmployeeName,d.DepartmentName,e.Salary
FROM Employees e INNER JOIN Departments d ON e.DepartmentId=d.DepartmentId;

SELECT e.EmployeeName,d.DepartmentName
FROM Employees e LEFT JOIN Departments d ON e.DepartmentId=d.DepartmentId;

SELECT d.DepartmentName,COUNT(e.EmployeeId) AS EmployeeCount
FROM Departments d LEFT JOIN Employees e ON d.DepartmentId=e.DepartmentId
GROUP BY d.DepartmentName;

SELECT d.DepartmentName,AVG(e.Salary) AS AverageSalary
FROM Departments d JOIN Employees e ON d.DepartmentId=e.DepartmentId
GROUP BY d.DepartmentName;

SELECT d.DepartmentName,AVG(e.Salary) AS AverageSalary
FROM Departments d JOIN Employees e ON d.DepartmentId=e.DepartmentId
GROUP BY d.DepartmentName
HAVING AVG(e.Salary)>40000;
```
