--SQL Exercises
--(1)Create a new database named "CompanyDB."
CREATE DATABASE CompanyDB
GO
USE CompanyDB;
GO

--(2)Create a schema named "Sales" within the "CompanyDB" database.
CREATE SCHEMA Sales
GO
-- 3) Create a sequence for employee_id
CREATE SEQUENCE Sales.emp_seq
START WITH 1
INCREMENT BY 1;
GO
--(3)Create a table named "employees" with columns:
CREATE TABLE Sales.employees(
employee_id INT PRIMARY KEY DEFAULT NEXT VALUE FOR Sales.emp_seq,
first_name VARCHAR(20),
last_name VARCHAR(20),
salary DECIMAL(8,2)
);
GO

-- 4) Alter employees table to add hire_date column
ALTER TABLE Sales.employees
ADD hire_date DATETIME;
GO
--------------------------------------------------------------------
--DATA MANIPULATION Exercises:
--(1)Select all columns from the "employees" table.
SELECT *
FROM Sales.employees

--(2)Retrieve only the "first_name" and "last_name" columns from the "employees" table.
SELECT first_name ,last_name
FROM Sales.employees

--(3)Retrieve "full name" as a one column from "first_name"
--and "last_name" columns from the "employees" table.
SELECT first_name + last_name fullname
FROM Sales.employees

--(4)Show the average salary of all employees. (Use AVG() function)
SELECT AVG (salary) AVG_employees
FROM Sales.employees

--(5)Select employees whose salary is greater than 5000.
SELECT *
FROM Sales.employees
WHERE salary >5000

--(6)Retrieve employees hired in the year 2020.
SELECT *
FROM Sales.employees 
WHERE YEAR(hire_date) = 2020;

--(7)List employees whose last names start with 'S'.
SELECT last_name
FROM Sales.employees 
Where last_name like 's%'

--(8)Top 10 highest-paid employees
SELECT TOP 10*
FROM Sales.employees
ORDER BY salary DESC

--(9)Find employees with salaries between 4000 and 6000.
SELECT *
FROM Sales.employees
WHERE salary BETWEEN 4000 AND 6000

--(10)Show employees with names containing the substring 'man'.
SELECT *
FROM Sales.employees
WHERE first_name + last_name LIKE '%man%';

--(11)Display employees with a NULL value in the "hire_date" column.
SELECT * 
FROM Sales.employees 
WHERE hire_date IS NULL

--(12) Salary in set (40000, 45000, 50000)
SELECT *
FROM Sales.employees 
WHERE salary IN (4000, 4500, 5000);

--(13) Hired between 2020-01-01 and 2021-01-01
SELECT *
FROM Sales.employees 
WHERE hire_date BETWEEN '2020-01-01' AND '2021-01-01';

--(14) Salaries in descending order
SELECT *
FROM Sales.employees
ORDER BY salary DESC

--(15) First 5 employees by last_name ASC
SELECT TOP 5*
FROM Sales.employees
ORDER BY last_name ASC
--(16) Salary > 5500 and hired in 2020
SELECT *
FROM Sales.employees
WHERE Salary>5500 AND YEAR (hire_date)=2020;
--(17) First name = 'John' or 'Jane'
SELECT * 
FROM Sales.employees
WHERE first_name IN ('John' , 'Jane');

--(18) Salary ≤ 5500 and hire_date after 2022-01-01
SELECT * 
FROM Sales.employees 
WHERE salary <= 5500 AND hire_date > '2022-01-01';

--(19) Salary greater than average
SELECT *
FROM Sales.employees 
WHERE salary > (SELECT AVG(salary) FROM Sales.employees)
ORDER BY salary DESC

--(20) 3rd to 7th highest-paid employees
SELECT *
FROM Sales.employees 
ORDER BY salary DESC
OFFSET 2 ROWS
FETCH NEXT 5 ROWS ONLY;

--(21) Hired after 2021-01-01 in alphabetical order
SELECT * 
FROM Sales.employees 
WHERE hire_date > '2021-01-01'
ORDER BY first_name ASC;

--(22) Salary > 500 and last name not starting with 'A'
SELECT *
FROM  Sales.employees 
WHERE salary>500 and last_name NOT LIKE 'A%'

--(23) Salary not NULL
SELECT * 
FROM Sales.employees
WHERE salary IS NOT NULL;

--(24) Names containing 'e' or 'i' and salary > 4500
SELECT *
FROM Sales.employees
WHERE(first_name LIKE '%e%' OR first_name LIKE '%i%' 
OR last_name LIKE '%e%' OR last_name LIKE '%i%')
AND salary > 4500;

---------------------------------------------------------
--JOIN-RELATED EXERCISES
--(25)Create a new table named "departments" with columns:
CREATE TABLE Sales.departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
manager_id INT REFERENCES Sales.employees(employee_id)
);
GO
--(26)Assign each employee to a department by creating a "department_id" 
--column in "employees" and making it a foreign key referencing "departments".department_id.
ALTER TABLE Sales.employees
ADD department_id INT;

ALTER TABLE Sales.employees
ADD CONSTRAINT FK_employees_departments
FOREIGN KEY (department_id) REFERENCES Sales.departments(department_id);
GO

--(27) Retrieve all employees with their department names (Use INNER JOIN).
SELECT e.employee_id, e.first_name, e.last_name, e.salary, d.department_name
FROM Sales.employees e
INNER JOIN Sales.departments d 
ON e.department_id = d.department_id;

--(28)Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).
SELECT e.employee_id, e.first_name, e.last_name, e.salary
FROM Sales.employees e
LEFT JOIN Sales.departments d 
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

--(29) Show all departments and their employee count (Use JOIN and GROUP BY).
SELECT d.department_name, COUNT(e.employee_id)  employee_count
FROM Sales.departments d
LEFT JOIN Sales.employees e 
ON d.department_id = e.department_id
GROUP BY d.department_name;

--(30)Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).
SELECT d.department_name, e.first_name, e.last_name, e.salary
FROM Sales.departments d
JOIN Sales.employees e 
ON d.department_id = e.department_id
WHERE e.salary = (
SELECT MAX(salary) 
FROM Sales.employees 
WHERE department_id = d.department_id
);
