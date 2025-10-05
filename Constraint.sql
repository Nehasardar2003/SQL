create database constrain_type;
use constrain_type;
-- 1
create table students(
	id int,
    name varchar(20) not null,
    age int default 18
);
desc students;
insert into students value(1,'Neha',22);
-- 2
insert into students value(1, NULL, 20);
-- 3
insert into stuednts value(2,'Ravi');
-- 4
insert into students (id) value (3);
-- 5
alter table students modify age int default 21;
desc students;

-- 6
alter table students modify name varchar(20) null;
desc students;
-- 7
create table department(
	dept_id int primary key,
    dept_name varchar(20)
);
desc department;
-- 8
insert into department value (1,'IT');
insert into department value (1,'HR');
select *from department;

-- 9
create table example(
	std_id int primary key,
    std_rollno int primary key,
    std_name varchar(20)
);

-- 10
drop table enrollment;
create table enrollment(
	student_id int,
    course_id varchar(10),
    primary key (student_id, course_id)
);
desc enrollment;

-- 11
insert into enrollment value(101, 'DBMS');
insert into enrollment value(101, 'DBMS');
select *from enrollment;

-- 12
create table users(
	user_id int primary key auto_increment, 
    email varchar(20) unique
);
desc users;

-- 13
insert into users value (1,'abc@mail.com');
insert into users value (2,'abc@mail.com');

-- 14
insert into users (email) value (null);
insert into users (email) value (null);

-- 15
create table products(
	product_id int,
    sku varchar(20),
    product_name varchar(20),
    region varchar(20),
    unique(sku,region)
);
desc products;

-- 16
insert into products value(123,'A1','product','US');
insert into products value(124,'A1','product','US');

-- 17
create table department(
	dept_id int primary key,
    dept_name varchar(10)
);
insert into department value(99,'AIDS');
create table employee(
	emp_id int primary key,
    emp_name varchar(20),
    dept_id int,
    foreign key (dept_id) references department(dept_id)
);

-- 18
insert into employee value(1,'Asha',99);

-- 19
delete from department where dept_id=1;
select *from department;

-- 20
create table employee1(
	emp_id int primary key,
    emp_name varchar(20),
    dept_id int,
    foreign key (dept_id) references department(dept_id)
    on delete cascade
);

insert into employee1 value(1,'Asha',99);
delete from employee1 where dept_id=1;

-- 21
create table employee1(
	emp_id int primary key,
    emp_name varchar(20),
    dept_id int,
    foreign key (dept_id) references department(dept_id)
    on delete set null
);
delete from department where dept_id=99;
select *from employee1;

-- 22
alter table department drop foreign key dept_name;
desc department; 

-- 23
ALTER TABLE employee
ADD CONSTRAINT fk_manager
FOREIGN KEY (manager_id) REFERENCES employee(id);
desc employee;

-- 24
create table accounts(
	acc_no int,
    acc_holder varchar(20),
    balance double,
    check(balance >= 0)
);

-- 25
insert into accounts value(1,'Neha',100);
select *from accounts;

-- 26
drop table accounts;
CREATE TABLE accounts(
    acc_no INT,
    acc_holder VARCHAR(20),
    balance DOUBLE,
    CHECK (balance >= 100 AND balance <= 100000)
);
desc accounts;


-- 27
insert into accounts value(2,'prapti',50);

-- 28
create table invoices(
	invoice_id int AUTO_INCREMENT PRIMARY KEY,
	invoice_name varchar(10)
);
insert into invoices value (1,'xyz');
insert into invoices value (2,'pqr');
insert into invoices value (3,'abc');
select *from invoices;

-- 29
delete from invoices where invoice_id=3;
insert into invoices value (3,'abc');

-- 30
CREATE TABLE users3 (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INT,
    phone VARCHAR(20) UNIQUE
);
ALTER TABLE users3
ADD CONSTRAINT unique_phone UNIQUE (phone);

ALTER TABLE users3
DROP INDEX unique_phone;



