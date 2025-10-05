drop database createtable;
create database createtable;
use createtable;

-- 1. 
create table countries(
        country_id int(7),
        country_name varchar(12),
        region_id int
);

-- 2. 
create table  if not exists countries(
        country_id int(7),
        country_name varchar(12),
        region_id int
);

-- 3. 
show tables;
create table dup_countries like countries;

-- 4. 
create table dup_countrie as select * from countries;
select * from dup_countrie;

-- 5. 
create table countries1(
       country_id int,
       country_name varchar(12) null,
       country_visa varchar(10)
);

-- 6. 
create table jobs1(
         job_id int,
         job_title varchar(10),
         min_salary decimal(10,2),
         max_salary decimal(10,2),
         check (max_salary<=25000)
);

-- 7. 
create table countries2(
           country_id int(10),
           country_name varchar(12),
           region_id int(10),
           check (country_name in('Italy','India','China'))
);

-- 8. Write a SQL statement to create a table named job_histry including columns employee_id, start_date, end_date, job_id and department_id and make sure that the value against column end_date will be entered at the time of insertion to the format like '--/--/----'.
create table job_histry (
    employee_id int,
    start_date varchar(12),
    end_date varchar(12),
    job_id int,
    department_id int,
    check (end_date like '__/__/____')
);

-- 9. 
create table countries3(
         country_id int primary key,
         country_name varchar(15),
         region_id int
);
desc countries;

-- 10. 
create table jobs2(
         job_id int primary key,
         job_title varchar(10) default ' ',
         min_salary decimal(10,2) default 8000,
         max_salary decimal(10,2) null
);

-- 11. 
create table countries4(
          country_id int primary key,
          country_name varchar(15),
          region_id int
);

-- 12. 
create table countries5(
          country_id int unique auto_increment,
          country_name varchar(15),
          region_id int
);


-- 13. 
create table countries6(
          country_id int,
          country_name varchar(15),
          region_id int,
          primary key(country_id,region_id)
);
desc countries6;

-- 14. 
create table jobs_history(
          employee_id int primary key,
          start_date date not null,
          end_date date not null,
          job_id int,
          department_id int,
          foreign key (job_id) references jobs2(job_id)
);
desc jobs2;
desc departments;

-- 15. 
CREATE TABLE departments1 (
    department_id INT ,
    department_name VARCHAR(50),
    manager_id int,
    primary key(department_id,manager_id)
);

create table employees9(
        employee_id int unique,
        first_name varchar(12),
        last_name varchar(12),
        email varchar(22),
        phone_number varchar(12),
        hire_date date not null,
        job_id int,
        salary int not null,
        commission int not null,
        manager_id int unique,
        department_id int,
        foreign key(department_id,manager_id) references departments1(department_id,manager_id)
);
desc departments1;

-- 16.
create table department4(
     department_id decimal(4,0) primary key,
     department_name varchar(30) not null,
     manager_id decimal(6,0) null,
     location_id decimal(4,0) null
);
desc department4;
create table jobs3(
      job_id varchar(10) primary key,
      job_title varchar(35) not null,
      min_salary decimal(6,0) null,
      max_salary decimal(6,0) null
);
desc jobs3;

create table employees15(
        employee_id int primary key,
        first_name varchar(12),
        last_name varchar(12),
        email varchar(22),
        phone_number varchar(12),
        hire_date date not null,
        job_id varchar(10),
        salary int not null,
        commission int not null,
        manager_id int unique,
        department_id decimal(10,2),
		foreign key(department_id) references department4(department_id),
        foreign key(job_id) references jobs3(job_id)
);
desc department4;

-- 17. 
CREATE TABLE IF NOT EXISTS jobs ( 
JOB_ID integer NOT NULL UNIQUE PRIMARY KEY, 
JOB_TITLE varchar(35) NOT NULL DEFAULT ' ', 
MIN_SALARY decimal(6,0) DEFAULT 8000, 
MAX_SALARY decimal(6,0) DEFAULT NULL
)ENGINE=InnoDB;

create table employees(
        employee_id int primary key,
        first_name varchar(12),
        last_name varchar(12),
        email varchar(22),
        phone_number varchar(12),
        hire_date date not null,
        salary int not null,
        commission int not null,
        manager_id int unique,
        department_id decimal(10,2),
        JOB_ID int,
        foreign key(JOB_ID) references jobs(JOB_ID)
        on update cascade
        on delete restrict
)ENGINE=InnoDB;

-- 18. 
CREATE TABLE IF NOT EXISTS jobs ( 
JOB_ID integer NOT NULL UNIQUE PRIMARY KEY, 
JOB_TITLE varchar(35) NOT NULL DEFAULT ' ', 
MIN_SALARY decimal(6,0) DEFAULT 8000, 
MAX_SALARY decimal(6,0) DEFAULT NULL
)ENGINE=InnoDB;

show tables;

create table employee(
        employee_id int primary key,
        first_name varchar(12),
        last_name varchar(12),
        email varchar(22),
        phone_number varchar(12),
        hire_date date not null,
        salary int not null,
        commission int not null,
        manager_id int unique,
        department_id decimal(10,2),
        JOB_ID int,
        foreign key(JOB_ID) references jobs(JOB_ID)
        on delete cascade
        on update restrict
)ENGINE=InnoDB;
desc employee;

-- 19. 
CREATE TABLE IF NOT EXISTS jobs ( 
JOB_ID integer NOT NULL UNIQUE PRIMARY KEY, 
JOB_TITLE varchar(35) NOT NULL DEFAULT ' ', 
MIN_SALARY decimal(6,0) DEFAULT 8000, 
MAX_SALARY decimal(6,0) DEFAULT NULL
)ENGINE=InnoDB;

create table employee1(
        employee_id int primary key,
        first_name varchar(12),
        last_name varchar(12),
        email varchar(22),
        phone_number varchar(12),
        hire_date date not null,
        salary int not null,
        commission int not null,
        manager_id int unique,
        department_id decimal(10,2),
        JOB_ID int,
        foreign key(JOB_ID) references jobs(JOB_ID)
        on delete set null
        on update set null
)ENGINE=InnoDB;
desc employee1;
desc jobs;

-- 20. 
CREATE TABLE IF NOT EXISTS jobs ( 
JOB_ID integer NOT NULL UNIQUE PRIMARY KEY, 
JOB_TITLE varchar(35) NOT NULL DEFAULT ' ', 
MIN_SALARY decimal(6,0) DEFAULT 8000, 
MAX_SALARY decimal(6,0) DEFAULT NULL
)ENGINE=InnoDB;

create table employee2(
        employee_id int primary key,
        first_name varchar(12),
        last_name varchar(12),
        email varchar(22),
        phone_number varchar(12),
        hire_date date not null,
        salary int not null,
        commission int not null,
        manager_id int unique,
        department_id decimal(10,2),
        JOB_ID int,
        foreign key(JOB_ID) references jobs(JOB_ID)
        on delete no action
        on update no action
)ENGINE=InnoDB;
desc employee2;

