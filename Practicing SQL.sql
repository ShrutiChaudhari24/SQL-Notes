--  easa bhi likh sakte thae CREATE DATABASE IF DOES NOT EXISTS ORG;
CREATE DATABASE ORG; 

-- to just see konsae konse databases hamere pass hai   
SHOW DATABASES;

-- Humey konsa database use karna hai
USE ORG; 

-- Creating worker table
CREATE TABLE Worker (
    WORKER_ID INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    FIRST_NAME CHAR(25),
    LAST_NAME CHAR(25),
    SALARY INT,
    JOINING_DATE DATETIME,
    DEPARTMENT CHAR(25)
); 

-- Inserting into worker table
INSERT INTO worker 
(WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT) VALUES
(1, 'Monika', 'Arora', 100000, '2014-02-20 09:00:00', 'HR'),
(2, 'Nikarika', 'Verma', 80000, '2014-06-11 09:00:00', 'Admin'),
(3, 'Vishal', 'Singhal', 300000, '2014-02-20 09:00:00', 'HR'),
(4, 'Amitabh', 'Singh', 500000, '2014-02-20 09:00:00', 'Admin'),
(5, 'Vivak', 'Bhati', 500000, '2014-06-11 09:00:00', 'Admin'),
(6, 'Vipul', 'Diwan', 200000, '2014-06-11 09:00:00', 'Account'),
(7, 'Satish', 'Kumar', 75000, '2014-01-20 09:00:00', 'Account'),
(8, 'Geetika', 'Chauhan', 90000, '2014-04-11 09:00:00', 'Admin');

SELECT * FROM worker;

-- Creating bonus table
CREATE TABLE Bonus (
   WORKER_REF_ID INT,
   BONUS_AMOUNT INT(10),
   BONUS_DATE DATETIME,
   FOREIGN KEY (WORKER_REF_ID)
      REFERENCES worker(WORKER_ID)
      ON DELETE CASCADE
);

INSERT INTO Bonus 
   (WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE) VALUES
   (1, 5000, '16-02-20 00:00:00'),
   (2, 3000, '16-06-11 00:00:00'),
   (3, 4000, '16-02-20 00:00:00'),
   (1, 4500, '16-02-11 00:00:00'),
   (2, 3500, '16-06-11 00:00:00');
   
CREATE TABLE Title(
WORKER_REF_ID INT,
WORKER_TITLE CHAR(25),
AFFECTED_FROM DATETIME,
FOREIGN KEY (WORKER_REF_ID)
    REFERENCES Worker (WORKER_ID)
	ON DELETE CASCADE
);   
   
INSERT INTO Title 
  (WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM) VALUES
  (1, 'Manager', '2016-02-20 00:00:00'),
  (2, 'Executive', '2016-06-11 00:00:00'),
  (8, 'Executive', '2016-06-11 00:00:00'),
  (5, 'Manager', '2016-06-11 00:00:00'),
  (4, 'Asst. Manager', '2016-06-11 00:00:00'),
  (7, 'Executive', '2016-06-11 00:00:00');
  
-- Q-1. Write an SQL query to fetch “FIRST_NAME” from Worker table using the alias name as <WORKER_NAME>.
select first_name as Worker_name from worker;  

-- Q-2. Write an SQL query to fetch “FIRST_NAME” from Worker table in upper case.
select ucase(first_name) as Worker_name from worker; 
select UPPER(first_name) as Worker_name from worker;

-- Q-3. Write an SQL query to fetch unique values of DEPARTMENT from Worker table.
select DISTINCT department from worker;
-- H.W how to write same query using group by clause kyoki group by mae ager hum aggregation function ka use na kare tho vo ditinct ki tarah behave karta hai


-- Q-4. Write an SQL query to print the first three characters of  FIRST_NAME from Worker table.
-- matlab kuch substring jesa karna hai
select substring(first_name,1,3) from worker;  -- substring(string,starting_point, kitna character count (size) chiye);

-- Q-5. Write an SQL query to find the position of the alphabet (‘b’) in the first name column ‘Amitabh’ from Worker table.
select INSTR(first_name,'b') from worker WHERE first_name = 'Amitabh' ;  -- sql mae index 1 sae hi start hota hai 0 sae nahi
-- INSTR means in string is used to find something inside string

-- Q-6. Write an SQL query to print the FIRST_NAME from Worker table after removing white spaces from the right side.
select RTRIM(first_name) from worker;
-- RTRIM is used to trim from right side ie.removing white spaces
      
-- Q-7. Write an SQL query to print the DEPARTMENT from Worker table after removing white spaces from the left side.
select ltrim(Department) from worker;
-- LTRIM is used to trim from left side ie.removing white spaces

