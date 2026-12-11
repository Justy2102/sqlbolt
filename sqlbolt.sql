LESSON 1
-- Lesson 1, Exercise 1: Find the title of each film
  SELECT title FROM movies;

-- Lesson 1, Exercise 2: Find the director of each film
  SELECT director FROM movies;

-- Lesson 1, Exercise 3: Find the title and director of each film
  SELECT title, director FROM movies;

-- Lesson 1, Exercise 4: Find the title and year of each film
  SELECT title, year FROM movies;

-- Lesson 1, Exercise 5: Find all the information about each film
  SELECT * FROM movies;

LESSON 2
-- Lesson 2, Exercise 1: Find the movie with a row id of 6
  SELECT title 
  FROM movies
  WHERE Id = 6;

-- Lesson 2, Exercise 2: Find the movies released in the years between 2000 and 2010
  SELECT title, year 
  FROM movies
  WHERE year BETWEEN 2000 AND 2010;

-- Lesson 2, Exercise 3: Find the movies not released in the years between 2000 and 2010
  SELECT title, year 
  FROM movies
  WHERE year NOT BETWEEN 2000 AND 2010;

-- Lesson 2, Exercise 4: Find the first 5 Pixar movies and their release year
  SELECT title, year 
  FROM movies
  WHERE Id <= 5;

LESSON 3
-- Lesson 3, Exercise 1: Find all the Toy Story movies
  SELECT title 
  FROM movies
  WHERE title LIKE "Toy Story%";

-- Lesson 3, Exercise 2: Find all the movies directed by John Lasseter
  SELECT title 
  FROM movies
  where director = "John Lasseter";

-- Lesson 3, Exercise 3: Find all the movies (and director) not directed by John Lasseter
   SELECT title, director 
   FROM movies 
   WHERE director != "John Lasseter";

-- Lesson 3, Exercise 4: Find all the WALL-* movies
  SELECT * 
  FROM movies 
  WHERE Title LIKE "WALL-%";

LESSON 4
-- Lesson 4, Exercise 1: List all directors of Pixar movies (alphabetically), without duplicates
  SELECT DISTINCT director 
  FROM movies
  ORDER BY director ASC;

