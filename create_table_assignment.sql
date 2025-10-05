create database createtable;
use createtable;

-- 1
create table countries (
	country_id int,
    country_name varchar(20),
    region_id int
);
desc countries;

-- 2
create table countries (
	country_id int,
    country_name varchar(20),
    region_id int
);

-- 3
create table countries1 (
	country_id int,
    country_name varchar(20),
    region_id int
);
desc countries1;

-- 4
create table dup_countries select *from countries;
desc dup_countries;

-- 5
create table countries2(
	country_id int,
    country_name varchar(20) null,
    region_id int null
);
desc countries2;

-- 6
create table jobs(
	job_id int, 
    job_title varchar(20), 
    min_salary decimal, 
    max_salary decimal,
    check(max_salary<25000)
);
desc jobs;

-- 7
create table countries3(
	country_id int,
    country_name set('Italy','India','China '),
    region_id int 
);
desc countries3;

-- 8
create table job_histry(
	employee_id int, 
    start_date date, 
    end_date date, 
    job_id int,
    department_id int 
);
desc job_histry;

-- 9
create table countries4(
	country_id int unique,
    country_name varchar(20),
    region_id int
);
desc countries4;

-- 10
create table jobs1(
	job_id int, 
    job_title varchar(20), 
    min_salary decimal default 8000, 
    max_salary decimal default null,
    check(max_salary<25000)
);
desc jobs1;

-- 11
create table countries5(
	country_id int unique,
    country_name varchar(20),
    region_id int
);
desc countries5;

-- 12
CREATE TABLE countries6 (
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL,
    region_id INT
);
desc countries6;

-- 13
create table countries7 (
    country_id int not null,
    country_name varchar(100) not null,
    region_id int not null,
    unique (country_id, region_id)
);
desc countries7;

-- 14
create table job1(
	job_id varchar(10), 
    job_title varchar(35), 
    min_salary decimal, 
    max_salary decimal
);
desc job1;
CREATE TABLE job_history1(
    employee_id INT NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    job_id VARCHAR(10) NOT NULL,
    department_id INT,
    FOREIGN KEY (job_id) REFERENCES job1(job_id)
);
desc job_history1;

-- 15
create table departments (
    department_id decimal(4,0) not null default 0,
    department_name varchar(30) not null,
    manager_id decimal(6,0) not null default 0,
    location_id decimal(4,0),
    primary key (department_id, manager_id)
);
desc departments;
create table employees (
    employee_id int not null primary key,
    first_name varchar(50),
    last_name varchar(50) not null,
    email varchar(100) not null,
    phone_number varchar(20),
    hire_date date not null,
    job_id varchar(10) not null,
    salary decimal(10,2),
    commission decimal(5,2),
    manager_id decimal(6,0) not null,
    department_id decimal(4,0) not null,
    foreign key (department_id, manager_id) references departments(department_id, manager_id)
);
desc employees;

-- 16
create table employees1(
	employee_id int not null, 
    first_name varchar(20), 
    last_name varchar(20), 
    email varchar(20), 
    phone_number int(10),
    hire_date date, 
    job_id int, 
    salary decimal, 
    commission int, 
    manager_id int,
    department_id int,
    foreign key (department_id) reference departments(department_id),
    foreign key (job_id) reference job1(job_id)
);



