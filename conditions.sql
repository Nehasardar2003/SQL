-- conditional function
-- if()
use hr;
show tables;
select *from employees;

select concat(first_name,' ',last_name) as full_name, salary,
if(salary>10000,'High salary','Low salary') as sal_cat
from employees;

select concat(first_name,' ',last_name) as full_name, commission_pct,
if(commission_pct>0.15,'High commission','Low commission') as comm_cat, department_id
from employees where department_id in(90,70,100);

select concat(first_name,' ',last_name) as full_name , hire_date,
if(year(hire_date)<1997, 'Veteran','Regular') as emp_cat
from employees ;

-- classify the emp from there jobid if the emp jobid is fi_mgr or pu_man 
select concat(first_name,' ',last_name) as full_name,employee_id,job_id,
if(job_id in('fi_mgr','pu_man'),'manager','employee')
from employees;

select concat(first_name,' ',last_name) as full_name,
if(length(first_name)>5,'long name','short name') as diff
from employees;

-- case
select concat(first_name,' ',last_name) as full_name, job_id,
case
	when job_id like 'FI_MRG%' then 'Finace Manager'
    when job_id like 'AD_PRES' then 'president'
    else 'other'
end as job_cat
from employees;

select concat(first_name,' ',last_name) as full_name, salary,
case
	when salary < 5000 then 'low salary'
    when salary > 5000 and salary<=10000 then 'Avg salary'
    when salary > 10000 then 'High salary'
    else 'other'
end as sal_cat
from employees;

-- ifnull()
select first_name,salary,commission_pct
from employees;

select order_id,customer_id, ship_region,
ifnull(ship_region,0) as ship_check
from orders;

select order_id,customer_id, shipped_date,
ifnull(shipped_date,'NA') as ship_check  -- handles the null value and change them to any thing you want to
from orders;

select customer_id, company_name,
coalesce(region,'NA') as region_check  -- handles the null value and change them to any thing you want to
from customers;

select first_name,last_name,
coalesce(home_phone,extension,'NO info') as no_info
from employees;

insert into employees value(1001,'Neha','Sardar','abc@gmail.com',null,current_date(),'IT',45000,0.15,100,90);

select customer_id,company_name,region,postal_code,
coalesce(region,postal_code,'NA') as region_check
from customers;

use hr;
select avg(salary) from employees;
select min(salary) from employees;
select max(salary) from employees;
select sum(salary) from employees;

select count(employee_id) no_emp,
min(salary) min_sal,
max(salary) max_sal,
sum(salary) sum_sal,
avg(salary) from employees;

select department_id from employees;
select count(department_id) from employees where department_id=10 ;
-- select EMPLOYEE_ID from employees where department_id=10;

select count(employee_id) no_emp,
department_id from employees
group by DEPARTMENT_ID;

use northwind;
select count(order_id),order_date from orders
group by order_date;

select count(order_id),order_date,shipped_date from orders
group by order_date;
-- it should be return in aggregated function
-- 
use hr;
-- where find no of emp hired in each year
select year(hire_date),count(*) from employees
group by (year(hire_date));

use northwind;
select year(order_date),count(*) from orders
group by (year(order_date));

select region, count(*) from customers
group by region;  

select region, count(*) as no_of from customers
group by region
order by no_of desc;

select region, count(*) as no_of from customers
group by region
having no_of>=6
order by no_of desc; 

select region, count(*) as no_of from customers
where region is not null
group by region
having no_of>=6
order by no_of desc;

-- no of emp i.e handled order more than 30
select employee_id,count(*) as no_of from orders
group by employee_id
having no_of > 30;
 
-- find the supplier who is supply for more than 3 products
select *from products;

select supplier_id,count(*) as sup_count from products
group by supplier_id
having sup_count > 3;