-- Lesson 4, Exercise 2: List the last four Pixar movies released (ordered from most recent to least
  SELECT Title, year 
  FROM movies
  ORDER BY year DESC
  LIMIT 4;

-- Lesson 4, Exercise 3: List the first five Pixar movies sorted alphabetically
  SELECT Title 
  FROM movies
  ORDER BY title ASC
  LIMIT 5;

-- Lesson 4, Exercise 4: List the next five Pixar movies sorted alphabetically
  SELECT Title 
  FROM movies
  ORDER BY title ASC
  LIMIT 5 OFFSET 5;

LESSON 5
-- Lesson 5: Review, Exercise 1: List all the Canadian cities and their populations
  SELECT city, population 
  FROM north_american_cities
  WHERE country = "Canada";

-- Lesson 5: Review, Exercise 2: Order all the cities in the United States by their latitude from north to south
  SELECT city, population 
  FROM north_american_cities
  WHERE country = "United States"
  ORDER BY Latitude DESC;
  
-- Lesson 5: Review, Exercise 3: List all the cities west of Chicago, ordered from west to east
  SELECT city, longitude 
  FROM north_american_cities
  WHERE longitude < -87.629798
  ORDER BY longitude ASC;

-- Lesson 5: Review, Exercise 4: List the two largest cities in Mexico (by population)
  SELECT city, population 
  FROM north_american_cities
  WHERE country LIKE "Mexico"
  ORDER BY population DESC
  LIMIT 2;

-- Lesson 5: Review, Exercise 5: List the third and fourth largest cities (by population) in the United States and their population
  SELECT city, population FROM north_american_cities
  WHERE country LIKE "United States"
  ORDER BY population DESC
  LIMIT 2 OFFSET 2;

LESSON 6
-- Lesson 6: Exercise 1: Find the domestic and international sales for each movie
  SELECT title, domestic_sales, international_sales 
  FROM movies
  JOIN Boxoffice
    ON movies.Id = Boxoffice.Movie_Id;

-- Lesson 6: Exercise 2: Show the sales numbers for each movie that did better internationally rather than domestically
  SELECT title, domestic_sales, international_sales 
  FROM movies
  JOIN Boxoffice
    ON movies.Id = Boxoffice.Movie_Id
  WHERE international_sales > domestic_sales;

-- Lesson 6: Exercise 3: List all the movies by their ratings in descending order
  SELECT title, rating 
  FROM movies
  JOIN Boxoffice
    ON movies.Id = Boxoffice.Movie_Id
  ORDER BY rating DESC;

LESSON 7
-- Lesson 7: Exercise 1: Find the list of all buildings that have employees
  SELECT DISTINCT building 
  FROM employees;

Lesson 7: Exercise 2: Find the list of all buildings and their capacity
  SELECT building_name, capacity 
  FROM buildings;

-- Lesson 7: Exercise 3: List all buildings and the distinct employee roles in each building (including empty buildings)
  SELECT DISTINCT building_name, role 
  FROM buildings 
  LEFT JOIN employees
    ON building_name = building;

LESSON 8
-- Lesson 8: Exercise 1: Find the name and role of all employees who have not been assigned to a building
  SELECT name, role 
  FROM employees
  WHERE Building IS NULL;

-- Lesson 8: Exercise 2: Find the names of the buildings that hold no employees
  SELECT DISTINCT building_name FROM buildings
  LEFT JOIN employees
    on buildings.building_name = employees.building
  WHERE role IS NULL;

LESSON 9
-- Lesson 9: Exercise 1: List all movies and their combined sales in millions of dollars
  SELECT title, (domestic_sales + international_sales)/1000000 AS Total_sales
  FROM movies
  INNER JOIN Boxoffice
     on movies.Id = boxoffice.movie_id;

-- Lesson 9: Exercise 2: List all movies and their ratings in percent
  SELECT title, rating * 10 AS Rating_percentage
  FROM movies
  INNER JOIN Boxoffice
    on movies.id = boxoffice.movie_id;

-- Lesson 9: Exercise 3: List all movies that were released on even number years
  SELECT title, year
  FROM Movies 
  WHERE year % 2 = 0;

LESSON 10
-- Lesson 10: Exercise 1: Find the longest time that an employee has been at the studio
  SELECT building, MAX(years_employed) 
  FROM employees;

-- Lesson 10: Exercise 2: For each role, find the average number of years employed by employees in that role
  SELECT role, AVG(years_employed) 
  FROM employees
  GROUP BY role;

-- Lesson 10: Exercise 3: Find the total number of employee years worked in each building
  SELECT DISTINCT building, SUM(years_employed) 
  FROM employees
  GROUP BY building;

LESSON 11
-- Lesson 11: Exercise 1: Find the number of Artists in the studio (without a HAVING clause)
  SELECT role, COUNT(role) AS Total 
  FROM employees
  WHERE role = "Artist";

-- Lesson 11: Exercise 2: Find the number of Employees of each role in the studio
  SELECT role, COUNT(role) AS Total_employees 
  FROM employees
  GROUP BY role;

-- Lesson 11: Exercise 3: Find the total number of years employed by all Engineers
  SELECT SUM(years_employed) AS Total_years 
  FROM employees
  WHERE role = "Engineer";

LESSON 12
-- Lesson 12: Exercise 1: Find the number of movies each director has directed
  SELECT director, COUNT(title) 
  FROM movies
  GROUP BY Director;

-- Lesson 12: Exercise 2: Find the total domestic and international sales that can be attributed to each director
  SELECT DISTINCT director, SUM(domestic_sales + international_sales) AS Total_sales 
  FROM movies
  JOIN Boxoffice
    ON movies.Id = Boxoffice.movie_Id
  GROUP BY director;

LESSON 13
-- Lesson 13: Excercise 1: Add the studio's new production, Toy Story 4 to the list of movies (you can use any director)
  INSERT INTO Movies
  (id, title, director, year, Length_minutes)
  VALUES (15, "Toy Story 4", "John Lasseter", 2025, 120)

-- Lesson 13: Excercise 2: Toy Story 4 has been released to critical acclaim! It had a rating of 8.7, and made 340 million domestically and 270 million internationally. Add the record to the BoxOffice table.
  INSERT INTO BoxOffice
  (movie_id, rating, domestic_sales, international_sales)
  VALUES (15, 8.7, 340000000, 270000000)

LESSON 14
-- Lesson 14: Excercise 1: The director for A Bug's Life is incorrect, it was actually directed by John Lasseter
  UPDATE movies 
  SET director = "John Lasseter"
  WHERE title = "A Bug's Life"

-- Lesson 14: Excercise 2: The year that Toy Story 2 was released is incorrect, it was actually released in 1999
  UPDATE movies 
  SET year = "1999"
  WHERE title = "Toy Story 2"

-- Lesson 14: Excercise 3: Both the title and director for Toy Story 8 is incorrect! The title should be "Toy Story 3" and it was directed by Lee Unkrich
  UPDATE movies 
  SET title = "Toy Story 3", director = "Lee Unkrich"
  WHERE id = "11"

LESSON 15 
-- Lesson 15: Excercise 1: This database is getting too big, lets remove all movies that were released before 2005.
  DELETE FROM movies
  where year < 2005;

-- Lesson 15: Excercise 2: Andrew Stanton has also left the studio, so please remove all movies directed by him.
  DELETE FROM movies
  where director = "Andrew Stanton";

LESSON 16
-- Lesson 16: Excercise 1: 
Create a new table named Database with the following columns:
– Name A string (text) describing the name of the database
– Version A number (floating point) of the latest version of this database
– Download_count An integer count of the number of times this database was downloaded

This table has no constraints.

  CREATE TABLE Database (
   Name STRING,
   Version FLOAT,
   Download_count INTEGER);

LESSON 17
-- Lesson 17: Excercise 1: Add a column named Aspect_ratio with a FLOAT data type to store the aspect-ratio each movie was released in.
   ALTER TABLE movies
   ADD Aspect_Ratio FLOAT

-- Lesson 17: Excercise 2: Add another column named Language with a TEXT data type to store the language that the movie was released in. Ensure that the default for this language is English.
   ALTER TABLE movies
   ADD Language TEXT 
   DEFAULT English

LESSON 18
-- Lesson 18: Excercise 1: We've sadly reached the end of our lessons, lets clean up by removing the Movies table
  DROP TABLE IF EXISTS Movies

-- Lesson 18: Excercise 2: And drop the BoxOffice table as well
  DROP TABLE IF EXISTS Boxoffice


































































  
