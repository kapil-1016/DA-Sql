-- Data Manipulation Language (DML's)

use intro_sql
-- insert: this statements helps to add row of data into a table.
show tables

create table my_emps(
emp_name varchar(30),
emp_role varchar(30),
age int,
salary int
);

select * from my_emps;

INSERT into my_emps(emp_name, emp_role, age, salary)
values
('Posty Weber', 'Secretary', 28, 19500.00),
('Dirk Smith', 'Programmer', 45, 75020.00),
('Posty Weber', 'Programmer', 32, 45300.00);

INSERT INTO my_emps(emp_name, emp_role, age, salary)
values
('Krishna Kapil', 'DA', 22, 65000.00),
('Manish Malik', 'WebDev', 22, 45000.00),
('Nakul Jain', 'AiMlEng', 22, 60000.00),
('Rahul Rajput', 'Trainer', 26, 150000.00),
('Ashok Chitkara', 'Pro Chancellor', 60, 80000000);

select * from my_emps;

select * from my_emps where salary > 50000;
select emp_name, age from my_emps where age > 30;

select emp_name, salary, emp_role from my_emps where emp_role = 'Programmer';

select * from my_emps where age < 30; 
select * from my_emps where emp_name like '%ith';

-- UPDATE
-- UPDATE 'TABLE NAME' SET 'COLUMN NAME' = ' ' WHERE FILTER

UPDATE my_emps SET emp_role = 'Sr. DA' WHERE emp_name = 'Krishna Kapil';

-- after 4 years Mr. Rahul got promoted he is now a senior trainer with salary 2 lakshs.
update my_emps set age = 30,  emp_role ='Sr. Trainer', salary = 200000 
where 
emp_name = 'Rahul Rajput';

-- Dirk Smith's birthday is today so, updating his age by +1.
update my_emps set age = age + 1 where emp_name = 'Dirk Smith';

-- all secretaries are now called as 'administrative assistant'.
update my_emps set emp_role = 'Admin Assistant' where emp_role = 'Secretary';

-- all programmers are promotted to programmer 2
update my_emps set emp_role = 'Programmer 2' where emp_role = 'Programmer';

-- all programmers2 are promotted to programmer 3
update my_emps set emp_role = 'Programmer 3' where emp_role = 'Programmer 2';


-- DELET
delete from my_emps 
where emp_role in ('Admin Assitant' , 'Pro Chancellor');

select * from my_emps;

-- deleting table will delete the records only but, table will exist.alter

delete from my_emps;
show tables;