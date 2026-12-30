#Creating Schema/database

create schema if not exists sales;
create schema if not exists employees;
create database xbox;
create schema if not exists xbox;
create database lb15thApril;

#loading the database/schema
use sales;

# creating the tables

CREATE TABLE department (
    DeptID CHAR(5),
    Name TEXT,
    PRIMARY KEY (DeptID)
);

CREATE TABLE Manager (
    ManagerID CHAR(5),
    Name TEXT,
    PRIMARY KEY (ManagerID)
);

CREATE TABLE employees (
    EID INT NOT NULL AUTO_INCREMENT,
    Name TEXT,
    Age INT,
    joining_date DATE,
    DeptID CHAR(5),
    ManagerID CHAR(5),
    EmailID varchar(50),
    PRIMARY KEY(EID),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID) ON DELETE CASCADE,
    FOREIGN KEY (ManagerID) REFERENCES Manager(ManagerID) ON DELETE CASCADE,
    UNIQUE KEY (EmailID)
);

drop table employees;

drop table department;

drop table Manager; 

alter table employees
drop FOREIGN KEY employees_ibfk_1;

# to drop unique key
alter table employees
drop index EmailID;

select * from employees;

/* This sql file is 
   just for	testing 
   purpos. */
   
  
select * from employees;

select emp_no,
       first_name,
       gender
from employees;


select emp_no,
       first_name,
       gender
from employees
where gender = "M";


SELECT * from employees
where gender = "M";  
   
select * from employees
where first_name = "Parto" or first_name = "Simmel";

select * from employees
where first_name in ("Parto","Simmel");

select * from employees
where first_name like "Ge%";

select * from employees
where first_name like "%n";

select * from employees
where first_name like "%nn%"; 

select * from employees
where first_name like "%Ge";

select * from employees
where first_name like "%G_e";
   
select * from employees
where first_name like "_ar%";

select * from employees
where first_name like "G%e";

select distinct gender 
from employees;

select count(distinct gender) 
from employees;

select min(birth_date) from employees;

select * from employees
where birth_date>(select * from employees
where birth_date>(select * from employees order by birth_date desc limit 1)
order by birth_date desc
limit 1);

select * from employees
where birth_date> min(birth_date)
order by birth_date desc



