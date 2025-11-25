-- dual tables
-- order by 
-- group by 
-- having
-- replace vs insert
-- join without using 'join' keyword

CREATE DATABASE sqlXtra;
use sqlXtra;
show tables;
--              				  DUAL TABLES
/* can we use select keyword without using 'from' clause?
	yes, with the help of dual tables.
    dual tables are the dummy tables created by MySql, help users to do certain obvious actions without 
   refering user defined tables.
   eg-> select 55+11        */
select 55 +11;
select now();
select	ucase('krishna');
select lcase('KRISHna');

/* 
"DUAL is a special one-row, one-column table in Oracle used when a SELECT query does not need data 
from a real table. It helps execute expressions, system functions like SYSDATE, or get sequence values. 
Other databases like MySQL or PostgreSQL do not need DUAL because they allow SELECT statements without 
a FROM clause. But Oracle requires a table in a SELECT query, so DUAL is used as a dummy placeholder."
*/


--   								 ORDER BY
/* 
"ORDER BY is used to sort the result set in ascending (ASC) or descending (DESC) order based on one or 
multiple columns or expressions."
*/
use intro_sql;
show tables;
select * from students;

-- by default it sorts in ascending order.
select * from students order by age;
select * from students order by age asc;
select * from students order by age desc;

select distinct gender from students;
select distinct location from students;

-- 								DATA GROUPING
/* 
GROUP BY is used to group rows that have the same values in one or more columns.
After grouping, you usually apply aggregate functions like sum, product, min, max, avg.
*/
select * from emp_info;
select distinct city from emp_info;

select state from emp_info group by state;
-- in mysql group by is as same as distinct without aggregate function.

select state, count(state) from emp_info group by state;

select location, avg(age) from students group by location;


-- 										HAVING 
-- similar to where, group by is must for using having keyword.
-- its is used to filter group data inside a table according to group by sampling.
-- where filters the whole table.
select location, avg(age) from students group by location having avg(age) <= 20;
use intro_sql;

-- 											REPLACE
-- if data is present then replace, if not then replace will work as insert. 	
-- replave vs update 
/* 
UPDATE → Change only the necessary columns.
REPLACE → Throw the old row out and create a brand new one.
*/







