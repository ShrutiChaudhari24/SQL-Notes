USE tech_company;

-- SUB QUERIES

-- WHERE clause same table
-- employees with age > 30
select * from employee where age in (select age from employee where age > 30);

-- where clause different table 
-- emp details working in more than 1 project
select * from employee where id in (
select emp_id from project group by emp_id having count(emp_id) > 1
);   

-- single value subquery
-- emp details having age > avg(age)
select * from employee where age > (select avg(age) from employee);  

-- FROM clause --> derived tables
-- select max age person whose first name has 'a'
select max(age) from (select * from Employee where fname like '%a%') AS temp;

-- Corelated subquery
-- find 3rd oldest employee
-- loop ki tarah chal rahi hai ye
SELECT *
FROM Employee e1
WHERE 3 = (
SELECT COUNT(e2.age)
FROM Employee e2
WHERE e2.age >= e1.age
);
   