--  views -> virtual table jitna dikhana hai utna hi dikhayenge hum view sae original table mae koi manipulation nahi kar sakte
use tech_company; 

select * from employee; -- ye hai hamera employee table original wala jo memory kae ander save hai

-- Creating a view
CREATE VIEW custom_view as select fname, age from employee;
-- viewing from view   
select * from custom_view;
 
 -- Alter commands in view
 ALTER view custom_view AS select fname, lname, age FROM employee;
 
 -- if we want to delete the view
 drop view if exists custom_view;

