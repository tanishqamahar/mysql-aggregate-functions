-- queries.sql
-- Run after loading schema.sql and data.sql (USE company_db)

-- 1) Basic aggregates on whole table
SELECT COUNT(*) AS total_employees FROM employees;
SELECT COUNT(department) AS dept_count_not_null FROM employees;
SELECT COUNT(DISTINCT department) AS distinct_departments FROM employees;
SELECT SUM(salary) AS total_payroll FROM employees;
SELECT AVG(salary) AS avg_salary FROM employees;
SELECT ROUND(AVG(salary), 2) AS avg_salary_rounded FROM employees;

-- 2) GROUP BY: number of employees per department
SELECT department, COUNT(*) AS employees_in_dept
FROM employees
GROUP BY department;

-- 3) GROUP BY with aggregation: average salary per department
SELECT department, ROUND(AVG(salary),2) AS avg_salary, SUM(salary) AS sum_salary, COUNT(*) AS employees
FROM employees
GROUP BY department;

-- 4) GROUP BY multiple columns: employees per department per location
SELECT department, location, COUNT(*) AS cnt
FROM employees
GROUP BY department, location
ORDER BY department, location;

-- 5) HAVING: departments with average salary > 60000
SELECT department, ROUND(AVG(salary),2) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;

-- 6) Find highest salary by department (using MAX) and join back to get employee(s)
SELECT department, MAX(salary) AS max_salary
FROM employees
GROUP BY department;

-- To get employee(s) having the max salary per department:
SELECT e.department, e.first_name, e.last_name, e.salary
FROM employees e
JOIN (
  SELECT department, MAX(salary) AS mx FROM employees GROUP BY department
) m ON e.department = m.department AND e.salary = m.mx
ORDER BY e.department;

-- 7) Difference WHERE vs HAVING:
-- WHERE filters rows before grouping; HAVING filters groups after grouping.
-- Example: employees in Delhi with salary > 45000 (WHERE, row-level)
SELECT * FROM employees WHERE location='Delhi' AND salary > 45000;

-- Example: departments with total payroll > 150000 (HAVING, group-level)
SELECT department, SUM(salary) AS dept_payroll
FROM employees
GROUP BY department
HAVING SUM(salary) > 150000;

-- 8) Counting distinct values and COUNT(column) vs COUNT(*)
-- COUNT(*) counts rows, COUNT(column) counts non-null values in that column
SELECT COUNT(*) AS total_rows, COUNT(location) AS non_null_locations FROM employees;

-- 9) Example using ROUND, demonstration of numeric aggregate rounding
SELECT department, ROUND(SUM(salary),0) AS dept_payroll_rounded
FROM employees
GROUP BY department;

-- 10) Practical exercise queries (try modifying)
-- Top 2 highest paid employees overall
SELECT first_name, last_name, salary FROM employees ORDER BY salary DESC LIMIT 2;