-- Q-8. Write an SQL query that fetches the unique values of DEPARTMENT from Worker table and prints its length.
select distinct department , length(Department) from worker; 

-- Q-9. Write an SQL query to print the FIRST_NAME from Worker table after replacing ‘a’ with ‘A’.
select replace(first_name, 'a' , 'A') from worker;  -- replace(kisme replace karna hai, kya replace karna hai, kissae replace karna hai)  

-- Q-10. Write an SQL query to print the FIRST_NAME and LAST_NAME from Worker table into a single column COMPLETE_NAME.
-- A space char should separate them.     
select concat(first_name , ' ', last_name) AS complete_name from worker ;  -- concat () kae ander hum kitne bhi chije dal sakte 
-- ager alias nahi kiya tho jo concat kae ander likha hai vo ki colm name aa jata hai acchi practice hai alias karo

-- Q-11. Write an SQL query to print all Worker details from the Worker table order by FIRST_NAME Ascending.
select * from worker order by first_name;

-- Q-12. Write an SQL query to print all Worker details from the Worker table order by 
-- FIRST_NAME Ascending and DEPARTMENT Descending.
select * from worker order by first_name ASC, department DESC;

-- Q-13. Write an SQL query to print details for Workers with the first name as “Vipul” and “Satish” from Worker table.
select * from worker WHERE first_name = 'Vipul' OR 'Satish'; -- humey list deni hai tho OR ka use nahi karenge kyoki OR srf ek hi value dega
select * from worker WHERE first_name IN ('Vipul','Satish') ; -- IN ka use karenge kyoki in list dega
 
-- Q-14. Write an SQL query to print details of workers excluding first names, “Vipul” and “Satish” from Worker table. 
select * from worker WHERE first_name NOT IN ('Vipul','Satish') ;

-- Q-15. Write an SQL query to print details of Workers with DEPARTMENT name as “Admin*”.
select * from worker where department ='Admin';
select * from worker where department like 'Admin%';

-- Q-16. Write an SQL query to print details of the Workers whose FIRST_NAME contains ‘a’.
select * from worker where first_name like '%a%';  -- jab wildcard ka use karte hai tho like likhna hota hai
 
-- Q-17. Write an SQL query to print details of the Workers whose FIRST_NAME ends with ‘a’.
select * from worker where first_name like '%a';

-- Q-18. Write an SQL query to print details of the Workers whose FIRST_NAME ends with ‘h’ and contains six alphabets.
select * from worker where first_name like '%h' and length(first_name) = 6;
select * from worker where first_name like '_____h';

-- 19. Write an SQL query to print details of the Workers whose SALARY lies between 100000 and 500000.
select * from worker  where salary > 100000 AND salary < 500000;  -- if we want exclusive result
select * from worker where salary between 100000 AND 500000;  -- if we want inclusive result 

-- Q-20. Write an SQL query to print details of the Workers who have joined in Feb’2014.
select * from worker where YEAR(joining_date) = 2014 AND MONTH(joining_date) = 02;

-- Q-21. Write an SQL query to fetch the count of employees working in the department ‘Admin’.
select department, count(*) from worker where department = 'Admin';  -- humney group by ka use es liye nahi kiya kyoki humey srf ek department ka count chiyea 

-- Q-22. Write an SQL query to fetch worker full names with salaries >= 50000 and <= 100000.
select concat(first_name ,' ',last_name) as full_name from worker  where salary >= 50000 and salary <=100000;  --  we can write also 
select concat(first_name ,' ',last_name) as full_name from worker  where salary between 50000 AND 100000;  -- like this also
 
-- Q-23. Write an SQL query to fetch the no. of workers for each department in the descending order.
select department , count(worker_id) as no_of_worker from worker group by department;     

-- Q-24. Write an SQL query to print details of the Workers who are also Managers.
select w.* from worker as w inner join title as t on w.worker_id = t.worker_ref_id where worker_title = 'manager';

-- Q-25. Write an SQL query to fetch number (more than 1) of same titles in the ORG of different types.
select worker_title, count(*)  as count from  title group by worker_title having count>1;  -- jab bhi group by mae condition lagani hoti hai tho having ka use karte hai

-- Q-26. Write an SQL query to show only odd rows from a table.
select * from worker where mod(Worker_id , 2) != 0;   -- mod(kis ka mod karna hai , kissae mod karna hai) 
select * from worker where mod (worker_id , 2) <> 0; -- <> this sign also work as not equal 

-- Q-27. Write an SQL query to show only even rows from a table. 
select * from worker where mod (worker_id , 2) =0;

-- Q-28. Write an SQL query to clone a new table from another table.
CREATE TABLE worker_clone LIKE worker;
select * from worker_clone;  -- sare attributes copy ho gaye ha but data nahi hai abhi es mae 
INSERT INTO worker_clone select * from worker; -- worker table jesa sub data aajayega 
 
