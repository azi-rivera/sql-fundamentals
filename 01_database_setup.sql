-- Student Survey Database
-- Create the table and populate it with sample data.

CREATE TABLE student_surveys (
    student_id INTEGER PRIMARY KEY,
    grade INTEGER,
    school TEXT,
    satisfaction INTEGER,
    completed TEXT
);

-- Insert sample student records.

INSERT INTO student_surveys (
    student_id, grade, school, satisfaction, completed
)
VALUES
    (1, 9, 'Lincoln', 85, 'Yes'),
    (2, 10, 'Lincoln', 72, 'Yes'),
    (3, 11, 'Jefferson', 45, 'Yes'),
    (4, 12, 'Jefferson', 92, 'Yes'),
    (5, 9, 'Washington', NULL, 'No'),
    (6, 10, 'Washington', 63, 'Yes'),
    (7, 11, 'Lincoln', 38, 'Yes'),
    (8, 12, 'Washington', 88, 'Yes');
