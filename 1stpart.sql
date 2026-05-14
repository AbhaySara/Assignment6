CREATE TABLE Worker (
    WORKER_ID INT PRIMARY KEY,
    FIRST_NAME CHAR(25) NOT NULL,
    LAST_NAME CHAR(25),
    SALARY INT CHECK (SALARY BETWEEN 10000 AND 25000),
    JOINING_DATE DATETIME,
    DEPARTMENT CHAR(25) CHECK (DEPARTMENT IN ('HR','Sales','Accts','IT'))
);
Insert Records Format

INSERT INTO Worker
VALUES
(1,'Amitabh','Singh',20000,'2016-06-11 00:00:00','HR'),
(2,'Vipul','Sharma',22000,'2016-07-15 00:00:00','IT'),
(3,'Satish','Kumar',18000,'2016-08-20 00:00:00','Sales');
Q-1 : Fetch FIRST_NAME using alias WORKER_NAME
SELECT FIRST_NAME AS WORKER_NAME
FROM Worker;

Q-2 Fetch FIRST_NAME in upper case
SELECT UPPER(FIRST_NAME)
FROM Worker;

Q-3 : Fetch unique DEPARTMENT values
SELECT DISTINCT DEPARTMENT
FROM Worker;

Q-4 : Print first three characters of FIRST_NAME
SELECT SUBSTRING(FIRST_NAME,1,3)
FROM Worker;

Q-5 : Find position of alphabet ‘a’ in ‘Amitabh’
SELECT INSTR('Amitabh','a');

Q-6 : Remove white spaces from right side of FIRST_NAME
SELECT RTRIM(FIRST_NAME)
FROM Worker;

Q-7 : Remove white spaces from left side of DEPARTMENT
SELECT LTRIM(DEPARTMENT)
FROM Worker;

Q-8 : Fetch unique DEPARTMENT values and their length
SELECT DISTINCT DEPARTMENT, LENGTH(DEPARTMENT)
FROM Worker;

Q-9 : Replace ‘a’ with ‘A’ in FIRST_NAME
SELECT REPLACE(FIRST_NAME,'a','A')
FROM Worker;

Q-10 : Combine FIRST_NAME and LAST_NAME as COMPLETE_NAME
SELECT CONCAT(FIRST_NAME,' ',LAST_NAME) AS COMPLETE_NAME
FROM Worker;

Q-11 : Print all Worker details ordered by FIRST_NAME Ascending
SELECT *
FROM Worker
ORDER BY FIRST_NAME ASC;

Q-12 : Print all Worker details ordered by FIRST_NAME Ascending and DEPARTMENT Descending
SELECT *
FROM Worker
ORDER BY FIRST_NAME ASC, DEPARTMENT DESC;

Q-13 : Print details of Workers with FIRST_NAME as “Vipul” and “Satish”
SELECT *
FROM Worker
WHERE FIRST_NAME IN ('Vipul','Satish');

Q-14 : Print details excluding “Vipul” and “Satish”
SELECT *
FROM Worker
WHERE FIRST_NAME NOT IN ('Vipul','Satish');

Q-15 : Print details of Workers in Admin department
SELECT *
FROM Worker
WHERE DEPARTMENT='Admin';

Q-16 : Print details whose FIRST_NAME contains ‘a’
SELECT *
FROM Worker
WHERE FIRST_NAME LIKE '%a%';

Q-17 : Print details whose FIRST_NAME ends with ‘a’
SELECT *
FROM Worker
WHERE FIRST_NAME LIKE '%a';

Q-18 : Print details whose FIRST_NAME ends with ‘h’ and contains six alphabets
SELECT *
FROM Worker
WHERE FIRST_NAME LIKE '_____h';

Q-19 : Print details whose SALARY lies between 100000 and 500000
SELECT *
FROM Worker
WHERE SALARY BETWEEN 100000 AND 500000;

Q-20 : Print details of Workers who joined in Feb 2014
SELECT *
FROM Worker
WHERE YEAR(JOINING_DATE)=2014
AND MONTH(JOINING_DATE)=2;

Q-21 : Fetch count of employees working in Admin department
SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM Worker
WHERE DEPARTMENT='Admin';