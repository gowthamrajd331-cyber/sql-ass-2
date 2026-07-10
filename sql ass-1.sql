CREATE DATABASE employees;
use employees;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    gender CHAR(1),
    age INT,
    hire_date DATE,
    designation VARCHAR (50),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

ALTER TABLE Employees
ADD email VARCHAR(100);

ALTER TABLE Employees
MODIFY designation VARCHAR(150);

ALTER TABLE Employees
DROP COLUMN age;

ALTER TABLE Employees
RENAME COLUMN hire_date to date_of_joining;

RENAME TABLE Departments TO Departments_Info;

RENAME TABLE Location TO Locations;
TRUNCATE TABLE Employees;
DROP TABLE Employees;
DROP DATABASE employee;


CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M','F')),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(150),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);
select * from employees

SELECT DISTINCT salary
FROM Employees;


SELECT age AS Employee_Age,
salary AS Employee_Salary
FROM Employees;

SELECT * FROM Employees
WHERE salary > 50000
AND hire_date < '2016-01-01';


SELECT * FROM Employees
ORDER BY department_id ASC, salary DESC;

SELECT * FROM Employees
WHERE YEAR(hire_date) = 2018
LIMIT 5;

SELECT SUM(e.salary) FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

SELECT MIN(age) FROM Employees;
SELECT location_id, MAX(salary) from employees
GROUP BY location_id;

SELECT designation, AVG(salary) from employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation

SELECT department_id, COUNT(*)
FROM Employees
GROUP BY department_id
HAVING COUNT(*) < 3;

SELECT location_id, AVG(age) FROM Employees
WHERE gender = 'F'
GROUP BY location_id
HAVING AVG(age) < 30;

SELECT e.employee_name, e.designation, d.department_name FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;

SELECT d.department_name, COUNT(e.employee_id) FROM Departments d
LEFT JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

SELECT l.location_name, e.employee_name FROM Employees e
RIGHT JOIN Locations l
ON e.location_id = l.location_id;