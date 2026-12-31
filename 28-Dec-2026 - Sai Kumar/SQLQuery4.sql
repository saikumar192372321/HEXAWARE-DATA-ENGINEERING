USE EmployeeDB;
GO
    
SELECT * FROM Employees;
EXEC sp_help 'Employees';
SELECT * FROM Employees;

SELECT * FROM Employees;


SELECT EmployeeName, Salary FROM Employees;


SELECT * FROM Employees
WHERE Department = 'IT';


SELECT * FROM Employees
WHERE Salary > 50000;


SELECT * FROM Employees
WHERE City = 'Hyderabad';


SELECT * FROM Employees
WHERE Salary BETWEEN 40000 AND 70000;


SELECT * FROM Employees
WHERE EmployeeName LIKE 'A%';


SELECT * FROM Employees
WHERE Department IN ('IT', 'HR');


SELECT * FROM Employees
WHERE JoiningDate > '2023-01-01';


SELECT * FROM Employees
ORDER BY Salary DESC;


SELECT TOP 3 * FROM Employees
ORDER BY Salary DESC;


SELECT DISTINCT Department FROM Employees;


SELECT * FROM Employees
WHERE Department = 'IT' AND Salary > 60000;


SELECT * FROM Employees
WHERE Department <> 'Sales';


SELECT * FROM Employees
WHERE EmployeeName LIKE '%a';


UPDATE Employees
SET Salary = 65000
WHERE EmployeeName = 'Rahul';


UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';


UPDATE Employees
SET City = 'Hyderabad'
WHERE EmployeeName = 'Priya';


UPDATE Employees
SET Department = 'Marketing'
WHERE EmployeeName = 'Arjun';


UPDATE Employees
SET IsActive = 0
WHERE EmployeeName = 'Rohit';


UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 50000;


UPDATE Employees
SET City = 'Bengaluru'
WHERE City = 'Bangalore';

SELECT * FROM Employees;


DELETE FROM Employees
WHERE EmployeeName = 'Neha';


DELETE FROM Employees
WHERE IsActive = 0;

DELETE FROM Employees
WHERE Salary < 45000;


DELETE FROM Employees
WHERE Department = 'Finance';

SELECT * FROM Employees;


SELECT COUNT(*) AS TotalEmployees
FROM Employees;


SELECT MAX(Salary) AS MaximumSalary
FROM Employees;


SELECT MIN(Salary) AS MinimumSalary
FROM Employees;


SELECT AVG(Salary) AS AverageSalary
FROM Employees;

SELECT SUM(Salary) AS TotalMonthlySalary
FROM Employees;


SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;


SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;


SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;


SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);




SELECT * FROM Employees;

SELECT COUNT(*) AS RemainingEmployees
FROM Employees;

USE EmployeeDB;
GO

SELECT * FROM Employees;
