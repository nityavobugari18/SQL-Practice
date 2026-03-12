SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.dept_name, e.salary
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.salary > 60000;


SELECT d.dept_name, COUNT(e.emp_id) as num_employees
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) > 1;

SELECT d.dept_name, e.emp_name
FROM departments d
RIGHT JOIN employees e
ON e.dept_id = d.dept_id;
