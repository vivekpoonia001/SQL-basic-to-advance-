-- CREATE TABLE Employees1
-- (
--     EmployeeID INT PRIMARY KEY,
--     EmployeeName VARCHAR(50),
--     Department VARCHAR(30),
--     Salary INT,
--     ManagerID INT
-- -- );
-- INSERT INTO Employees1 VALUES
-- (1,'Rahul','Management',120000,NULL),
-- (2,'Aman','HR',70000,1),
-- (3,'Priya','IT',80000,1),
-- (4,'Neha','Finance',90000,1),
-- (5,'Karan','IT',60000,3),
-- (6,'Simran','IT',65000,3),
-- (7,'Rohit','HR',55000,2),
-- (8,'Anjali','Finance',70000,4);
-- select * from employees1;
-- with recursive name_1 as (
--     select 1 as numb 
--     union all 
--     select numb+1 from name_1 where numb<10
-- )
-- select * from name_1
-- with recursive titles as (
--     select EmployeeName , EmployeeID, Salary,
--     1 as level from employees1 
--     where ManagerID is null
--     union all 
--     select e.EmployeeName , e.EmployeeId, e.Salary, eh.level+1
--     from employees1 e
--     join titles eh on e.ManagerID = eh.EmployeeID
-- )
-- select * from titles
-- create view emp_details as
-- select EmployeeID , EmployeeName , Salary 
-- from employees1;
-- select * from emp_details;
-- create view emp_det as 
-- SELECT  EmployeeID , EmployeeName , Salary , department
-- from employees1 
-- where department = 'HR';
-- select * from emp_det;
-- create or Replace view emp_det as 
-- select EmployeeID , EmployeeName , Salary 
-- from employees1
-- where department = 'IT';
-- select * from emp_det;


-- Procedures 
-- create procedure ash_s 
-- @dept varchar(20)
-- as
-- begin 
-- select * from employees1 
-- end;
-- call ash_s;
-- indexss 
-- create index indeid 
-- on employees1(EmployeeName);
-- select * from employees1 
-- where EmployeeName  ='Rahul';
create index bth 
on employees1(Department , Salary);
select * from employees1
where Department = 'IT'
and Salary >50000;