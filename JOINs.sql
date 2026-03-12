SELECT s.name, c.course_name
FROM  Students s
INNER JOIN Courses c 
ON s.course_id = c.course_id;

SELECT s.name, c.course_name
FROM Students s
INNER JOIN Courses c 
ON s.course_id = c.course_id
WHERE c.course_name = 'Java';