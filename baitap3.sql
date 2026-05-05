create database baitap3;
use baitap3;
drop table if exists invoices;
drop table if exists departments;
create table departments (
    dept_id int primary key,
    dept_name varchar(100)
);
create table invoices (
    invoice_id int primary key,
    patient_id int,
    dept_id int,
    amount decimal(10,2)
);
insert into departments values
(1, 'noi'),
(2, 'ngoai');
insert into invoices values
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);
create view Department_Revenue_View as
select 
    departments.dept_name,
    count(distinct invoices.patient_id) as total_patients,
    sum(invoices.amount) as total_revenue
from departments
join invoices on departments.dept_id = invoices.dept_id
group by departments.dept_name;
select * from Department_Revenue_View;
update Department_Revenue_View
set total_revenue = 0
where dept_name = 'noi';