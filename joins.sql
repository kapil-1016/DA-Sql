use join_sql;
show tables;
select * from Customers;
select * from Orders;
create table Orders(
orderId int not null, 
customerId int,
employeeId int, 
orderDate datetime,
shipperId int,
PRIMARY KEY(orderId)
);
INSERT INTO Orders
VALUES
(101, 1, 1, date_sub(sysdate(), INTERVAL 10 day), 1812),
(102, 2, 2, date_sub(sysdate(), interval 20 day), 1812),
(103, 3, 3, date_sub(sysdate(), interval 30 day), 1812),
(104, 4, 4, date_sub(sysdate(), interval 40 day), 1812),
(105, 5, 5, date_add(sysdate(), interval 10 day), 1812),
(106, 6, 6, date_add(sysdate(), interval 15 day), 1812);
insert into Orders values (107, 11, 7, date_add(sysdate(), interval 20 day), 1812); 
select * from Orders;
select * from customers;

-- LEFT JOIN
SELECT c.CustomerName, c.CustomerId, c.Country, o.orderId, o.orderDate
FROM Customers as c LEFT JOIN Orders as o
ON c.CustomerID = o.customerId;

-- Inner join
select c.CustomerName, c.CustomerId, c.Country, o.orderId, o.orderDate
from Customers as c INNER JOIN Orders as o
ON c.CustomerId = o.customerId;

-- Right join
select c.CustomerName, c.CustomerId, c.Country, o.orderId, o.orderDate
from Customers as c RIGHT JOIN Orders as o
ON c.CustomerId = o.customerId;


-- MySql doesn't support full or full outer join, so to do that -> left union right
SELECT c.CustomerName, c.CustomerId, c.Country, o.orderId, o.orderDate
FROM Customers as c LEFT JOIN Orders as o
ON c.CustomerID = o.customerId
UNION
select c.CustomerName, c.CustomerId, c.Country, o.orderId, o.orderDate
from Customers as c RIGHT JOIN Orders as o
ON c.CustomerId = o.customerId;


