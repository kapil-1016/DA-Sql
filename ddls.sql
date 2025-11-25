use intro_sql

select * from students

create table dep(
depid int not null,
depname varchar(25),
depadd varchar(50),
PRIMARY KEY(depid)
)
drop table dep
select * from dep
 
create table emp(
empid int not null, 
empname varchar(25),
empadd varchar(50),
depid int,
PRIMARY KEY(empid),
FOREIGN KEY (depid) REFERENCES dep(depid)
)

select * from emp

create table employees(
emp_name varchar(30),
emp_id  int not null,
manager_name varchar(30),
division int,
PRIMARY KEY(emp_id)
)
select * from employees
show tables
-- droping a database:
drop database mycompany
show databases