-- primary key  --> Not null , unique ,only one primary key attribute per table
CREATE  TABLE Customer (
id integer PRIMARY KEY,
cname varchar(225),
Address varchar(225),
Gender char(2),
City varchar(225),
Pincode integer 
);     -- we can also create primary key like this primary key (id)

INSERT INTO Customer 
values (1251, 'Ram Kumar', 'Dilbagh Nagar', 'M', 'Jalandhar', '144002'),
       (1300, 'Shyam Singh', 'Ludhiana H.O', 'M', 'Ludhiana', '141001'),
       (245, 'Neelabh Shukla', 'Ashok Nagar', 'M', 'Jalandhar', '144003'),
       (210, 'Barkha Singh', 'Dilbagh Nagar', 'F', 'Jalandhar', '144002'),
       (500, 'Rohan Arora', 'Ludhiana H.O', 'M', 'Ludhiana', '141001');
       
INSERT INTO Customer 
values (1251, 'Ram Kumar', 'Dilbagh Nagar', 'M', 'Jalandhar', Null);

-- Foreign key --> primary key of other table 
CREATE TABLE Order_details (
Order_id integer primary key,
delivery_date DATE,
cust_id INT,
FOREIGN KEY (cust_id) references Customer(id)
);

INSERT INTO Order_details
values (1, '29-03-11', 245);

-- unique key and check key 
CREATE TABLE Account (
  id integer primary key ,
  name varchar(255) UNIQUE,
  balance INT ,
  loan_intrest INT NOT NULL DEFAULT 0,
  CONSTRAINT acc_balance_chk CHECK (balance > 1000)
);

INSERT INTO Account (id , name , balance)
values (1, 'Abc',10000);

--  it gives error as duplicate entry 'Abc' for key  'account.name'  kyoki name unique tha
INSERT INTO Account (id , name , balance)
values (2, 'Abc',10000);

-- it gives error as Check constraint 'acc_balance_chk' is voilated kyoki balance greater than 1000 hona   
INSERT INTO Account (id , name , balance)
values (2, 'XYZ',100);

-- Default  
INSERT INTO Account (id, name, balance,loan_intrest)
values (1,'A',5000),
       (2,'B',6000);
select * from account;
