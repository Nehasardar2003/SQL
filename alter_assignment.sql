create database alter_db;
use alter_db;

-- Create 'customers' table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    address VARCHAR(100)
);

-- Create 'employees' table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age VARCHAR(10),  -- This will be modified later to INT
    salary DECIMAL(10, 2),
    department_id INT
);

-- Create 'contacts' table
CREATE TABLE contacts (
    contact_id INT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100)  -- This will be renamed later to 'home_address'
);

-- Create 'departments' table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

-- Create 'students' table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
);

-- Create 'users' table
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100)  -- This will have a unique constraint added later
);

-- Create 'inventory' table
CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    quantity INT  -- Default value will be set later
);

-- Create 'products' table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    price DECIMAL(10, 2)
);

-- Create 'locations' table
CREATE TABLE locations (
    location_id INT,
    street_address VARCHAR(100),
    postal_code VARCHAR(20),
    city VARCHAR(50),
    state_province VARCHAR(50),  -- This will be renamed to 'state' later
    country_id VARCHAR(2),
    PRIMARY KEY (location_id)
);

-- Create 'job_history' table
CREATE TABLE job_history (
    employee_id INT,
    job_id VARCHAR(10),
    department_id INT,
    start_date DATE,
    end_date DATE
);

-- Create 'jobs' table
CREATE TABLE jobs (
    job_id VARCHAR(10) PRIMARY KEY,
    job_title VARCHAR(50),
    min_salary DECIMAL(10, 2),
    max_salary DECIMAL(10, 2)
);

-- 1
alter table customers add column phone_number varchar(20);
desc customers;

-- 2
alter table employees modify column age int;
desc employees;

-- 3
alter table contacts rename column address to home_address;
desc contacts;

-- 4
desc employees;
alter table employees add constraint fk_department
foreign key (department_id) references departments(department_id);

-- 5
alter table students drop primary key;
desc students;

-- 6
alter table users add constraint uc_email unique(email);
desc users;

-- 7
alter table inventory modify quantity int default 0;
desc inventory; 

-- 8
alter table customers modify first_name varchar(50) first;
desc customers;

-- 9 
alter table products auto_increment=1001;
desc products;

-- 10
desc employees;
alter table employees add constraint chk_salary check(salary>=2000);

-- use hr table
use hr;

-- 1
alter table countries rename country_new;
show tables;

-- 2
alter table locations add column region_id int;
desc locations;

-- 3
alter table locations add column Id int first;
desc locations;

-- 4
alter table locations modify column region_id int after state_province;
desc locations;

-- 5
alter table locations modify column COUNTRY_ID int;
desc locations;

-- 6
alter table locations drop column city;
desc locations;

-- 7
alter table locations rename column state_province to state;
desc locations;

-- 8
alter table locations drop primary key;
alter table locations add constraint primary key(LOCATION_ID);
desc locations;

-- 9
alter table locations drop primary key;
alter table locations add constraint primary key(LOCATION_ID,country_id);
desc locations;

-- 10
alter table locations drop primary key;
desc locations;

-- 11
alter table job_history add constraint
fk_job foreign key(job_id) references jobs (job_id);
desc job_history;

-- 12
alter table job_history add constraint fk_job_id foreign key(job_id)
references jobs(job_id);
desc job_history;

-- 13
alter table job_history drop foreign key fk_job_id;
desc job_history;
alter table job_history drop foreign key fk_job;

-- 14
alter table job_history add index index_job_id (job_id);
show indexes from job_history;

-- 15
alter table job_history drop index index_job_id;
show indexes from job_history;

-- 16
desc customers;
alter table customers modify column email varchar(150);

-- 17
alter table employees add column status varchar(10) default 'active';
desc employees;

-- 18
alter table customers drop column phone_number;
desc customers;

-- 19
desc departments;
alter table departments modify column DEPARTMENT_NAME varchar(50) not null;

-- 20
alter table users drop column email;
alter table users add column email varchar(100) ;
desc users;

-- Q21
rename table inventory to product_inventory;
show tables;

-- Q22
alter table job_history add constraint fk_employee_id
foreign key(employee_id) references employees(employee_id)
on delete cascade;
desc job_history;

-- Q23
alter table employees modify column status varchar(10) default 'Inactive'; 
desc employees;

-- Q24
alter table employees drop foreign key fk_department;
desc employees;
describe employees;

-- Q25
alter table employees modify column salary int after last_name;
desc employees;

-- Q26
alter table employees modify column status varchar(30);
desc employees;

-- Q27
alter table users  add constraint unique_email_constraint unique(email);
show create table users;

-- Q28
set foreign_key_checks = 0;
set foreign_key_checks = 1;
desc employees;


-- Q29
alter table employees modify column age smallint null;
desc employees;








