Use temp;
-- create is DDL 
CREATE  TABLE Customer (
id integer PRIMARY KEY,
cname varchar(225),
Address varchar(225),
Gender char(2),
City varchar(225),
Pincode integer 
);    

select * from customer;

-- INSERT
INSERT INTO customer (id, cname, Address, Gender, City, Pincode )
VALUES (151, 'Ram Kumar', 'Dilbagh Nagar', 'M', 'Jalandhar', '144002');

INSERT INTO Customer 
values (1251, 'Ram Kumar', 'Dilbagh Nagar', 'M', 'Jalandhar', '144002'),
       (1300, 'Shyam Singh', 'Ludhiana H.O', 'M', 'Ludhiana', '141001'),
       (245, 'Neelabh Shukla', 'Ashok Nagar', 'M', 'Jalandhar', '144003'),
       (210, 'Barkha Singh', 'Dilbagh Nagar', 'F', 'Jalandhar', '144002'),
       (500, 'Rohan Arora', 'Ludhiana H.O', 'M', 'Ludhiana', '141001');

INSERT INTO Customer 
values (11, 'Ram Kumar', 'Dilbagh Nagar', 'M', 'Jalandhar', '144002');

INSERT INTO customer (id, cname )
VALUES (15, 'BOB');

-- UPDATE
-- jo already present data hai uss ko update karna ho tho
UPDATE  customer SET Address = 'Mumbai', Gender ='M' WHERE id = 15;

-- update multiple rows
-- suppose humey sare customer ka pin code badal na hai aur same value dena hai 110000  yaha WHERE ka use nahi karenge
SET SQL_SAFE_UPDATES  = 1;-- tho uss kae liye humey ek command chalani pedegi
UPDATE customer SET Pincode = 1100000;   -- per ye error dae raha hai ki you are usig safe mode and you tried to update a table without where that uses ye sql mae in built hota hai jis sae koi unauthorize manipulate na kar sake  
UPDATE customer SET Pincode = Pincode+1;

-- DELETE 
DELETE FROM customer WHERE  id = 11;
-- if we want to delete whole table entries matlab table nahi bas rows delete karna hai ,bas WHERE mat dena
DELETE FROM customer;  

INSERT INTO order_details
VALUES (15,'2019-03-11', 245);
SELECT * FROM order_details;
DELETE FROM customer WHERE id = 15;

-- REPLACE
-- Act like Replacement jab data pada hoya hai already
REPLACE INTO customer (id, City) 
Values (1251, 'Colony');

-- Act like insert jab data nahi pada hoya
REPLACE INTO customer (id,City)
values (134,'Khamgaon');         --  generally this syntax is used 
 
REPLACE INTO customer SET id = 1300, cname = 'Mac', City = 'Shegaon'; --  generally this syntax is used 

-- this syntax generally does not use
REPLACE INTO customer (id, cname , City)
  SELECT id, cname, City
  FROM customer WHERE id = 500;
