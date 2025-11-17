-- ==============================
--  CREATE TABLES
-- ==============================
-- sudo mysql

-- Step 1: Create and use the database 
CREATE DATABASE companyDB; 
USE companyDB; 
 
 
 -- Step 2: Create tables 
CREATE TABLE employee ( 
    employee_name VARCHAR(50), 
    street VARCHAR(50), 
    city VARCHAR(50) 
); 
 
 
 
CREATE TABLE works ( 
    employee_name VARCHAR(50), 
    company_name VARCHAR(50), 
    salary INT 
); 
 
 
 
CREATE TABLE company ( 
    company_name VARCHAR(50), 
    city VARCHAR(50) 
); 
 
CREATE TABLE manages ( 
    employee_name VARCHAR(50), 
    manager_name VARCHAR(50) 
); 
 
 
 -- Step 3: Insert sample data 
INSERT INTO employee VALUES 
('Srushti', 'MG Road', 'Nashik'), 
('Neha', 'FC Road', 'Pune'), 
('Riya', 'MG Road', 'Nashik'), 
('Arjun', 'Main Street', 'Mumbai'), 
('Meena', 'Link Road', 'Nashik'), 
('Vikas', 'Civil Lines', 'Pune'), 
('Anjali', 'Park Street', 'Delhi'), 
('Rohan', 'MG Road', 'Nashik'); 
 
 
 
INSERT INTO company VALUES 
('First Bank Corporation', 'Mumbai'), 
('Small Bank Corporation', 'Nashik'), 
('Small Bank Corporation', 'Pune'), 
('TechCorp', 'Nashik'), 
('TechCorp', 'Pune'), 
('Global Finance', 'Nashik'), 
('Global Finance', 'Pune'), 
('Global Finance', 'Mumbai'); 
INSERT INTO works VALUES 
('Srushti', 'TechCorp', 20000), 
('Neha', 'First Bank Corporation', 15000), 
('Riya', 'TechCorp', 12000), 
('Arjun', 'First Bank Corporation', 18000), 
('Meena', 'Small Bank Corporation', 9000), 
('Vikas', 'Global Finance', 16000), 
('Anjali', 'Global Finance', 14000), 
('Rohan', 'Small Bank Corporation', 11000); 
INSERT INTO manages VALUES 
('Srushti', 'Riya'), 
('Neha', 'Arjun'), 
('Riya', 'Arjun'), 
('Meena', 'Rohan'), 
('Vikas', 'Arjun'); -- 
✅
 DATABASE SETUP DONE -- ----------------------------------------------------------- -- Now let’s run the 12 queries -- – --------------------------------------------------------- -- 1. Find the names of all employees who work for First Bank Corporation. 
SELECT employee_name 
FROM works 
WHERE company_name = 'First Bank Corporation'; 

-- 2. Find the names and cities of all employees who work for First Bank Corporation. 
SELECT e.employee_name, e.city 
FROM employee e 
JOIN works w ON e.employee_name = w.employee_name 
WHERE w.company_name = 'First Bank Corporation'; 

-- 3. Find names, street, and city of employees who work for First Bank Corporation and earn 
more than Rs.10,000. 
SELECT e.employee_name, e.street, e.city 
FROM employee e 
JOIN works w ON e.employee_name = w.employee_name 
WHERE w.company_name = 'First Bank Corporation' 
AND w.salary > 10000; 

-- 4. Find all employees who live in the same city as the companies for which they work. 
SELECT e.employee_name 
FROM employee e 
JOIN works w ON e.employee_name = w.employee_name 
JOIN company c ON w.company_name = c.company_name 
WHERE e.city = c.city; 

-- 5. Find all employees who live in the same city and street as their managers. 
SELECT e.employee_name 
FROM employee e 
JOIN manages m ON e.employee_name = m.employee_name 
JOIN employee mgr ON m.manager_name = mgr.employee_name 
WHERE e.city = mgr.city AND e.street = mgr.street; 

-- 6. Find all employees who do not work for First Bank Corporation. 
SELECT employee_name 
FROM works 
WHERE company_name <> 'First Bank Corporation'; 

-- 7. Find all employees who earn more than each employee of Small Bank Corporation. 
SELECT employee_name 
FROM works 
WHERE salary > ALL ( 
SELECT salary 
FROM works 
WHERE company_name = 'Small Bank Corporation' 
); 

-- 8. Find all companies located in every city in which Small Bank Corporation is located. 
SELECT DISTINCT c1.company_name 
FROM company c1 
WHERE NOT EXISTS ( 
    SELECT c2.city 
    FROM company c2 
    WHERE c2.company_name = 'Small Bank Corporation' 
      AND c2.city NOT IN ( 
          SELECT c3.city 
          FROM company c3 
          WHERE c3.company_name = c1.company_name 
      ) 
); 
 
 
 -- 9. Find all employees who earn more than the average salary of all employees of their 
company. 
SELECT w.employee_name 
FROM works w 
WHERE w.salary > ( 
    SELECT AVG(w2.salary) 
    FROM works w2 
    WHERE w2.company_name = w.company_name 
); 
 
 -- 10. Find the company that has the most employees. 
SELECT company_name 
FROM works 
GROUP BY company_name 
ORDER BY COUNT(employee_name) DESC 
LIMIT 1; 
 
 
 -- 11. Find the company that has the smallest payroll (total salary). 
SELECT company_name 
FROM works 
GROUP BY company_name 
ORDER BY SUM(salary) ASC 
LIMIT 1; 
 
 
 -- 12. Find companies whose employees earn higher salaries, on average, than the average 
salary at First Bank Corporation. 
SELECT company_name 
FROM works 
GROUP BY company_name 
HAVING AVG(salary) > ( 
SELECT AVG(salary) 
FROM works 
WHERE company_name = 'First Bank Corporation' 
);