-- Q-29. Write an SQL query to fetch intersecting records of two tables.
select worker.* from worker INNER JOIN worker_clone using (worker_id);  -- worker aur worker_clone ka intersection data aajayega yaha tho sub hi kuch aajayega kyoki dono mae same hi data pada hai 

-- Q-30. Write an SQL query to show records from one table that another table does not have.
-- MINUS
select * from worker left join worker_clone using (worker_id) where worker_clone.worker_id is null; 

-- Q-31. Write an SQL query to show the current date and time.
-- DUAL
select curdate();
select now();

-- Q-32. Write an SQL query to show the top n (say 5) records of a table order by descending salary.
select * from worker order by salary desc LIMIT 5; -- pheli 5 entry chiye tho limit 5 likha
  
-- Q-33. Write an SQL query to determine the nth (say n=5) highest salary from a table.
select * from worker order by salary desc LIMIT 4,1; -- 5th entry chiye tho limit 5-1=4 aur 4,1 ,matlab 4 entry kae baad 1 entry hai vo doo 4 is like offset
select * from worker order by salary desc LIMIT 5,1; -- ager 6th highest salary chiye tho easa likhenge
  
-- Q-34. Write an SQL query to determine the 5th highest salary without using LIMIT keyword.
-- yaha humey corelated subquery likhna hogi
select salary from worker w1
where 4 = (
select COUNT(DISTINCT(w2.salary))
from worker w2                      
where w2.salary >= w1.salary
); 

-- Q-35. Write an SQL query to fetch the list of employees with the same salary.
select  w1.* from worker w1, worker w2 where w1.salary = w2.salary and w1.worker_id != w2.worker_id;  -- repeted information nahi chiye esliye w1.* likha 

-- Q-36. Write an SQL query to show the second highest salary from a table using sub-query.
select max(salary) from worker
where salary not in (select max(salary) from worker); 

-- Q-37. Write an SQL query to show one row twice in results from a table.
select * from worker
union all
select * from worker;  -- ess sae order mae nahi aayega per double aayega

select * from worker
union all
select * from worker order by worker_id;  -- ess sae double aayega aur order mae bhi aayega
 
-- Q-38. Write an SQL query to list worker_id who does not get bonus.
select worker_id from worker where worker_id not in (select worker_ref_id from bonus);

-- Q-39. Write an SQL query to fetch the first 50% records from a table.
select * from worker where worker_id  <= (select count(worker_id)/2 from worker);

-- Q-40. Write an SQL query to fetch the departments that have less than 4 people in it.
select department, count(department) as deptCount from worker group by department having deptCount < 4; 

-- Q-41. Write an SQL query to show all departments along with the number of people in there.
select department, count(department) as deptCount from worker group by department;

-- Q-42. Write an SQL query to show the last record from a table.
select * from worker where worker_id = (select max(worker_id) from worker);

-- Q-43. Write an SQL query to fetch the first row of a table.
select * from worker where worker_id = (select min(worker_id) from worker);

-- Q-44. Write an SQL query to fetch the last five records from a table.
(select * from worker order by worker_id desc LIMIT 5) order by worker_id;

-- Q-45. Write an SQL query to print the name of employees having the highest salary in each department.
select w.department , w.first_name, w.salary from 
(select max(salary) as maxsal, department from worker group by department) temp
inner join worker w on temp.department = w.department and temp.maxsal = w.salary;

-- Q-46. Write an SQL query to fetch three max salaries from a table using co-related subquery
-- DRY RUN AFTER REVISING THE CORELATED SUBQUERY CONCEPT FROM LEC-9.
select distinct salary from worker w1
where 3>= (select count(distinct salary) from worker w2 where w1.salary <= w2.salary) order by w1.salary desc;

-- same using limit keyword
select distinct salary from worker order by salary desc limit 3;

-- Q-47. Write an SQL query to fetch three min salaries from a table using co-related subquery
select distinct salary from worker w1
where 3>= (select count(distinct salary) from worker w2 where w1.salary >= w2.salary) order by w1.salary desc;

-- Q-48. Write an SQL query to fetch nth max salaries from a table.   -- generalize karne kae liye 
select distinct salary from worker w1
where n>= (select count(distinct salary) from worker w2 where w1.salary <= w2.salary) order by w1.salary desc;

-- Q-49. Write an SQL query to fetch departments along with the total salaries paid for each of them.
select department ,sum(salary) as depsal from worker group by department order by depsal desc;

-- Q-50. Write an SQL query to fetch the names of workers who earn the highest salary.
select  first_name, salary from worker where salary = (select max(Salary) from worker); 

-- corelated subquery very imp 