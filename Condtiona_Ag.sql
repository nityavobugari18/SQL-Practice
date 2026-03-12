SELECT city, COUNT(name) AS total_students, ROUND(AVG(score),1) as average_score
FROM students
WHERE score IS NOT NULL
GROUP BY city
ORDER BY average_score DESC
HAVING COUNT(name) >2 AND ROUND(AVG(score), 1) > 80
LIMIT 3;



SELECT department, COUNT(*) AS total_employees, 
    SUM(CASE WHEN salary > 80000 THEN 1 ELSE 0 END) as high_salary_count,
    SUM(CASE WHEN experience_years >= 5 THEN 1 ELSE 0 END) as experienced_count,
    SUM(CASE WHEN city = 'Delhi' THEN 1 ELSE 0 END) as delhi_count
    FROM employees
    GROUP BY department;


SELECT department, COUNT(*) total_employees,
    SUM(CASE WHEN experience_years >= 7 THEN 1 ELSE 0 END) as senior_employees,
    SUM(CASE WHEN 4 < experience_years < 6 THEN 1 ELSE 0 END) as mid_level_employees,
    SUM(CASE WHEN experience_years < 3 THEN 1 ELSE 0 END) as junior_employees
    FROM employees
    GROUP BY department;
 




