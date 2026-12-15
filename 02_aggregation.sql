
-- SQL Fundamentals
-- Block 2: Aggregate Functions and Grouping
-- Database: surveys.db

-- 1. COUNT()
-- Count the total number of student records.

SELECT COUNT(*) AS total_students
FROM student_surveys;


-- 2. COUNT() with WHERE
-- Count only students who completed the survey.

SELECT COUNT(*) AS total_completed
FROM student_surveys
WHERE completed = 'Yes';


-- 3. AVG()
-- Calculate the average satisfaction score
-- among students who completed the survey.

SELECT AVG(satisfaction) AS average_satisfaction
FROM student_surveys
WHERE completed = 'Yes';


-- 4. MIN(), MAX(), AVG() and aliases
-- Calculate the lowest, highest and average
-- satisfaction scores.
-- AS renames output columns without modifying
-- the original database columns.

SELECT MIN(satisfaction) AS lowest_score,
       MAX(satisfaction) AS highest_score,
       AVG(satisfaction) AS average_score
FROM student_surveys
WHERE completed = 'Yes';


-- 5. SUM()
-- Calculate the combined satisfaction scores
-- and average satisfaction of completed surveys.
-- COUNT(*) counts all filtered records, whereas
-- COUNT(column_name) excludes NULL values.

SELECT COUNT(*) AS total_completed,
       SUM(satisfaction) AS total_satisfaction,
       AVG(satisfaction) AS average_satisfaction
FROM student_surveys
WHERE completed = 'Yes';


-- 6. GROUP BY
-- Count the number of students from each school.

SELECT school,
       COUNT(*) AS total_students
FROM student_surveys
GROUP BY school;


-- 7. GROUP BY with multiple aggregate functions
-- Analyze completed survey results by school.

SELECT school,
       COUNT(*) AS total_completed,
       AVG(satisfaction) AS average_satisfaction,
       MAX(satisfaction) AS highest_score
FROM student_surveys
WHERE completed = 'Yes'
GROUP BY school;


-- 8. HAVING
-- Return schools with an average satisfaction
-- score of 80 or higher.
-- WHERE filters individual records before grouping.
-- HAVING filters groups after aggregation.

SELECT school,
       COUNT(*) AS total_completed,
       AVG(satisfaction) AS average_satisfaction,
       MAX(satisfaction) AS highest_score
FROM student_surveys
WHERE completed = 'Yes'
GROUP BY school
HAVING AVG(satisfaction) >= 80;


-- 9. Combined aggregation assessment
-- Analyze completed surveys by grade level.
-- Include grades with at least two completed surveys.
-- Sort by average satisfaction in descending order.

SELECT grade,
       COUNT(*) AS completed_surveys,
       AVG(satisfaction) AS average_satisfaction,
       MIN(satisfaction) AS lowest_satisfaction
FROM student_surveys
WHERE completed = 'Yes'
GROUP BY grade
HAVING COUNT(*) >= 2
ORDER BY AVG(satisfaction) DESC;


-- 10. Final aggregation assessment
-- Analyze completed surveys by school.
-- Calculate count, total, average, minimum
-- and maximum satisfaction scores.
-- Use AND to combine multiple aggregate conditions.
-- Include schools with at least two completed surveys
-- and an average satisfaction score of 75 or higher.
-- Sort by average satisfaction in descending order.

SELECT school,
       COUNT(*) AS completed_surveys,
       SUM(satisfaction) AS total_satisfaction,
       AVG(satisfaction) AS average_satisfaction,
       MIN(satisfaction) AS lowest_satisfaction,
       MAX(satisfaction) AS highest_satisfaction
FROM student_surveys
WHERE completed = 'Yes'
GROUP BY school
HAVING COUNT(*) >= 2 AND AVG(satisfaction) >= 75
ORDER BY AVG(satisfaction) DESC;
