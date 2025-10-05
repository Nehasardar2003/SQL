create database joinhr;
use joinhr;

-- 1. Write a query to find the addresses (location_id, street_address, city, state_province, country_name) of all the departments.
select d.location_id, l.street_address, l.city, l.state_province,c.country_name
from departments d
join locations l on d.location_id =l.location_id join countries c on l.country_id = c.country_id;

-- 2. Write a query to find the name (first_name, last name), department ID and name of all the employees
select first_name, last_name, e.department_id 
from employees e join departments d on e.department_id = d.department_id;
select*from employees;

-- 3. Write a query to find the name (first_name, last_name), job, department ID and name of the employees w--ho works in London.
select 
e.first_name,e.last_name,j.job_id,j.job_title,d.department_id,l.city
from 
employees e join departments d on e.department_id = d.department_id
join locations l on l.location_id=d.location_id
join jobs j on j.job_id=e.job_id
where l.city = 'London';

-- 4. Write a query to find the employee id, name (last_name) along with their manager_id and name (last_name).
select e.employee_id,last_name,d.manager_id ,last_name
from employees e  join departments d on e.department_id=d.department_id;

-- 5. Write a query to find the name (first_name, last_name) and hire date of the employees who was hired after 'Jones'.
select e.first_name,e.last_name,e.hire_date
from employees e
join employees j on j.last_name='jones' where e.hire_date > j.hire_date;

-- 6. Write a query to get the department name and number of employees in the department.
select department_name, count(employee_id)
from employees e join departments d on e.department_id=d.department_id 
group by d.department_id;

-- 7. Write a query to find the employee ID, job title, number of days between ending date and starting date for all jobs in department 90.
select employee_id, job_title, datediff(end_date,start_date)
from job_history jh join departments d on jh.DEPARTMENT_ID=d.DEPARTMENT_ID
join jobs j on j.job_id=jh.job_id
where d.department_id = 90;

-- 8. Write a query to display the department ID and name and first name of manager.
select d.department_id,d.department_name, first_name,d.manager_id
from departments d join employees e 
on d.department_id = e.employee_id
join jobs j on j.job_id=e.job_id
where e.job_title like '%Manager%';
  
select *from departments;
select distinct JOB_TITLE FROM jobs;

-- 9. Write a query to display the department name, manager name, and city.
select d.department_name,d.manager_id, e.first_name,l.city
from departments d join employees e on d.manager_id = e.employee_id
join locations l on l.location_id = d.location_id;

-- 10. Write a query to display the job title and average salary of employees.
select j.job_title, avg(salary) as avg_sal 
from employees e join jobs j on e.job_id=j.job_id 
group by e.job_id;

-- 11. Write a query to display job title, employee name, and the difference between salary of the employee and minimum salary for the job.
select job_title, concat(first_name, ' ',last_name)as employee_name, e.salary-j.min_salary as difference 
from employees e join jobs j on e.job_id=j.job_id ;

-- 12. Write a query to display the job history that were done by any employee who is currently drawing more than 10000 of salary.
select*from job_history;
select e.employee_id, salary from job_history jh join employees e on jh.EMPLOYEE_ID=e.EMPLOYEE_ID where salary >10000;

-- 13. Write a query to display department name, name (first_name, last_name), hire date, salary of the manager for all managers whose experience is more than 15 years.
select department_name,first_name, last_name, hire_date, salary 
from employees e 
join departments d on  e.department_id=d.department_id where year(hire_date)>15;
select*from jobs;
