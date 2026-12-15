-- SELECT and FROM

-- Retrieve all student records.
SELECT *
FROM student_surveys;

-- Retrieve specific columns.
SELECT student_id, school, satisfaction
FROM student_surveys;


-- WHERE

-- Retrieve students with satisfaction scores of 70 or higher.
SELECT student_id, school, satisfaction
FROM student_surveys
WHERE satisfaction >= 70;

-- Retrieve all students attending Lincoln.
SELECT *
FROM student_surveys
WHERE school = 'Lincoln';


-- AND, OR, NOT

-- Retrieve Lincoln students with satisfaction scores of 70 or higher.
SELECT *
FROM student_surveys
WHERE school = 'Lincoln' AND satisfaction >= 70;

-- Retrieve students attending either Lincoln or Jefferson.
SELECT *
FROM student_surveys
WHERE school = 'Lincoln' OR school = 'Jefferson';

-- Retrieve students who do not attend Washington.
SELECT *
FROM student_surveys
WHERE school != 'Washington';

-- Alternative using the NOT operator.
SELECT *
FROM student_surveys
WHERE NOT school = 'Washington';

-- ORDER BY

-- Retrieve all student records, sorted by satisfaction from highest to lowest.
SELECT *
FROM student_surveys
ORDER BY satisfaction DESC;

-- Retrieve student IDs, schools, and grades, sorted by grade in ascending order.
SELECT student_id, school, grade
FROM student_surveys
ORDER BY grade;

-- Retrieve students who completed the survey and scored below 80,
-- sorted by satisfaction from lowest to highest.
SELECT *
FROM student_surveys
WHERE completed = 'Yes' AND satisfaction < 80
ORDER BY satisfaction;

-- DISTINCT

-- Retrieve all unique school names.
SELECT DISTINCT school
FROM student_surveys;

-- Retrieve unique grade levels in ascending order.
SELECT DISTINCT grade
FROM student_surveys
ORDER BY grade;


-- LIMIT

-- Retrieve the three students with the highest satisfaction scores.
SELECT *
FROM student_surveys
ORDER BY satisfaction DESC
LIMIT 3;

-- Retrieve the two lowest-scoring students who completed the survey.
SELECT student_id, school, satisfaction
FROM student_surveys
WHERE completed = 'Yes'
ORDER BY satisfaction
LIMIT 2;

-- ==================================================
-- BLOCK 1: INDEPENDENT ASSESSMENT
-- ==================================================

-- Question 1:
-- Identify the three lowest-scoring students from Lincoln
-- or Jefferson who completed the survey.
-- Display their student ID, school, grade, and satisfaction.

SELECT student_id, school, grade, satisfaction
FROM student_surveys
WHERE (school = 'Lincoln' OR school = 'Jefferson')
    AND completed = 'Yes'
ORDER BY satisfaction
LIMIT 3;


-- Question 2:
-- Identify the unique grade levels of students who
-- completed the survey and scored at least 80.
-- Display grade levels from highest to lowest.

SELECT DISTINCT grade
FROM student_surveys
WHERE satisfaction >= 80 AND completed = 'Yes'
ORDER BY grade DESC;


-- Question 3:
-- Retrieve all student information for students outside
-- Washington who scored between 40 and 85, inclusive.
-- Display the highest-scoring students first.

SELECT *
FROM student_surveys
WHERE NOT school = 'Washington'
    AND (satisfaction >= 40 AND satisfaction <= 85)
ORDER BY satisfaction DESC;