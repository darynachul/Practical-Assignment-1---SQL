# Joining of 5 tables using SELECT and LEFT JOIN (students id as a key)
SELECT id AS student_id, name, surname, age, gender, country, state, course, program, department, GPA  
FROM students s
LEFT JOIN personal_data p ON s.id = p.students_id
LEFT JOIN address a ON s.id = a.id_students
LEFT JOIN university_data u ON s.id = u.student_id
LEFT JOIN grades g ON s.id = g.id_student;


# This CTE shows the average students' GPA according to their program 
WITH avr_gpa_per_program AS (
SELECT u.program, AVG(g.GPA) AS average_grade
FROM university_data u
LEFT JOIN grades g ON u.student_id = g.id_student
GROUP BY u.program
)
SELECT * FROM avr_gpa_per_program;

# This SUBQUERY shows name and surname of students whose GPA is higher than average GPA. This means that subquery at first gets average GPA and then compare it with the GPA of each student. Moreover, I used  LEFT JOIN to combine data from two tables students and grades
SELECT s.name, s.surname, g.GPA FROM grades g 
LEFT JOIN students s ON g.id_student = s.id
WHERE g.GPA > (SELECT AVG(GPA) FROM grades);

# This query shows name of student who are over 19 years old and female. I used WHEN to set conditions and LEFT JOIN to combine data from two tables students and personal_data
SELECT s.name, s.surname, p.age, p.gender FROM students s
LEFT JOIN personal_data p ON s.id = p.students_id
WHERE age > 19 AND gender = 'Female';

# This query used GROUP BY and HAVING. It represents name and surname of students of legal age, whose age is greater than 18
SELECT s.name, s.surname, AVG(p.age) AS students_of_legal_age
FROM students s
LEFT JOIN personal_data p ON s.id = p.students_id
GROUP BY s.name, s.surname
HAVING students_of_legal_age > 18;


# This query used ORDER BY to sort rows based on GPA value from hihest to lowest. Moreover, I used  LEFT JOIN to combine data from two tables students and grades
SELECT s.name, s.surname, MAX(g.GPA) AS the_highest_grade 
FROM students s
JOIN grades g ON s.id = g.id_student
GROUP BY s.name, s.surname
ORDER BY the_highest_grade DESC;

# This quory used LIMIT to display only the first three rows from the table. Moreover, I used  LEFT JOIN to combine data from two tables students and address
SELECT s.name, s.surname, a.state FROM students s
LEFT JOIN address a ON s.id = a.id_students
LIMIT 3;

#This quory used UNION which combines results of 2 SELECT statements according to department Technical Science and Social Science
SELECT s.name, s.surname, u.department FROM students s
LEFT JOIN university_data u ON s.id = u.student_id
WHERE department = 'Technical Science'
UNION 
SELECT s.name, s.surname, u.department FROM students s
LEFT JOIN university_data u ON s.id = u.student_id
WHERE department = 'Social Science';