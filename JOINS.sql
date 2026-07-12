-- Create Database
CREATE DATABASE Tech_Company;
USE Tech_Company;

-- Employee Table
CREATE TABLE Employee (
    id INT PRIMARY KEY NOT NULL,
    fname VARCHAR(255),
    lname VARCHAR(255),
    age INT,
    email_id VARCHAR(255),
    phone_number BIGINT,
    city VARCHAR(255)
);

-- Insert Data into Employee
INSERT INTO Employee (id, fname, lname, age, email_id, phone_number, city)
VALUES 
    (1, 'Aman', 'Proto', 32, 'aman@gmail.com', 898, 'Delhi'),
    (2, 'Yagya', 'Narayan', 44, 'yagya@gmail.com', 222, 'Palam'),
    (3, 'Rahul', 'BD', 22, 'rahul@gmail.com', 444, 'Kolkata'),
    (4, 'Jatin', 'Hermit', 31, 'jatin@gmail.com', 666, 'Raipur'),
    (5, 'PK', 'Pandey', 21, 'pk@gmail.com', 555, 'Jaipur');

-- Client Table (must be created before Project due to FK dependency)
CREATE TABLE Client (
    id INT PRIMARY KEY NOT NULL,
    fname VARCHAR(255),
    lname VARCHAR(255),
    age INT,
    email_id VARCHAR(255),
    phone_number BIGINT,
    city VARCHAR(255),
    emp_id INT,
    FOREIGN KEY (emp_id) REFERENCES Employee(id)
);

-- Insert Data into Client
INSERT INTO Client (id, fname, lname, age, email_id, phone_number, city, emp_id)
VALUES 
    (1, 'Mac', 'Rogers', 47, 'mac@hotmail.com', 333, 'Kolkata', 3),
    (2, 'Max', 'Poririer', 27, 'max@gmail.com', 222, 'Kolkata', 3),
    (3, 'Peter', 'Jain', 24, 'peter@abc.com', 111, 'Delhi', 1),
    (4, 'Sushant', 'Aggarwal', 23, 'sushant@yahoo.com', 45454, 'Hyderabad', 5),
    (5, 'Pratap', 'Singh', 36, 'p@xyz.com', 77767, 'Mumbai', 2);

-- Project Table (after Client)
CREATE TABLE Project (
    project_id INT PRIMARY KEY NOT NULL,
    emp_id INT,
    name VARCHAR(255),
    start_date DATE,
    client_id INT,
    FOREIGN KEY (emp_id) REFERENCES Employee(id),
    FOREIGN KEY (client_id) REFERENCES Client(id)
);

-- Insert Data into Project
INSERT INTO Project (project_id, emp_id, name, start_date, client_id)
VALUES 
    (1, 1, 'A', '2021-04-21', 3),
    (2, 2, 'B', '2021-03-12', 1),
    (3, 3, 'C', '2021-01-16', 5),
    (4, 3, 'D', '2021-04-27', 2),
    (5, 5, 'E', '2021-05-01', 4);


-- perform join operations on this database tech_company

--  INNER JOIN
-- Enlist all the employees ID's ,names, along with the Project allocated to them  
SELECT e.id ,e.fname, e.lname, p.project_id, p.name from employee AS e
INNER JOIN project AS p ON e.id = p.emp_id; 

-- Fetch out all the employee ID's and their contact details who have been working
-- from jaipur with the clients name working in hyderabad
SELECT e.id,e.email_id, e.phone_number, c.fname, c.lname from employee AS e 
INNER JOIN Client AS c ON e.id = c.emp_id where e.city = 'Jaipur'AND c.city = 'Hyderabad' ; 

-- LEFT JOIN
-- fetch out each project allocated to each employee
select * from Employee AS e   -- select * karne sae sare attributes aa jate hai employee table kae aur employee table left hai tho LEFT join mae tho left table ki sari entries aati hi hai n 
LEFT JOIN  project as p ON e.id = p.emp_id;   

-- RIGHT JOIN 
-- list out all the projects along with the employee's name and their respective allocated email id
select p.project_id ,p.name, e.fname, e.lname, e.email_id from Employee  AS e 
RIGHT JOIN project as p ON e.id = p.emp_id;   

-- CROSS JOIN
-- list out all the combinations possible for the employee's name and projects that can exist.
select e.fname, e.lname , p.project_id, p.name from Employee as e
CROSS JOIN Project as p;   

-- Can we use join without using join keyword??
-- yes, we can do it ,
-- syntax := bas INNER JOIN keyword ki jaghe ' , ' comma dal dena aur ON keyword ki jaghe WHERE dal dena
SELECT e.id ,e.fname, e.lname, p.project_id, p.name from employee AS e
, project AS p WHERE e.id = p.emp_id;