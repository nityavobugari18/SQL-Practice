SELECT *
FROM students s 
INNER JOIN enrollments e
ON s.student_id = e.student_id;

SELECT e.emp_id, d.dept_name
FROM departments d
INNER JOIN employees e 
ON d.dept_id = e.dept_id;

SELECT e.name, e.salary, d.dept_id
FROM departments d 
INNER JOIN employees e
ON d.dept_id = e.dept_id
WHERE d.dept_name = 'Engineering';


SELECT d.dept_name, AVG(e.salary) as average_salary
FROM departments d 
INNER JOIN employees e 
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;


