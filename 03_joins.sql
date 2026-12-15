-- =============================================
-- Block 3: Relational Databases and JOINs
-- =============================================

-- Concepts covered:
-- Primary and foreign keys
-- One-to-many relationships
-- Table aliases
-- INNER JOIN
-- LEFT JOIN
-- JOINs with filtering and aggregation
-- NULL handling


-- Exercise 1: Create a schools table
CREATE TABLE schools (
    school_id INTEGER PRIMARY KEY,
    school_name TEXT NOT NULL,
    location TEXT,
    population INTEGER
);


-- Exercise 2: Populate the schools table
INSERT INTO schools (
    school_id,
    school_name,
    location,
    population
)
VALUES
    (1, 'Jefferson', 'Alexandria', 1800),
    (2, 'Madison', 'Vienna', 2100),
    (3, 'Washington', 'Arlington', 1600),
    (4, 'Lincoln', 'Fairfax', 1900);


-- Exercise 3: Join student surveys with school information
-- INNER JOIN returns only records with matching values
-- in both tables.

SELECT ss.student_id,
       ss.satisfaction,
       s.school_name,
       s.location
FROM student_surveys AS ss
INNER JOIN schools AS s
ON ss.school = s.school_name;


-- Exercise 4: Filter joined records
-- Return completed surveys and sort satisfaction
-- from highest to lowest.

SELECT ss.student_id,
       ss.satisfaction,
       s.school_name,
       s.location
FROM student_surveys AS ss
INNER JOIN schools AS s
ON ss.school = s.school_name
WHERE ss.completed = 'Yes'
ORDER BY ss.satisfaction DESC;


-- Exercise 5: Preserve all schools using LEFT JOIN
-- Schools without matching surveys are retained.
-- Unmatched student survey columns return NULL.

SELECT ss.student_id,
       ss.satisfaction,
       s.school_name,
       s.location
FROM schools AS s
LEFT JOIN student_surveys AS ss
ON ss.school = s.school_name
ORDER BY s.school_name;


-- Exercise 6: Reverse the LEFT JOIN
-- Preserve all student survey records, even if
-- their school does not exist in the schools table.

SELECT ss.student_id,
       ss.satisfaction,
       s.school_name,
       s.location
FROM student_surveys AS ss
LEFT JOIN schools AS s
ON ss.school = s.school_name;


-- Exercise 7: Combine JOINs with aggregation
-- Calculate total surveys and average satisfaction
-- for every school, including schools without surveys.
-- COUNT(student_id) excludes unmatched NULL records.
-- AVG() ignores NULL satisfaction values.

SELECT COUNT(ss.student_id) AS total_surveys,
       AVG(ss.satisfaction) AS average_satisfaction,
       s.school_name,
       s.location
FROM schools AS s
LEFT JOIN student_surveys AS ss
ON ss.school = s.school_name
GROUP BY s.school_name, s.location
ORDER BY total_surveys DESC;


-- Exercise 8: Final combined assessment
-- Analyze completed surveys across matching schools.
-- Return only schools with an average satisfaction
-- score of 70 or higher.
-- WHERE filters individual rows before aggregation.
-- HAVING filters groups after aggregation.

SELECT COUNT(*) AS total_completed,
       AVG(ss.satisfaction) AS average_satisfaction,
       MAX(ss.satisfaction) AS highest_satisfaction,
       s.school_name,
       s.location,
       s.population
FROM schools AS s
INNER JOIN student_surveys AS ss
ON ss.school = s.school_name
WHERE ss.completed = 'Yes'
GROUP BY s.school_name, s.location, s.population
HAVING AVG(ss.satisfaction) >= 70
ORDER BY AVG(ss.satisfaction) DESC;