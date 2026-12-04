create database supplier_db;
use supplier_db;

create table supplier
(sid int primary key,
sname varchar(50),
city varchar(50));
desc supplier;

create table parts
(pid int primary key,
pname varchar(50),
color varchar(20));
desc parts;

create table catalog
(sid int,
pid int,
cost decimal(10,2) not null check (cost >= 0),
primary key (sid, pid),
foreign key (sid) references supplier(sid),
foreign key (pid) references parts(pid));
desc catalog;

insert into supplier values
(1, 'Acme Widget Suppliers', 'Bangalore'),
(2, 'Best Parts', 'Mumbai'),
(3, 'City Components', 'Chennai'),
(4, 'Global Supply', 'Delhi');
select *from supplier;

insert into parts values
(101, 'Bolt', 'Red'),
(102, 'Nut', 'Blue'),
(103, 'Gear', 'Red'),
(104, 'Washer', 'Silver'),
(105, 'Pin', 'Green');
select *from parts;

insert into catalog values
(1, 101, 10),
(1, 102, 5),
(1, 103, 20),
(1, 105, 2),
(2, 101, 12),
(2, 102, 4),
(2, 103, 18),
(2, 104, 7),
(2, 105, 3),
(3, 101, 9),
(3, 103, 25),
(3, 104, 6),
(4, 101, 11),
(4, 102, 6),
(4, 103, 22),
(4, 104, 8),
(4, 105, 4);
select *from catalog;

select distinct p.pname from parts p
join catalog c on p.pid = c.pid;

select s.sname
from supplier s
where not exists (select *from parts p
where not exists (select *from catalog c
where c.sid = s.sid and c.pid = p.pid));

select s.sname
from supplier s
where not exists (
select *from parts p
where p.color = 'Red'
and not exists (select *from catalog c
where c.sid = s.sid and c.pid = p.pid));

select p.pname
from parts p
join catalog c on p.pid = c.pid
join supplier s on c.sid = s.sid
where s.sname = 'Acme Widget Suppliers'
and not exists (
select *from catalog c2
where c2.pid = p.pid and c2.sid <> s.sid);

select distinct c1.sid
from catalog c1
where c1.cost > 
(select avg(c2.cost) from catalog c2
where c2.pid = c1.pid);

select p.pname, s.sname, c.cost
from catalog c
join supplier s on c.sid = s.sid
join parts p on c.pid = p.pid
where c.cost = (
select max(c2.cost) from catalog c2
where c2.pid = c.pid);