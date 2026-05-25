Question 1 (DDL + Constraints)
Create a table customers with the following rules:
•	customer_id → auto-generated unique id
•	name → cannot be null
•	email → must be unique
•	city → default value should be 'Unknown'
•	age → must be 18 or above
Write the CREATE TABLE query.
Question 2 (ALTER Constraints)
You already have a table employees without constraints.
Tasks:
1.	Add PRIMARY KEY on emp_id
2.	Add UNIQUE constraint on email
3.	Add CHECK constraint so salary > 10000
Write ALTER TABLE queries for each step.
Question 3 (DML Validation)
Insert data into customers table:
1.	Insert a valid record
2.	Insert a record without name
3.	Insert a record with duplicate email
Identify which inserts fail and why.
 Question 4 (Built-in Functions)
From employees table:
•	Display employee name in uppercase
•	Show length of each name
•	Display year of joining date
Write one SELECT query.

Question 5 (Aggregate Functions)
Using employees table:
1.	Find total salary paid
2.	Find average salary
3.	Find highest and lowest salary
Write separate queries.
Question 6 (GROUP BY)
From employees table:
•	Find department-wise employee count
•	Find department-wise total salary
Write two GROUP BY queries.
Question 7 (HAVING)
Display only those departments:
•	Where average salary is greater than 50,000
•	And employee count is more than 1
Use GROUP BY + HAVING.
Question 8 (JOINS)
You have two tables:
•	employees(emp_id, name, dept_id)
•	departments(dept_id, dept_name)
Tasks:
1.	Display employee name with department name
2.	Display employees without department
3.	Display departments without employees
Use correct JOINs.
Question 9 (SUBQUERY – Single Row)
Find employees whose salary is greater than the overall average salary.
Use a subquery.








use sakila;

CREATE TABLE custome (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50) DEFAULT 'Unknown',
    age INT CHECK (age >= 18)
);

CREATE TABLE employees (
    emp_id INT,
    name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(50),
    salary INT,
    joining_date DATE
);

ALTER TABLE employees
ADD PRIMARY KEY (emp_id);

ALTER TABLE employees
ADD CONSTRAINT unique_email
UNIQUE (email);

ALTER TABLE employees
ADD CONSTRAINT chk_salary
CHECK (salary > 10000);

INSERT INTO custome(name, email, city, age)
VALUES ('Rahul', 'rahul@gmail.com', 'Delhi', 25);

INSERT INTO customers(email, city, age)
VALUES ('amit@gmail.com', 'Mumbai', 22);

INSERT INTO custome(name, email, city, age)
VALUES ('Amit', 'rahul@gmail.com', 'Pune', 30);

SELECT
    UPPER(name) AS employee_name,
    LENGTH(name) AS name_length,
    YEAR(joining_date) AS joining_year
FROM employees;

SELECT SUM(salary) AS total_salary
FROM employees;

SELECT
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;


SELECT
    department,
    AVG(salary) AS average_salary,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING AVG(salary) > 50000
   AND COUNT(*) > 1;
   

