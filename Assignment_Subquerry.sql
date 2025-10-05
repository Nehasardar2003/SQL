
use joinhr;

-- 1. Write a query to find the name (first_name, last_name) and the salary of the employees who have a higher salary than the employee whose last_name='Bull'. 
select first_name, last_name, salary
from employees
where salary > (
    select salary
    from employees
    where last_name = 'Bull'
);

-- 2. Write a query to find the name (first_name, last_name) of all employees who works in the IT department.
select first_name,last_name,DEPARTMENT_ID
from employees
where DEPARTMENT_ID=(select DEPARTMENT_ID from departments 
where DEPARTMENT_NAME='IT');

-- 3. Write a query to find the name (first_name, last_name) of the employees who have a 
-- manager and worked in a USA based department. 
-- Hint : Write single-row and multiple-row subqueries
select first_name,last_name,MANAGER_ID,DEPARTMENT_ID
from employees
where (MANAGER_ID,DEPARTMENT_ID) in(select MANAGER_ID,DEPARTMENT_ID
from departments where MANAGER_ID in(select MANAGER_ID from locations
where COUNTRY_ID='US'));

-- select * from locations;

-- 4. Write a query to find the name (first_name, last_name) of the employees who are managers. 
select e.first_name, e.last_name
from employees e
where e.employee_id in (
    select manager_id
    from employees
    where manager_id 
);

-- 5. Write a query to find the name (first_name, last_name), and salary of the employees 
-- whose salary is greater than the average salary. 
select first_name,last_name,salary
from employees
where SALARY> (select avg(salary) from employees );

-- 6. Write a query to find the name (first_name, last_name), and salary of the employees 
-- whose salary is equal to the minimum salary for their job grade. 
select first_name,last_name,salary
from employees e
where SALARY= (select min(salary) from employees where e.job_id=job_id );

-- 7. Write a query to find the name (first_name, last_name), and salary of the employees who 
-- earns more than the average salary and works in any of the IT departments. 
select first_name,last_name,salary
from employees e
where SALARY> (select avg(salary) 
from employees 
where DEPARTMENT_ID in(select department_id from
departments where DEPARTMENT_NAME LIKE '%IT%'));

-- select DEPARTMENT_NAME from departments;

-- 8. Write a query to find the name (first_name, last_name), and salary of the employees who 
-- earns more than the earning of Mr. Bell.
select first_name,last_name,salary
from employees e
where SALARY> (select salary from employees where last_name='Bell' );

-- 9. Write a query to find the name (first_name, last_name), and salary of the employees who earn 
-- the same salary as the minimum salary for all departments. 
select first_name,last_name,salary,DEPARTMENT_ID
from employees 
where SALARY = (select min(SALARY) from employees where DEPARTMENT_ID);

-- 10. Write a query to find the name (first_name, last_name), and salary of the employees whose 
-- salary is greater than the average salary of all departments.
select first_name,last_name,salary,DEPARTMENT_ID
from employees where SALARY > (select avg(SALARY) 
from employees where DEPARTMENT_ID);

-- 11. Write a query to find the name (first_name, last_name) and salary of the employees who 
-- earn a salary that is higher than the salary of all the Shipping Clerk (JOB_ID = 'SH_CLERK'). 
-- Sort the results of the salary of the lowest to highest. 
select first_name,last_name,salary,DEPARTMENT_ID
from employees where SALARY > 
(select max(SALARY) from employees where JOB_ID='SH_CLERK' )
order by SALARY asc;

-- 12. Write a query to find the name (first_name, last_name) of the employees who are not supervisors. 
select first_name,last_name,salary,DEPARTMENT_ID
from employees where
EMPLOYEE_ID in(select MANAGER_ID from employees 
where MANAGER_ID is not null);

-- 13. Write a query to display the employee ID, first name, last name, and department names of all employees. 
select e.employee_id,e.first_name,e.last_name,DEPARTMENT_id
from employees e where DEPARTMENT_id in(select DEPARTMENT_id from 
departments where department_id = e.DEPARTMENT_ID);

-- 14. Write a query to display the employee ID, first name, last name, salary of all 
-- employees whose salary is above average for their departments.
select employee_id,first_name,last_name,salary
from employees e1 
where salary > (select avg(salary) from employees e2 where e1.DEPARTMENT_ID=e2.DEPARTMENT_ID);

