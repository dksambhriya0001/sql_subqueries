create database subqueries;;
use subqueries;
------------ EMPLOYEE TABLE -------------------
create table employee(
    emp_id int primary key auto_increment,
    name varchar(200),
    department_id varchar(10),
    salary int
);
insert into employee (emp_id, name, department_id, salary) values
(101, 'Abhishek', 'D01', 62000),
(102, 'Shubham',  'D01', 58000),
(103, 'Priya',    'D02', 67000),
(104, 'Rohit',    'D02', 64000),
(105, 'Neha',     'D03', 72000),
(106, 'Aman',     'D03', 55000),
(107, 'Ravi',     'D04', 60000),
(108, 'Sneha',    'D04', 75000),
(109, 'Kiran',    'D05', 70000),
(110, 'Tanuja',   'D05', 65000);
------------ DEPARTMENT TABLE -------------------
CREATE TABLE department (
    department_id   VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(50),
    location        VARCHAR(50)
);
INSERT INTO department (department_id, department_name, location) VALUES
('D01', 'Sales',     'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance',   'Pune'),
('D04', 'HR',        'Bengaluru'),
('D05', 'IT',        'Hyderabad');

------------ SALES TABLE -------------------
CREATE TABLE sales (
    sale_id     INT PRIMARY KEY,
    emp_id      INT,
    sale_amount INT,
    sale_date   DATE,
    FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);
INSERT INTO sales (sale_id, emp_id, sale_amount, sale_date) VALUES
(201, 101, 4500,  '2025-01-05'),
(202, 102, 7800,  '2025-01-10'),
(203, 103, 6700,  '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 106, 9800, '2025-02-02'),
(206, 107, 10500,  '2025-02-05'),
(207, 108, 3200,  '2025-02-09'),
(208, 108, 5100,  '2025-02-15'),
(209, 109, 3900,  '2025-02-20'),
(210, 110, 7200,  '2025-03-01');

-- BASIC LEVEL --

-- 1. Retrieve the names of employees who earn more than the average salary of all employees.
SELECT NAME, salary FROM EMPLOYEE where salary > (select avg(salary) from employee);

-- 2. Find the employees who belong to the department with the highest average salary.
SELECT 
    e.emp_id,
    e.name,
    e.department_id,
    e.salary,
    d.department_name
FROM employee e
JOIN department d 
    ON e.department_id = d.department_id
WHERE e.department_id = (
    SELECT department_id
    FROM employee
    GROUP BY department_id
    ORDER BY AVG(salary) DESC
    LIMIT 1
);

-- 3. List all employees who have made at least one sale.
SELECT DISTINCT e.*
FROM employee e
WHERE e.emp_id IN (
    SELECT DISTINCT s.emp_id
    FROM sales s
);

-- 4. Find the employee with the highest sale amount.
select e.*, s.sale_amount
from employee e 
join sales s on e.emp_id = s.emp_id order by s.sale_amount desc limit 1;

-- 5. Retrieve the names of employees whose salaries are higher than Shubham’s salary.
select name, salary from employee where salary > (select salary from employee where name = 'shubham');

-- 6. Find employees who work in the same department as Abhishek.
select e.name, e.department_id, d.department_name
from employee e
join department d on e.department_id = d.department_id
where e.department_id = (select department_id from employee where name = 'abhishek');

-- 7. List departments that have at least one employee earning more than ₹60,000.
select e.name, e.salary, d.*
from employee e
join department d on e.department_id = d.department_id where salary > 60000;

-- 8. Find the department name of the employee who made the highest sale.
select d.department_name, e.name, s.sale_amount
from employee e
join department d on e.department_id = d.department_id
JOIN sales s ON e.emp_id = s.emp_id
WHERE s.sale_amount = (
    SELECT MAX(sale_amount)
    FROM sales
);

-- 9. Retrieve employees who have made sales greater than the average sale amount.
select e.*, s.sale_amount
from employee e
join sales s on e.emp_id = s.emp_id
where sale_amount > (select avg(sale_amount) from sales);

-- 10. Find the total sales made by employees who earn more than the average salary.
select sum(sale_amount) as total_sales, e.emp_id,
    e.name,
    e.salary
from employee e
join sales s on e.emp_id = s.emp_id
where e.salary > (select avg(salary) from employee) group by e.emp_id,
    e.name,
    e.salary;

-- 11. Find employees who have not made any sales.
SELECT e.*
FROM employee e
LEFT JOIN sales s ON e.emp_id = s.emp_id
WHERE s.emp_id IS NULL;

-- 12. List departments where the average salary is above ₹55,000.
SELECT d.department_id, d.department_name, AVG(e.salary) AS avg_salary
FROM department d
join employee e on e.department_id = d.department_id
group by d.department_id, d.department_name
having avg(e.salary) > 55000;

-- 13. Retrieve department names where the total sales exceed ₹10,000.
SELECT d.department_name, SUM(s.sale_amount) AS total_sales
FROM department d
JOIN employee e ON d.department_id = e.department_id
JOIN sales s ON e.emp_id = s.emp_id
GROUP BY d.department_name
HAVING SUM(s.sale_amount) > 10000;

-- 14. Find the employee who has made the second-highest sale.
SELECT e.*, s.sale_amount
FROM employee e
JOIN sales s ON e.emp_id = s.emp_id
WHERE s.sale_amount = (
    SELECT sale_amount from sales 
    order by sale_amount DESC
    limit 1 offset 1);

-- 15. Retrieve the names of employees whose salary is greater than the highest sale amount recorded.
select e.*
from employee e
where salary > (select max(sale_amount) from sales);    



select * from employee;
select * from department;
select * from sales;