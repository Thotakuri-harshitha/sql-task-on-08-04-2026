use company;

 CREATE TABLE Empss (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    manager_id INT
);



INSERT INTO Empss VALUES
(1, 'Vamsi', 'HR', 50000, NULL),
(2, 'Ravi', 'HR', 40000, 1),
(3, 'Suresh', 'HR', 42000, 1),
(4, 'Anjali', 'Finance', 60000, NULL),
(5, 'Kiran', 'Finance', 45000, 4),
(6, 'Meena', 'Finance', 47000, 4),
(7, 'Raj', 'IT', 70000, NULL),
(8, 'Teja', 'IT', 50000, 7),
(9, 'Akhil', 'IT', 52000, 7),
(10, 'Divya', 'IT', 48000, 7),
(11, 'Sneha', 'Marketing', 55000, NULL),
(12, 'Arjun', 'Marketing', 40000, 11),
(13, 'Pooja', 'Marketing', 42000, 11),
(14, 'Nikhil', 'Sales', 65000, NULL),
(15, 'Ramesh', 'Sales', 50000, 14),
(16, 'Kavya', 'Sales', 48000, 14),
(17, 'Deepak', 'IT', 51000, 7),
(18, 'Lakshmi', 'Finance', 46000, 4),
(19, 'Harsha', 'HR', 39000, 1),
(20, 'Varun', 'Marketing', 41000, 11);

 -- Find employees whose salary is greater than the average salary of all employees.

SELECT name, salary
FROM Empss
WHERE salary > (SELECT AVG(salary) FROM Empss);

 -- Find employees whose salary is greater than their manager’s salary.
 
 SELECT e.emp_id, e.name, e.salary,
       m.name AS manager_name, m.salary AS manager_salary
FROM Empss e
JOIN Empss m
ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;


 -- Find employees whose salary is less than the maximum salary in the company.

SELECT name, salary
FROM Empss
WHERE salary < (SELECT MAX(salary) FROM Empss);

-- Find employees who earn the minimum salary in the company.
SELECT name, salary
FROM Empss
WHERE salary = (SELECT MIN(salary) FROM Empss);

 -- Find employees whose salary is greater than the average salary of HR department.
SELECT name, salary
FROM Empss
WHERE salary > (
   SELECT AVG(salary)
   FROM Empss
   WHERE department = 'HR'
);

 -- Find the second highest salary.
SELECT MAX(salary)
FROM Empss
WHERE salary < (SELECT MAX(salary) FROM Empss);

-- Find employees who work in departments where at least one employee earns more than 60,000.
SELECT name, department
FROM Empss
WHERE department IN (
   SELECT department
   FROM Empss
   WHERE salary > 60000
);


 -- Find employees whose salary is greater than any employee in HR department.
SELECT name, salary
FROM Employees
WHERE salary > ANY (
   SELECT salary
   FROM Employees
   WHERE department = 'HR'
);

 -- Find employees whose salary is greater than all employees in Finance department.
SELECT name, salary
FROM Empss
WHERE salary > ALL (
   SELECT salary
   FROM Empss
   WHERE department = 'Finance'
);







 
 
 

