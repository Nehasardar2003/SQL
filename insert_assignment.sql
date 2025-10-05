create database insertdb;
use insertdb;

-- 1
create table countries(
	country_id varchar(2),
    country_name varchar(40),
    region_id decimal
);
insert into countries value('AA','india',404);

-- 2
insert into countries (country_id, country_name)
value ('IN', 'India');

-- 3
create table country_new as
select * from countries;
desc country_new;

-- 4
insert into countries value('AA','aaa',null);
select * from countries;

-- 5
insert into countries values('BB','xyz',303),
('CC','pqr',101),
('DD','abc',202);

-- 6
insert into country_new values('C1','India ',1001),
('C2','USA ',1007),
('C3','UK ',1003);

-- 7
drop table jobs;
create table jobs (
    job_id varchar(10) primary key,
    job_title varchar(50) NOT NULL,
    min_salary decimal(10, 2),
    max_salary decimal(10, 2)
);
insert into jobs (job_id, job_title, min_salary, max_salary)
values ('DEV001', 'Developer', 40000, 80000);

-- 8
insert into jobs (job_id, job_title, min_salary, max_salary)
values ('DEV002', 'IT', 50000, 90000);

-- 9
alter table countries add constraint unique_country_region unique (country_id, region_id);
insert into countries value('kk','kkkk',null);
select * from countries;

-- 10
create table countries1 (
    country_id int auto_increment primary key,
    country_name varchar(100),
    region varchar(100)
);
insert into countries1 (country_name, region)
values ('India', 'Asia'),
       ('Brazil', 'South America'),
       ('Germany', 'Europe');

-- 11
create table countries2 (
    country_id int auto_increment primary key,
    country_name varchar(100) default 'N/A'
);
insert into countries (country_name) value ('India');
insert into countries () values ();

-- 12
create table job_history (
    employee_id int not null,
    job_id varchar(10) not null,
    department_id   int,
    foreign key (job_id) references jobs(job_id)
);
insert into job_history value(101,'DEV001',12);

-- 13
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    manager_id INT,
    location_id INT,
    UNIQUE (department_id, manager_id) -- This index is required for the foreign key
);
INSERT INTO departments (department_id, department_name)
VALUES (60, 'SALES');
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_id INT NOT NULL,
    salary DECIMAL(10, 2),
    commission_pct DECIMAL(4, 2),
    manager_id INT,
    department_id INT,
    UNIQUE (department_id, manager_id), -- Enforces uniqueness for the combination
    FOREIGN KEY (department_id, manager_id) REFERENCES departments (department_id, manager_id)
);

-- 14
INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, hire_date, job_id, salary, department_id)
VALUES (101, 'John', 'Doe', 'john.doe@example.com', '123-456-7890', '2023-01-15', 1, 60000.00, 10);














