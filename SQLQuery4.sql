USE EmployeeDB;
GO
SELECT * FROM Employees;
EXEC sp_help 'Employees';
SELECT * FROM Employees;
-- 1. Display all employees
SELECT * FROM Employees;

-- 2. Display employee names and salaries
SELECT EmployeeName, Salary FROM Employees;

-- 3. Employees working in IT
SELECT * FROM Employees
WHERE Department = 'IT';

-- 4. Salary greater than 50000
SELECT * FROM Employees
WHERE Salary > 50000;

-- 5. Employees from Hyderabad
SELECT * FROM Employees
WHERE City = 'Hyderabad';

-- 6. Salary between 40000 and 70000
SELECT * FROM Employees
WHERE Salary BETWEEN 40000 AND 70000;

-- 7. Names starting with A
SELECT * FROM Employees
WHERE EmployeeName LIKE 'A%';

-- 8. Employees in IT or HR
SELECT * FROM Employees
WHERE Department IN ('IT', 'HR');

-- 9. Employees who joined after 2023-01-01
SELECT * FROM Employees
WHERE JoiningDate > '2023-01-01';

-- 10. Salary in descending order
SELECT * FROM Employees
ORDER BY Salary DESC;

-- 11. Top 3 highest-paid employees
SELECT TOP 3 * FROM Employees
ORDER BY Salary DESC;

-- 12. Display distinct departments
SELECT DISTINCT Department FROM Employees;

-- 13. IT employees earning above 60000
SELECT * FROM Employees
WHERE Department = 'IT' AND Salary > 60000;

-- 14. Employees not in Sales
SELECT * FROM Employees
WHERE Department <> 'Sales';

-- 15. Names ending with a
SELECT * FROM Employees
WHERE EmployeeName LIKE '%a';

-- 1. Update Rahul's salary
UPDATE Employees
SET Salary = 65000
WHERE EmployeeName = 'Rahul';

-- 2. Increase IT salaries by 10%
UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';

-- 3. Update Priya's city
UPDATE Employees
SET City = 'Hyderabad'
WHERE EmployeeName = 'Priya';

-- 4. Change Arjun's department
UPDATE Employees
SET Department = 'Marketing'
WHERE EmployeeName = 'Arjun';

-- 5. Make Rohit inactive
UPDATE Employees
SET IsActive = 0
WHERE EmployeeName = 'Rohit';

-- 6. Increase salary below 50000 by 5000
UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 50000;

-- 7. Change Bangalore to Bengaluru
UPDATE Employees
SET City = 'Bengaluru'
WHERE City = 'Bangalore';

SELECT * FROM Employees;

-- 1. Delete Neha
DELETE FROM Employees
WHERE EmployeeName = 'Neha';

-- 2. Delete inactive employees
DELETE FROM Employees
WHERE IsActive = 0;

-- 3. Delete employees earning below 45000
DELETE FROM Employees
WHERE Salary < 45000;

-- 4. Delete Finance department employees
DELETE FROM Employees
WHERE Department = 'Finance';

SELECT * FROM Employees;

-- 1. Count total employees
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- 2. Maximum salary
SELECT MAX(Salary) AS MaximumSalary
FROM Employees;

-- 3. Minimum salary
SELECT MIN(Salary) AS MinimumSalary
FROM Employees;

-- 4. Average salary
SELECT AVG(Salary) AS AverageSalary
FROM Employees;

-- 5. Total monthly salary expenditure
SELECT SUM(Salary) AS TotalMonthlySalary
FROM Employees;

-- 6. Count employees in each department
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

-- 7. Average salary in each department
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;

-- 8. Departments with more than 2 employees
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;

-- 9. Second-highest distinct salary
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