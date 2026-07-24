-- select * from produ_ct;
-- with rate as(
--     select  productname, price, row_number() over(order by price desc)
--     as rm
--     from produ_ct
--     limit 1 offset 1

-- )

-- with catgroup as (
--     select productname , price , row_number() over(partition by categoryid order by price desc  )
--  as rr 
-- from produ_ct
-- )
-- select * from catgroup
-- where rr = 1;
-- create table vvk (
--     emp_id int,
--     employee_name varchar(20),
--     department varchar(30),
--     salary int
-- );
-- insert into vvk(emp_id, employee_name, department, salary)
-- values(1, 'Vivek ', 'IT', 500000),
-- (2, 'Rahu ', 'IT', 45000),
-- (3, 'Amit', 'IT', 543546),
-- (4, 'Neha ', 'Sales', 5000050),
-- (5, 'Muskan ', 'HR', 5000200);
-- select * from vvk;

-- with enrm as (
--     SELECT * from vvk
--     where salary>50000
-- )
-- select * from enrm

-- drop table vvk
-- select * from vvk

-- create table vvk (
--     emp_id int,
--     employee_name varchar(20),
--     department varchar(30),
--     salary int
-- -- );
-- insert into vvk(emp_id, employee_name, department, salary)
-- values(1, 'Vivek ', 'IT', 500000),
-- (2, 'Rahu ', 'IT', 45000),
-- (3, 'Amit', 'IT', 543546),
-- (4, 'Neha ', 'Sales', 5000050),
-- (5, 'Muskan ', 'HR', 5000200);
-- select * from vvk;
--  with enrm as (
--     SELECT * from vvk
--     where salary>50000
-- )
-- select * from enrm
-- with emp_dept as 
-- (
--     select employee_name, salary , department
--     from vvk
--     where department = 'IT'
-- )
-- select * from emp_dept

-- with anual_sal
-- as (
--     select employee_name , salary as monthly_salary, salary*12 as yearly_salary
--     from vvk
-- )
-- select * from anual_sal
-- with ech_dept
-- as (
--     select  department , sum(salary)as total_salary
--     from vvk 
--     group by department
-- )
-- select * from ech_dept

-- with avg_salr
-- as (
--     select  department , round(avg(salary),2)as avg_salary
--     from vvk 
--     group by department
-- )
-- select * from avg_salr

-- with ttl_sal
-- as (
--     select  department , sum(salary)as total_salary
--     from vvk 
--     group by department
--     having sum(salary) >120000
-- )
-- select * from ttl_sal
-- with rnk_emp
-- as (
--     select employee_name, salary , row_number() over(order by salary desc)
-- from vvk
-- )
-- select * from rnk_emp

-- with rnk_em
-- as (
--     select employee_name, salary , row_number() over(order by salary desc)
-- from vvk
-- limit 3
-- )
-- select * from rnk_em

-- with rnk_e
-- as (
--     select employee_name, salary , dense_rank() over(order by salary desc)
-- from vvk
-- limit 1 offset 1
-- )
-- select * from rnk_e

-- with totl_dep as (
--     select department , sum(salary) as total_salary
--     from vvk 
--     group by department
-- ),
-- avg_deptm as (
--     select department , total_salary, total_salary -select (avg(total_salary))
--     from totl_dep as diff_from_Avg
-- from vvk 
-- )
-- join totl_dep p 
-- on avg_deptm m m.department = p.department
-- from totl_dep

-- CREATE TABLE msk (
--     emp_id INT,
--     employee_name VARCHAR(50),
--     department VARCHAR(30),
--     city VARCHAR(30),
--     monthly_salary DECIMAL(10,2)
-- );
-- insert into msk(emp_id, employee_name, department, city, monthly_salary)
-- values
-- (1, 'Vivek' ,'IT','delhi', 500000),
-- (2, 'Muskan' ,'HR','Hisar', 500000),
-- (3, 'Ashish' ,'Tech','Ropar', 300000),
-- (4, 'Manjot' ,'Sales','Ambala', 400000)
-- select * from msk
-- with bonuss as (
--     select emp_name , salary , 
-- )
-- drop table msk;
--  CREATE TABLE msk (
-- emp_id INT,
--  employee_name VARCHAR(50),
--  department VARCHAR(30),
--  city VARCHAR(30),
--  monthly_salary DECIMAL(10,2)
--  );
--  insert into msk(emp_id, employee_name, department, city, monthly_salary)
-- values
-- (1, 'Vivek' ,'IT','delhi', 500000),
-- (2, 'Muskan' ,'Soungi','Hisar', 500000),
-- (3, 'Ashish' ,'Tech','Ropar', 300000),
-- (4, 'Manjot' ,'Sales','Ambala', 400000)
-- select * from msk
-- with bonuss as (
--   select  employee_name , monthly_salary , monthly_salary*0.10 as bonus , monthly_salary+(monthly_salary*0.10) as total_salary
--     from msk 
-- )
-- select * from bonuss
-- with bel_avg as (
-- select avg(monthly_salary) as avg_salary
-- from msk 
-- )
-- select employee_name , monthly_salary
-- from msk
--  where monthly_salary< (select avg_salary
-- from bel_avg)

-- with dep as ( 
--     select department , sum(monthly_salary) as total_salary
--     from msk GROUP BY
--     department

-- )
-- select * from dep

-- with dpe as (
--     select  department , sum(monthly_salary) as total_salary 
--     from msk group by 
--     department
-- )
-- select *
-- from dpe
--  where total_salary>120000

-- with avg_sala as (
--     select department , round(avg(monthly_salary),2)
--     from msk
--     group by department
-- )
-- select * from avg_sala
with high_pay 
as (
    select department , max(monthly_salary) as highest_salary
    from msk
    group by department
)
select * from high_pay

with dp_avg 
as (
    select department , avg(monthly_salary)
    from msk 
    group by department 
), 
