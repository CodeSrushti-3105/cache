'''
SQL Joins Assignment (With Insert Values)
 Database Schema:
 Student(studentid, studentname, instructorid, studentcity)
 Instructor(instructorid, instructorname, instructorcity, specialization)--------------------------------------
TABLE CREATION--------------------------------------
'''
CREATE DATABASE companyDB; 
USE companyDB; 
 
CREATE TABLE student(
 studentid INT,
 studentname VARCHAR(50),
 instructorid INT,
 studentcity VARCHAR(50)
 );
 CREATE TABLE instructor(
 instructorid INT,
 instructorname VARCHAR(50),
 instructorcity VARCHAR(50),
 specialization VARCHAR(50)
 );

INSERT INTO student VALUES
 (1, 'Asha', 101, 'Nashik'),
 (2, 'Riya', NULL, 'Pune'),
 (3, 'Neha', 102, 'Mumbai'),
 (4, 'Mehul', 103, 'Nashik'),
 (5, 'Sagar', NULL, 'Delhi');

 INSERT INTO instructor VALUES
 (101, 'Mr. Patil', 'Pune', 'Math'),
 (102, 'Mrs. Shah', 'Mumbai', 'Computer'),
 (103, 'Mr. Rao', 'Nashik', 'Physics'),
 (104, 'Ms. Joshi', 'Pune', 'Computer');

-- 1. Find the instructor of each student.
 SELECT s.studentname, i.instructorname
 FROM Student s
 INNER JOIN Instructor i
 ON s.instructorid = i.instructorid;

 -- 2. Find the student who is not having any instructor.
 Query:
 SELECT s.studentname
FROM Student s
 LEFT JOIN Instructor i
 ON s.instructorid = i.instructorid
 WHERE s.instructorid IS NULL;

-- 3. Find the student who is not having any instructor as well as instructor who is not having student.
 
 SELECT s.studentname
 FROM Student s
 LEFT JOIN Instructor i
 ON s.instructorid = i.instructorid
 WHERE s.instructorid IS NULL
 UNION
 SELECT i.instructorname
 FROM Instructor i
 LEFT JOIN Student s
 ON i.instructorid = s.instructorid
 WHERE s.instructorid IS NULL;
 
 -- 4. Find the students whose instructor's specialization is Computer.
 
 SELECT s.studentname
 FROM Student s
 JOIN Instructor i
 ON s.instructorid = i.instructorid
 WHERE i.specialization = 'Computer';

-- 5. Create a view containing total number of students whose instructor belongs to 'Pune'.

 CREATE VIEW PuneInstructorStudents AS
 SELECT COUNT(*) AS total_students
 FROM Student s
 JOIN Instructor i
 ON s.instructorid = i.instructorid
 WHERE i.instructorcity = 'Pune'