use intro_sql

create table emp_info(
firstName varchar(50),
lastName varchar(50),
id int not null,
age int,
city varchar(50),
state varchar(30),
PRIMARY KEY(id)
);
select * from emp_info
insert into emp_info(firstName, lastName, id, age, city, state)
values 
('John', 'Jones', 99980, 45, 'Payson', 'Arizona'),
('Mary', 'Jones', 99982, 25, 'Payson', 'Arizona'),
('Eric', 'Edwards', 88232, 32, 'San Diego', 'California'),
('Marry Ann', 'Edwards', 88233, 32, 'Phoenix', 'Arizona'),
('Ginger', 'Howell', 98002, 42, 'Cottonwood', 'Arizona'),
('Sebastian', 'Smith', 92001, 23, 'Gila Bend', 'Arizona'),
('Gus', 'Gray', 22322, 35, 'Bagdad', 'Arizona'),
('Mary Ann', 'May', 32326, 52, 'Tucson', 'Arizona');

select * from emp_info ORDER BY NULL;
show tables
-- we can choose columns as well to be shown.
select id, firstName, age from emp_info

select count(*) as Record_count from emp_info

-- 	FILTERING: 
select * from emp_info where age > 30;
select * from emp_info where age < 30;

select * from emp_info where age > 30 and age < 45;
select * from emp_info where age between 20 and 30;

-- selecting employees whose name starts with 'e'
select * from emp_info where firstName like 'G%';

-- selecting empolyees whose last name ends with 's'
select * from emp_info where lastName like '%s';

select * from emp_info where age in (18, 32, 25);
select * from emp_info where state like '%cal%';


