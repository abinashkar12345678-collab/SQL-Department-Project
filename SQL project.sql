CREATE DATABASE EmployeeDB;
USE EmployeeDB;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department_id INT,
    salary INT,
    email VARCHAR(100),
    join_date DATE
);
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
INSERT INTO Departments
VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');
INSERT INTO Employees
VALUES
(101, 'Rahul', 2, 50000, 'rahul@gmail.com', '2024-01-10'),
(102, 'Sneha', 1, 40000, NULL, '2024-02-15'),
(103, 'Amit', 3, 60000, 'amit@gmail.com', '2024-03-12'),
(104, 'Priya', 2, 55000, 'priya@gmail.com', '2024-04-05'),
(105, 'Karan', NULL, 35000, 'karan@gmail.com', '2024-05-20');
SELECT * FROM Employees;
SELECT * FROM Employees
WHERE salary > 50000;
SELECT * FROM Employees
WHERE department_id IS NULL;
UPDATE Employees
SET email = 'sneha@gmail.com'
WHERE emp_id = 102;
DELETE FROM Employees
WHERE emp_id = 105;
SELECT * FROM Employees
WHERE join_date > '2024-03-01';
SELECT
    emp_name,
    REPLACE(emp_name, 'Rahul', 'Rohit') AS new_name
FROM Employees;
SELECT * FROM Employees
WHERE emp_name LIKE 'P%';
SELECT * FROM Employees
ORDER BY salary DESC;
SELECT department_id, COUNT(*) AS total_employees
FROM Employees
GROUP BY department_id;
SELECT department_id, COUNT(*) AS total_employees
FROM Employees
GROUP BY department_id
HAVING COUNT(*) > 1;
SELECT SUM(salary) AS total_salary
FROM Employees;
SELECT AVG(salary) AS average_salary
FROM Employees;
SELECT
    Employees.emp_name,
    Departments.department_name
FROM Employees
INNER JOIN Departments
ON Employees.department_id = Departments.department_id;
SELECT
    Employees.emp_name,
    Departments.department_name
FROM Employees
LEFT JOIN Departments
ON Employees.department_id = Departments.department_id;
SELECT
    Employees.emp_name,
    Departments.department_name
FROM Employees
RIGHT JOIN Departments
ON Employees.department_id = Departments.department_id;
