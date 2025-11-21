
-- Employee Management SQL Project

-- Creating database (optional)
-- CREATE DATABASE employee_db;
-- USE employee_db;

-- Creating Departments table
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

-- Creating Employees table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- Inserting sample data into Departments
INSERT INTO Departments VALUES
(1, 'Human Resources'),
(2, 'Finance'),
(3, 'Engineering');

-- Inserting sample data into Employees
INSERT INTO Employees VALUES
(101, 'Deepa', 23, 50000, 1),
(102, 'Raj', 28, 65000, 2),
(103, 'Sita', 26, 70000, 3),
(104, 'Arjun', 30, 80000, 3),
(105, 'Meena', 24, 55000, 1);

-- Query 1: List all employees with their department names
SELECT EmpName, DeptName
FROM Employees
INNER JOIN Departments ON Employees.DeptID = Departments.DeptID;

-- Query 2: Get average salary department-wise
SELECT DeptName, AVG(Salary) AS AvgSalary
FROM Employees
JOIN Departments ON Employees.DeptID = Departments.DeptID
GROUP BY DeptName;

-- Query 3: Employees earning above department average salary
SELECT EmpName, Salary
FROM Employees e
WHERE Salary > (
    SELECT AVG(Salary) 
    FROM Employees 
    WHERE DeptID = e.DeptID
);

-- Query 4: Count of employees in each department
SELECT DeptName, COUNT(*) AS EmployeeCount
FROM Employees
JOIN Departments ON Employees.DeptID = Departments.DeptID
GROUP BY DeptName;

