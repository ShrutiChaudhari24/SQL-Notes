-- to create database  
create database temp;

-- to use database 
use temp;

-- to  create table student in database temp 
CREATE TABLE student(
id INT PRIMARY KEY,
name VARCHAR(255)
);

-- to innsert values in student table
INSERT into student VALUES (1, 'Shruti');

-- to fetch data from student table
SELECT * FROM student; 

-- to show tables
SHOW TABLES;
 