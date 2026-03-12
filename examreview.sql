SELECT casts.role 
FROM casts 
INNER JOIN movie
ON casts.mid = movie.id
WHERE movie.year=2005 AND movie.name='The Lost Boys';


SELECT casts.role
FROM casts
WHERE mid(
    SELECT id
    FROM movie
    WHERE name = 'The Lost Boys' AND year = 2005
)

SELECT COUNT(*)
FROM movie
WHERE name LIKE '%Memento%'
AND year > 1999 ;


SELECT year, COUNT(id) as number_of_movies
FROM movie 
WHERE  1991 <= year AND year <= 1999
GROUP BY year
ORDER BY year ASC;


SELECT year, COUNT(id) as number_of_movies
FROM movie 
WHERE year BETWEEN 1991 AND 1999
GROUP BY year
ORDER BY year ASC;



SELECT COUNT(actor.id) as num_of_actors
FROM actor
INNER JOIN casts
ON actor.id = casts.pid
INNER JOIN  movie
ON casts.mid = movie.id
GROUP BY movie.year
HAVING movie.year = 1990 AND movie.year = 2010;


select count(distinct actor.id)
from actor, casts c1, casts c2, movie m1, movie m2
where actor.id = c1.pid 
AND actor.id = c2.pid 
AND c1.mid = m1.id 
AND c2.mid = m2.id 
AND m1.year = 1990 
AND m2.year = 2010;




SELECT actor.fname, actor.lname, COUNT(*) as thriller_count
FROM actor
INNER JOIN casts
ON actor.id = casts.pid
INNER JOIN movie.id
ON casts.mid = movie.id
INNER JOIN genre
ON movie.id = genre.mid
WHERE genre.genre = 'Thriller'
GROUP BY actor.id
HAVING COUNT(*) >= 40
ORDER BY thriller_count DESC


SELECT MAX(COUNT(*))
FROM genre
INNER JOIN movie_directors
ON movie_directors.mid = genre.mid
WHERE genre.genre = 'Thriller'
GROUP BY director

SELECT MAX(thriller_count)
FROM (
    SELECT COUNT(*) AS thriller_count
    FROM genre
    INNER JOIN movie_directors
        ON movie_directors.mid = genre.mid
    WHERE genre.genre = 'Thriller'
    GROUP BY director
) AS director_counts;





SELECT name, position
FROM Employees
WHERE department = 'Marketing';


SELECT name, salary + 0.1 * salary as new_salary
FROM Employees
WHERE department = 'Operations';



SELECT name, department 
FROM Employees
WHERE salary > 
    (SELECT AVG(salary)
    FROM Employees);

 

SELECT COUNT(employee_id) as employee_count
FROM Employees
WHERE department = 'music';



SELECT actor.fname, actor.lname
FROM actors
INNER JOIN cast
ON actor.id = cast.pid
INNER JOIN movie
ON cast.mid = movie.id 
WHERE movie.name = 'Interstellar' AND movie.year = 2014;




SELECT year, COUNT(movie.id) AS number_of_movies
FROM movie
GROUP BY year
HAVING COUNT(movie.id) > 20000
ORDER BY number_of_movies DESC;



SELECT actor.fname, actor.lname
FROM actor
INNER JOIN cast
ON actor.id = cast.pid
INNER JOIN movie
ON cast.mid = movie.id
INNER JOIN genre
ON movie.id = genre.mid
WHERE genre.genre = 'Drama' and movie.year = 2000;


SELECT genre.genre, COUNT(*) as number_of_movies
FROM genre
INNER JOIN movie
ON genre.mid = movie.id
GROUP BY genre.genre
ORDER BY genre.genre ASC;

