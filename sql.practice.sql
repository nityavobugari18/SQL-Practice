SELECT name 
FROM Employees
WHERE salary > (
    SELECT department, AVG(salary) as avg_salary
    FROM Employees
    GROUP BY department
    HAVING AVG(salary)
);
