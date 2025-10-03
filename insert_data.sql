INSERT INTO students (id, name, surname) VALUES 
(1, 'Alice', 'Williams'),
(2, 'Bob', 'Brown'),
(3, 'Alex', 'Smith'),
(4, 'Kate', 'Johnson'),
(5, 'Johny', 'Robinson'),
(6, 'Ann', 'Walker');
INSERT INTO personal_data (students_id, age, gender) VALUES
(1, 18, 'Female'),
(2, 21, 'Male'),
(3, 18, 'Male'),
(4, 19, 'Female'),
(5, 20, 'Male'),
(6, 20, 'Female');
INSERT INTO address (id_students, country, state) VALUES
(1, 'USA', 'California'),
(2, 'USA', 'Texas'),
(3, 'USA', 'Florida'),
(4, 'USA', 'New York'),
(5, 'USA', 'Oregon'),
(6, 'USA', 'New York');
INSERT INTO  university_data (student_id, program, department, course) VALUES
(1, 'Business', 'Social Science', 1),
(2, 'Computer Science', 'Technical Science', 4),
(3, 'Computer Science', 'Technical Science', 1),
(4, 'Business', 'Social Science',2),
(5, 'Engineering', 'Technical Science', 3),
(6, 'Healthcare', 'Social Science', 3);
INSERT INTO grades (id_student, GPA) VALUES
(1, 87),
(2, 90),
(3, 98),
(4, 88),
(5, 91),
(6, 95);