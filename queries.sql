-- queries.sql
SELECT * FROM employees;

SELECT first_name, last_name, salary
FROM employees
WHERE salary > 5000;

SELECT e.first_name, e.last_name, d.department_name
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

SELECT d.department_name, COUNT(*) AS total_employees
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;

SELECT d.department_name, AVG(e.salary) AS avg_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;