-- 15. Write a query to fetch even numbered records from the employees table. 
select * from (
select *, row_number() over (order by employee_id) as rn
from employees) sub 
where rn%2=0;

-- 16. Write a query to find the 5th maximum salary in the employees table. 
select salary from employees
where salary<(select max(salary) from employees 
where salary <(select max(salary) from employees 
where salary<(select max(salary) from employees 
where salary<(select max(salary) from employees ))));

select max(salary),employee_id
from employees
group by EMPLOYEE_ID
order by SALARY desc limit 1 offset 4;

-- 17. Write a query to find the 4th minimum salary in the employees table. 
select min(salary),employee_id
from employees
group by EMPLOYEE_ID
order by SALARY asc limit 1 offset 3;

-- 18. Write a query to select the last 10 records from a table. 
select * from (select * from employees order by employee_id desc limit 10 ) as last_ten_row
order by EMPLOYEE_ID asc;

-- 19. Write a query to list the department ID and name of all the departments where no 
-- employee is working. 
select d.DEPARTMENT_ID, d.DEPARTMENT_NAME
from departments d
where DEPARTMENT_ID not in(select DEPARTMENT_ID from employees
where department_id IS NOT NULL);

SELECT department_id, department_name
FROM departments
WHERE department_id NOT IN (
    SELECT DISTINCT department_id
    FROM employees
    WHERE department_id IS NOT NULL
);

select *from job_history;
-- 20. Write a query to get 3 maximum salaries. 
select max(salary),employee_id from employees group by EMPLOYEE_ID order by SALARY desc limit 3;

-- 21. Write a query to get 3 minimum salaries. 
select min(salary),employee_id from employees group by EMPLOYEE_ID order by SALARY asc limit 3;

-- 22. Write a query to get nth max salaries of employees. 


-- 23. Write a query that returns all employees who have a salary greater than the average salary of their department.
SELECT employee_id, first_name, last_name, salary, department_id
FROM employees e1
WHERE salary > (
    SELECT AVG(salary)
    FROM employees e2
    WHERE e1.department_id = e2.department_id
);

-- 24. Write a query that returns the names of all departments that have more than 10 employees.
select department_id,department_name
from departments 
where department_id in(select department_id from employees 
group by DEPARTMENT_ID having count(EMPLOYEE_ID)>10);

-- 25. Write a query that returns the names of all employees who work in departments that have a 
-- total salary greater than $1,000,000.
select first_name,last_name,DEPARTMENT_ID
from employees
where DEPARTMENT_ID in(select DEPARTMENT_ID from employees 
group by DEPARTMENT_ID having sum(salary)>1000000 );

-- 26. Write a query that returns the average salary of all employees who have been 
-- with the company for less than 3 years.
select avg(salary)
from employees
where salary in(select salary from employees 
where hire_date > CURRENT_DATE - INTERVAL '3' YEAR);

-- 27. Write a query that returns the names of all employees who have the same manager as 
-- the employee with ID 123.
select first_name
from employees
where MANAGER_ID in(select MANAGER_ID from employees where EMPLOYEE_ID=123);

-- 28. Write a query that returns the department name and average salary of the 
-- department with the highest average salary.
select d.department_id,avg(e.salary) as avg_salary
from employees e
join departments d on e.department_id = d.department_id
group by d.DEPARTMENT_id
having avg(salary) = (
SELECT MAX(dept_avg)
    FROM (
        SELECT AVG(salary) AS dept_avg
        FROM employees
        GROUP BY department_id
    ) AS sub );

-- 29. Write a query that returns the names of all employees who have a salary greater 
-- than the highest salary in the sales department.
select first_name,last_name,employee_id
from employees
where salary > (select max(salary) from employees e2 
JOIN departments d ON e2.department_id = d.department_id
WHERE d.department_name = 'Sales');

-- 30. Write a query that returns the names of all employees who have a manager with a salary greater than $100,000.
SELECT employee_id
FROM employees
WHERE manager_id IN (
    SELECT employee_id
    FROM employees
    WHERE salary > 100000
);

-- 31. Write a query that returns the names of all departments that have at least one employee who has been with the company for more than 5 years


-- 32. Write a query that returns the name and salary of the employee with the second-highest salary in the company.
SELECT employee_id, salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (
        SELECT MAX(salary)
        FROM employees
    )
);








-- ﻿



