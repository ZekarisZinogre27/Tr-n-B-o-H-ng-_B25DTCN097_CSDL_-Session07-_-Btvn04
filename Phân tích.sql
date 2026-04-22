DROP DATABASE IF EXISTS pt;
CREATE DATABASE pt;
USE pt;

CREATE TABLE Courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT
);

INSERT INTO Courses (id, course_name)
VALUES
	(1, 'SQL Cơ bản'),
	(2, 'Python nâng cao'),
	(3, 'Thiết kế Web');

INSERT INTO Enrollments (course_id)
VALUES
	(1),
	(2);

SELECT *
FROM Courses AS c
WHERE NOT EXISTS (
    SELECT 'NoAvaiable'
    FROM Enrollments e
    WHERE e.course_id = c.id
);