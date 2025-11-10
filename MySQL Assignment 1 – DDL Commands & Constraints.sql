---- Create the Database ------
create database employee;
use employee;
create table Location (
location_id int primary key,
city varchar(100),
state varchar (100),
country varchar(100)
);
create table Department (
department_id int primary key,
department_name varchar(100),
Location_id int,
foreign key (Location_id) references Location(Location_id)
);
create table employees (
employee_id int primary key auto_increment,
employee_name varchar(50) not null,
gender enum('M', 'F') not null,
age int not null check (age >= 18),
date_of_joining date not null default (current_date()),
designation varchar(200),
department_id int not null,
location_id int not null,
email varchar(100) unique,
salary decimal(10,2));
alter table employees drop column age;
alter table employees drop column date_of_joining;
alter table employees add column hire_date date;
rename table Department to Departments_info;
truncate table employees;
drop table if exists employees;
--- Database Recreation----
create database employee;
use employee;
create table Location(
location_id int primary key,
city varchar(100) not null,
state varchar(100),
country varchar(100) not null
);
create table Departments (
department_id int primary key,
department_name varchar(100) not null,
location_id int not null,
foreign key (location_id) references location(location_id));
create table employees (
employee_id int primary key,
employee_name varchar(100) not null,
gender enum('M', 'F') not null,
age int not null check (age >= 18),
date_of_joining date not null default (current_date()),
designation varchar(200),
department_id int not null,
location_id int not null,
email varchar(100) unique,
salary decimal(10,2),
foreign key (department_id) references Departments(department_id));
alter table departments modify department_name varchar(100) not null;
alter table departments add constraint unique_department_name unique (department_name);
create table locations (
location_id int primary key auto_increment,
location_name varchar(100) not null 
);
create database Employees;
use Employees;
create table Employees(
    employee_id int auto_increment primary key,
    employee_name varchar(100) not null,
    gender char(1) not null check (gender in ('M','F')),
    age int check (age >= 18),
    hire_date date ,
    department_id int,
    location_id int,
    constraint fk_department foreign key (department_id) references departments(department_id),
    constraint fk_location foreign key (location_id) references locations(location_id));
 select * from Employee;
    
