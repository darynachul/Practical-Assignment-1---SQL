DROP DATABASE IF EXISTS university;
CREATE DATABASE university;
USE university;
DROP TABLE IF EXISTS students;
CREATE TABLE students
(id INT PRIMARY KEY,
name VARCHAR (100),
surname VARCHAR (100)
);
DROP TABLE IF EXISTS personal_data;
CREATE TABLE personal_data (
students_id INT PRIMARY KEY,
age INT,
gender VARCHAR (100)
);
DROP TABLE IF EXISTS address;
CREATE TABLE address (
id_students INT PRIMARY KEY,
country VARCHAR (100),
state VARCHAR (100)
);
DROP TABLE IF EXISTS university_data;
CREATE TABLE university_data (
student_id INT PRIMARY KEY,
program VARCHAR (100),
department VARCHAR (100),
course INT
);
DROP TABLE IF EXISTS grades;
CREATE TABLE grades (
id_student INT PRIMARY KEY,
GPA INT
);