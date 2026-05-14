Create Employee Table
CREATE TABLE Employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    exp INT CHECK (exp >= 2),
    salary INT CHECK (salary BETWEEN 12000 AND 30000),
    department_name VARCHAR(20) CHECK (department_name IN ('HR','Sales','Accts','IT')),
    manager_name VARCHAR(50)
);

Insert Sample Records:
INSERT INTO Employee (name, exp, salary, department_name, manager_name) VALUES 
('Aman',3,15000,'HR','Raj'), 
('Ankit',5,25000,'Sales','Rohit'),
('Bhavna',4,18000,'IT','Raj'),
('Charu',6,30000,'Accts','Mohan'),
('Aarti',2,12000,'HR','Rohit');

Queries: 

1. Display employee id, name, salary
SELECT employee_id, name, salary
FROM Employee;

2. Display aliases
SELECT employee_id AS 'Employee ID', name AS 'Name of Employee', salary AS 'Salary of Employee'
FROM Employee;

3. Display incremented salary
SELECT name, salary, salary + 2000 AS incremented_salary
FROM Employee;

4. Display total salary department wise
SELECT department_name, SUM(salary) AS total_salary
FROM Employee
GROUP BY department_name;

5. Display total, maximum and average salary department wise
SELECT department_name,
SUM(salary) AS total_salary,
MAX(salary) AS maximum_salary,
AVG(salary) AS average_salary
FROM Employee
GROUP BY department_name;

6. Arrange records depending upon salary
SELECT * FROM Employee
ORDER BY salary ASC;

7. Give unique sequence to employees
SELECT ROW_NUMBER() OVER(ORDER BY employee_id) AS sequence_no, name, salary
FROM Employee;

8. Give ranking depending upon salary
SELECT name, salary, RANK() OVER(ORDER BY salary DESC) AS ranking
FROM Employee;

9. Add age column
ALTER TABLE Employee
ADD age INT;

10. Default age = 26 and range 26–60
ALTER TABLE Employee
MODIFY age INT DEFAULT 26
CHECK (age BETWEEN 26 AND 60);

11. Update age to 26 for all existing records
UPDATE Employee
SET age = 26
WHERE age IS NULL;

12. Count departments
SELECT COUNT(DISTINCT department_name) AS total_departments
FROM Employee;

13. Display names in upper case
SELECT UPPER(name)
FROM Employee;

14. Display first four alphabets from names
SELECT SUBSTRING(name,1,4)
FROM Employee;

15. Display position of 'a' in names
SELECT name, INSTR(name,'a') AS position_of_a
FROM Employee;

16. Total employees department wise
SELECT department_name, COUNT(*) AS total_employees
FROM Employee
GROUP BY department_name;

17. Total employees under every manager
SELECT manager_name, COUNT(*) AS total_employees
FROM Employee
GROUP BY manager_name;

18. Records where employee ID is 101,102 or 110
SELECT * FROM Employee
WHERE employee_id IN (101,102,110);

19. Records where employee id is between 101 and 110
SELECT * FROM Employee
WHERE employee_id BETWEEN 101 AND 110;

20. Records where department is HR
SELECT * FROM Employee
WHERE department_name = 'HR';

21. Records where department is HR or Accts
SELECT * FROM Employee
WHERE department_name IN ('HR','Accts');

22. Records where name starts with A
SELECT * FROM Employee
WHERE name LIKE 'A%';

23. Records where name contains a
SELECT * FROM Employee
WHERE name LIKE '%a%';

24. Departments where average salary is less than 12000
SELECT department_name, AVG(salary) AS average_salary
FROM Employee
GROUP BY department_name
HAVING AVG(salary) < 12000;

25. Records where department is not Accts and salary not between 10000 and 20000
SELECT * FROM Employee
WHERE department_name <> 'Accts'
AND salary NOT BETWEEN 10000 AND 20000;