-- 30
create table users1(
	user_id int primary key auto_increment, 
    phone_no int(10),
    email varchar(20) unique
);
ALTER TABLE users
ADD CONSTRAINT unique_phone UNIQUE (phone);

-- 31
drop table library;
create table library (
	book_id int, 
    branch_id int,
    isbn varchar(20),
    primary key (book_id, branch_id),
    unique(isbn, branch_id)
);
desc library;

-- 32
insert into library value(1,101,'A123');
insert into library value(1,101,'A123');
-- 33
insert into library value(1,102,'A123');

-- 34
create table users2 (
    user_id int primary key not null,
    username varchar(50) unique,
    email varchar(100) unique,
    phone varchar(20),
    constraint unique_phone unique (phone)
);

-- 35
create table testtable (
    id int primary key,
    constraint unique_id unique (id)
);
desc testtable;

-- 36
create table exam_results(
	student_id int, 
    exam_id int,
    marks double,
    primary key (student_id, exam_id),
    check(marks BETWEEN 0 AND 100)
);
desc exam_results;

-- 37
create table customer(
	customer_id int primary key
);
create table orders(
	order_id int,
    customer_id int,
    foreign key (customer_id) references customer(customer_id)
    on update cascade 
);
insert into customer value(123);
insert into customer value(124);
insert into orders value(12,123);
insert into orders value(13,124);
update customer set customer_id=2 where customer_id=123;
select *from customer;

-- 38
create table parent (
    id int primary key,
    name varchar(50)
);

create table child(
	child_id int primary key,
    child_name varchar(20),
    id int,
    foreign key (id) references parent(id)
    on delete set default
);

-- 39
create table categories (
    id int primary key,
    category_name varchar(50) not null,
    parent_id int,
    foreign key (parent_id) references categories(id)
    on delete set null
);
insert into categories (id, category_name, parent_id) values
(1, 'Electronics', null),
(2, 'Furniture', null);

insert into categories (id, category_name, parent_id) values
(3, 'Mobile Phones', 1),
(4, 'Laptops', 1),
(5, 'Sofas', 2),
(6, 'Tables', 2);

select *from categories;

-- 40
create table categories1 (
    id int primary key,
    category_name varchar(50) not null,
    parent_id int,
    foreign key (parent_id) references categories1(id)
);
insert into categories1 (id, category_name, parent_id) values
(1, 'Electronics', null),
(2, 'Furniture', null);

insert into categories1 (id, category_name, parent_id) values
(3, 'Mobile Phones', 1),
(4, 'Laptops', 1),
(5, 'Sofas', 2),
(6, 'Tables', 2);

select *from categories1;

delete from categories1 where id=5;

-- 41
SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO child (id, parent_id, name) VALUES (1, 999, 'Invalid Parent');

-- 42
SET FOREIGN_KEY_CHECKS = 1;

-- 44
create table employees (
    id int primary key,
    name varchar(50),
    salary decimal(10,2),
    constraint chk_salary check (salary > 20000)
);
insert into employees values(22, 'Neha', 458964.2),
(45,'Coco',65200.3),
(33,'Poco',112364.2);
insert into employees value(56,'Nono',10000);
select *from employees;

-- 45
insert into employees value(id=1, salary=15000); 

-- 46
create table employees1 (
    id int primary key,
    name varchar(50),
    gender char(1),
    constraint chk_gender check (gender IN ('M', 'F'))
);
insert into employees1 value (1,'Neha','F');
select *from employees1;

-- 47
insert into employees1 value(3,'xyz','X');

-- 48
create table employees2(
	emp_id int primary key,
    name varchar(20),
    dept_id int
);

-- 49
create table library1(
	book_id int primary key,
    book_name varchar(10)
);
alter table library1 drop primary key;
desc library1;

-- 50
desc employee;
ALTER TABLE employee
ADD CONSTRAINT fk_employee_department
FOREIGN KEY (dept_id) REFERENCES department(dept_id);