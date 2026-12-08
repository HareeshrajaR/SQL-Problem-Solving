-- SQL Practice Collection
-- Based on the SQL topics practised for placement preparation:
-- SELECT, WHERE, ORDER BY, GROUP BY, HAVING, aggregate functions, and INNER JOIN.
-- SQL dialect: MySQL-compatible.
--
-- Tables used:
--   Employees(emp_id, name, salary, dept_id)
--   Departments(dept_id, dept_name)

-- 1. View all employees
SELECT *
FROM Employees;

-- 2. Filter employees whose salary is greater than 30000
SELECT emp_id, name, salary, dept_id
FROM Employees
WHERE salary > 30000;

-- 3. Display employees in descending order of salary
SELECT emp_id, name, salary
FROM Employees
ORDER BY salary DESC;

-- 4. Count employees in each department
SELECT dept_id, COUNT(*) AS employee_count
FROM Employees
GROUP BY dept_id;

-- 5. Count employees earning more than 30000 in each department,
--    and display only departments with more than one such employee
SELECT dept_id, COUNT(*) AS employee_count
FROM Employees
WHERE salary > 30000
GROUP BY dept_id
HAVING COUNT(emp_id) > 1;

-- 6. Calculate total salary for each department
SELECT dept_id, SUM(salary) AS total_salary
FROM Employees
GROUP BY dept_id;

-- 7. Calculate average salary in each department
SELECT dept_id, AVG(salary) AS average_salary
FROM Employees
GROUP BY dept_id
ORDER BY average_salary DESC;

-- 8. Find the maximum salary in each department
SELECT dept_id, MAX(salary) AS max_salary
FROM Employees
GROUP BY dept_id;

-- 9. Display departments whose maximum salary is greater than 40000
SELECT dept_id, MAX(salary) AS max_salary
FROM Employees
GROUP BY dept_id
HAVING MAX(salary) > 40000;

-- 10. Filter rows first, then group departments and filter groups
SELECT dept_id, AVG(salary) AS avg_salary
FROM Employees
WHERE salary > 25000
GROUP BY dept_id
HAVING AVG(salary) > 30000
ORDER BY avg_salary DESC;

-- 11. INNER JOIN: display employee names with their department names
SELECT e.name, d.dept_name
FROM Employees e
INNER JOIN Departments d
    ON e.dept_id = d.dept_id;

-- 12. INNER JOIN with aggregation: count employees in each department
SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM Departments d
INNER JOIN Employees e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY employee_count DESC;
