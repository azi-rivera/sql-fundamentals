
-- Student Survey Analysis
-- Business analysis using a simulated student survey dataset.

-- Question 1: School Satisfaction
-- Analyze satisfaction across all schools, including schools
-- without survey responses.

SELECT COUNT(ss.student_id) AS total_surveys,
       AVG(ss.satisfaction) AS average_satisfaction,
       MAX(ss.satisfaction) AS highest_satisfaction,
       MIN(ss.satisfaction) AS lowest_satisfaction,
       s.population,
       s.school_name
FROM schools AS s
LEFT JOIN student_surveys AS ss
ON s.school_name = ss.school
GROUP BY s.population, s.school_name
ORDER BY AVG(ss.satisfaction) DESC;


-- Question 2: Survey Participation
-- Calculate completed survey participation as a percentage
-- of each school's total student population.
-- Preserve schools with zero completed surveys.

SELECT COUNT(ss.student_id) AS total_completed_surveys,
       (COUNT(ss.student_id) * 100.0) / s.population AS participation_percentage,
       s.population,
       s.school_name
FROM schools AS s
LEFT JOIN student_surveys AS ss
ON s.school_name = ss.school
AND ss.completed = 'Yes'
GROUP BY s.population, s.school_name
ORDER BY participation_percentage DESC;


-- Question 3: Students Reporting Low Satisfaction
-- Identify students who completed a survey and reported
-- a satisfaction score below 60.

SELECT ss.student_id,
       ss.grade,
       s.school_name,
       s.location,
       ss.satisfaction
FROM schools AS s
INNER JOIN student_surveys AS ss
ON s.school_name = ss.school
WHERE ss.completed = 'Yes' AND ss.satisfaction < 60
ORDER BY satisfaction;


-- Question 4: School Performance
-- Identify schools with an average satisfaction below 70
-- and at least two completed surveys.

SELECT COUNT(ss.student_id) AS completed_surveys,
       AVG(ss.satisfaction) AS average_satisfaction,
       s.school_name,
       s.location
FROM schools AS s
INNER JOIN student_surveys AS ss
ON s.school_name = ss.school
WHERE ss.completed = 'Yes'
GROUP BY s.school_name, s.location
HAVING AVG(ss.satisfaction) < 70
       AND COUNT(ss.student_id) >= 2
ORDER BY AVG(ss.satisfaction);
