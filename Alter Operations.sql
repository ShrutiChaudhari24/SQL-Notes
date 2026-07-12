USE temp;

CREATE TABLE Account (
  id integer primary key ,
  name varchar(255) UNIQUE,
  balance INT ,
  loan_intrest INT NOT NULL DEFAULT 0,
  CONSTRAINT acc_balance_chk CHECK (balance > 1000)
);

-- ALTER 
-- If we want to add new column saving_intrest_rate in the existing table Accout
ALTER TABLE Account ADD saving_intrest_rate FLOAT NOT NULL DEFAULT 0;
select* FROM account;

-- Modify
-- If we wnat to modify any attribute datatype of account table
-- if we want to change datatype of saving_intrest_rate from float to double
ALTER table account MODIFY saving_intrest_rate Double NOT NULL DEFAULT 0; 

DESC account;  -- this DESC is used to describe the datatype , key, weather it iis null or not etc

-- CHANGE CLOUMN 
-- > USE TO RENAME COLUMN NAME
-- saving_intrest_rate ka name change ho kae saving_intrest ho jayega aur uss ka new datatype FLOAT NOT NULL DEFAULT 0 ho jayega
ALTER TABLE account CHANGE COLUMN saving_intrest_rate saving_intrest FLOAT NOT NULL DEFAULT 0;
 
 -- DROP COLUMN
 -- if we want to drop the column saving_intrest
 ALTER TABLE account DROP COLUMN saving_intrest ;
 
-- RENAME  
-- if we wnat to rename the table name from account to account_details
ALTER TABLE account RENAME TO account_details; 
