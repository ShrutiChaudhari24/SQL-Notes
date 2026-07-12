CREATE DATABASE DEPT;
USE DEPT;

CREATE TABLE Dept1 (
emp_id INT PRIMARY KEY NOT NULL ,
name varchar(255) UNIQUE,
role varchar(255)
);

INSERT INTO Dept1 (emp_id, name, role)
VALUES (1, 'A', 'engineer'),
	   (2, 'B', 'salesman'),
       (3, 'C', 'manager'),
       (4, 'D', 'salesman'),
       (5, 'E', 'engineer');
       
CREATE TABLE Dept2 (
emp_id INT PRIMARY KEY NOT NULL ,
name varchar(255) UNIQUE,
role varchar(255)
);

INSERT INTO Dept2 (emp_id, name, role)
VALUES (3, 'C', 'manager'),
	   (6, 'F', 'marketing'),
       (7, 'G', 'salesman');

-- Set operations
-- list out all the employees in the company  -->> UNION ka use karna pedega
SELECT * FROM Dept1 
UNION
SELECT * FROM Dept2; 

-- list out all the employees in all department who work as salesman
SELECT * FROM Dept1 WHERE role = 'salesman'
UNION 
SELECT * FROM Dept2 WHERE role = 'salesman'; 

-- list out all the employees who work for both the departments.  --> yaha intersection karna pedega
-- intersection kae liye hamere pass koi specific keyword nahi hai tho hum intersection ko emulate karte hai using inner join 
SELECT * FROM Dept1 INNER JOIN  Dept2 USING (emp_id); -- yaha humney inner join lagaya tho column badh chuke hai per easa nahi hona chiye tha
-- tho humey ease likhna hoga
select dept1.* from dept1 INNER JOIN dept2 using (emp_id);  -- dept1.* ka matlab hai dept1 kae sare colm

-- List out all the employees working in dept1 but not in dept2.   -- yaha humey MINUS Operation ka use karna hai ye pata chal raha hai
-- ess ko hum emulation karna hota hai using LEFT JOIN ki madat sae
SELECT dept1.* from dept1 LEFT JOIN dept2 using (emp_id) 
where dept2.emp_id is null;   
 