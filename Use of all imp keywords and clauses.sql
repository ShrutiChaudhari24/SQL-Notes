SELECT * FROM worker;

SELECT SALARY FROM worker;

SELECT FIRST_NAME, SALARY FROM worker;

-- Order of executi is from right to left matlab phele from execute hoga fir select

-- Qu) Can we use use SELECT keyword without using FROM keyword
-- ans :-- yes, using dual  tables
-- Dual tables are dummy tables created by mysql ,help to do certain obevious actions without refering to user defined tables
-- examples are given as below:- 
SELECT 55+11;
SELECT now();   -- this gives the current date and time ie Timestamp
SELECT ucase('shruti');   -- Give in upper case 
SELECT lcase('CHESS');   -- Give in lower case

-- WHERE Clause  := we can apply certain condition using where caluse
SELECT * FROM worker;   -- ess sae sare worker aa jayenge
-- ager humey chiyea ki easae konsae worker hai jin ki salary 80000 sae jyada hai
SELECT * FROM worker WHERE SALARY > 80000; 
-- ager humey vo log chiyea jo HR mae kam karte hai
SELECT * FROM worker WHERE DEPARTMENT= 'HR'; 

-- BETWEEN Clause := we have to set certain limit eg= SELECT * FROM STUDENT WHERE age BETWEEN 0 AND 100;
-- IF we want to find which workers have salary from 80000 to 300000
SELECT * FROM worker WHERE SALARY BETWEEN 80000 AND 300000;       -- Ess sae vo workers bhi aagenge jin ki salary 80000 aur 300000 hai because vo inclusive hai

-- IN Clause := bhot sari OR conditions ko reduce karne kae liye use karte hai
SELECT * FROM worker WHERE DEPARTMENT = 'HR' OR DEPARTMENT= 'ADMIN' ; 
SELECT * FROM worker WHERE DEPARTMENT = 'HR' OR DEPARTMENT= 'ADMIN' OR DEPARTMENT= 'Account'; 
-- eg := if we want the workers which work in HR and ADMIN departmant
SELECT * FROM  worker WHERE DEPARTMENT IN ('HR','ADMIN'); -- this is preffered to write instead of writing multiple write operations

-- AND := BOTH CONDITIONS MUST HAVE TO BE TRUE / OR := ANY ONE CONDITION HAVE TO BE TRUE / NOT := IF WE HAVE TO SHOW THOSE ENTRIES WHICH DOES NOT CONTAIN SPECIFIC CONDITION
-- AND / OR already seen above,
--  eg of NOT is given as below
-- if we want to show those employess which are not in HR and Admin department
SELECT * FROM worker WHERE DEPARTMENT NOT IN ('HR','admin');  

-- NULL Clause := if we want to check weather our which entry is null 
SELECT * FROM worker WHERE LAST_NAME IS NULL;

-- pattern searching / Wildcard (% and _ )
--  eg =: '% pa %'  := easae worker kae name doo jin kae name mae pa aata ho % matlab any number of character matlab aagae bhi kitne bhi characters ho sakte hai aur piche bhi kitne bhi character ho sakte hai
--  eg =: '_pa_'  := srf ek character aagae aa sakta hai aur ek hi piche aa sakta hai
SELECT * FROM worker WHERE FIRST_NAME LIKE '%I%';   -- LIKE is also a keyword 
SELECT * FROM worker WHERE FIRST_NAME LIKE '_I%';

-- ORDER BY Clause := Sorting using order by clause matlab humey data tho chiyea workers ka but es tarah chiyea ki un ki salary kae order mae
SELECT * FROM worker ORDER BY SALARY;   -- By default ye sorting increasing order mae karega (ascending order mae )
-- but ager humey ager sorting descending order (decreasing order ) mae karna ho tho
SELECT * FROM worker ORDER BY SALARY DESC; 


-- DISTINCT Keyword 
SELECT * FROM worker; -- Gives all employee information
SELECT DEPARTMENT FROM worker;
SELECT DISTINCT DEPARTMENT FROM worker;

-- GROUP BY
SELECT DEPARTMENT FROM worker GROUP BY DEPARTMENT; 
-- GROUP BY ka ye nomenclature hai hi jo list cloumn ka name hum SELECT aur FROM kae bich likhte hai vo hi GROUP BY kae baad likhte hai 
-- ess ka output tho DISTINCT kae jesa aaya?  yes, kyoki hum nae koi aggregation function use nahi kiya jaab hum koi aggregation function use nahi karte tho output DISTINCT kae jesa hi aata hai

-- If we use GROUP BY Clause with aggergation function 
-- aggregation function --> COUNT(),SUM(),MIN(),MAX(),AVG()
-- 1)  COUNT (*) / COUNT()
SELECT DEPARTMENT, COUNT(*) FROM worker GROUP BY DEPARTMENT;   -- COUNT(*) sae pata chal jayega ki kiskae kitne employees hai
SELECT DEPARTMENT, COUNT(DEPARTMENT) FROM worker GROUP BY DEPARTMENT; -- better practice

-- 2) AVG   Qu) Find average salary per department
SELECT DEPARTMENT, AVG(SALARY) FROM worker GROUP BY DEPARTMENT;

-- 3) MIN   Qu) Find minimum salary per department
SELECT DEPARTMENT, MIN(SALARY) FROM worker GROUP BY DEPARTMENT;

-- 4) MAX   Qu) Find maximum salary per department
SELECT DEPARTMENT, MAX(SALARY) FROM worker GROUP BY DEPARTMENT;

-- 5) SUM   Qu) Find total sum of salary per department
SELECT DEPARTMENT, SUM(SALARY) FROM worker GROUP BY DEPARTMENT;

-- Group by with HAVING Clause
SELECT DEPARTMENT, COUNT(DEPARTMENT) FROM worker GROUP BY DEPARTMENT HAVING COUNT(DEPARTMENT) > 2;
  


   