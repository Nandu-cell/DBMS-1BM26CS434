create database employeedb;
use employeedb;

create table department 
(dept_no int primary key,
dept_name varchar(50) not null,
location varchar(50) not null);
DESC  department;

create table employee
(emp_no int primary key,
emp_name varchar(50) not null,
manager_no int,
hire_date date not null,
salary decimal(10,2) not null,
dept_no int not null,
foreign key (manager_no) references employee(emp_no),
foreign key (dept_no) references department(dept_no),
check (manager_no is null or manager_no <> emp_no),
check (salary >= 0));
DESC employee; 

create table project
(proj_no int primary key,
proj_name varchar(50) not null,
location varchar(50) not null);
DESC project;

create table works_on
(emp_no int,
proj_no int,
job_role varchar(50),
primary key (emp_no, proj_no),
foreign key (emp_no) references employee(emp_no),
foreign key (proj_no) references project(proj_no));
DESC works_on;

create table incentive
(emp_no int,
incentive_date date,
incentive_amount decimal(10,2) not null,
primary key (emp_no, incentive_date),
foreign key (emp_no) references employee(emp_no),
check (incentive_amount >= 0));
DESC incentive;

insert into department values
(10, 'hr', 'bengaluru'),
(20, 'it', 'hyderabad'),
(30, 'finance', 'mysuru'),
(40, 'sales', 'chennai'),
(50, 'marketing', 'bengaluru'),
(60, 'research', 'pune');
select *from department;

insert into employee values
(101, 'rahul', null, '2017-01-10', 80000, 10),
(102, 'amit', null, '2018-02-15', 60000, 20),
(103, 'priya', null, '2018-03-20', 50000, 10),
(104, 'kiran', null, '2016-05-12', 90000, 20),
(105, 'sneha', null, '2019-01-10', 45000, 30),
(106, 'arjun', null, '2017-08-18', 55000, 30),
(107, 'divya', null, '2018-06-25', 40000, 40),
(108, 'ravi', null, '2019-02-10', 35000, 50);
select *from employee;

insert into project values
(201, 'ai development', 'bengaluru'),
(202, 'web application', 'hyderabad'),
(203, 'banking system', 'mysuru'),
(204, 'sales portal', 'chennai'),
(205, 'marketing tool', 'pune'),
(206, 'data analytics', 'bengaluru');
select *from project;

insert into works_on values
(101, 201, 'project manager'),
(102, 202, 'developer'),
(103, 201, 'tester'),
(104, 203, 'team leader'),
(105, 203, 'developer'),
(106, 206, 'data analyst'),
(107, 204, 'sales executive'),
(108, 205, 'designer');
select *from works_on;

insert into incentive values
(101, '2019-02-10', 5000),
(102, '2019-02-15', 3000),
(103, '2019-02-20', 7000),
(104, '2019-02-25', 6000),
(105, '2019-03-10', 2500),
(106, '2019-03-15', 4000);
select *from incentive;

select distinct e.emp_no
from employee e
join works_on w on e.emp_no = w.emp_no
join project p on w.proj_no = p.proj_no
where p.location in ('bengaluru', 'hyderabad', 'mysuru');

select emp_no from employee
where emp_no not in(select emp_no from incentive);

select e.emp_name, e.emp_no, d.dept_name,
w.job_role, d.location as dept_location,
p.location as project_location
from employee e
join department d on e.dept_no = d.dept_no
join works_on w on e.emp_no = w.emp_no
join project p on w.proj_no = p.proj_no
where d.location = p.location;

#6th week

select m.emp_name, count(e.emp_no) as total_employees from employee m
join employee e on m.emp_no = e.manager_no
group by m.emp_no, m.emp_name
having count(e.emp_no) = (
select max(cnt)from (
select count(*) as cnt from employee
where manager_no is not null
group by manager_no) as t);

select m.emp_name, m.salary
from employee m
join employee e on m.emp_no = e.manager_no
group by m.emp_no, m.emp_name, m.salary
having m.salary > avg(e.salary);

select distinct d.dept_name, e.emp_name
from employee e
join department d on e.dept_no = d.dept_no
where e.manager_no is null;

select e.*, i.incentive_amount
from employee e
join incentive i on e.emp_no = i.emp_no
where month(i.incentive_date) = 2
and year(i.incentive_date) = 2019
and i.incentive_amount = (
select max(incentive_amount)
from incentive
where month(incentive_date) = 2
and year(incentive_date) = 2019
and incentive_amount < (
select max(incentive_amount) from incentive
where month(incentive_date) = 2 and year(incentive_date) = 2019));

select e.emp_name, e.emp_no, e.dept_no, m.emp_name as manager_name
from employee e
join employee m on e.manager_no = m.emp_no
where e.dept_no = m.dept_no;