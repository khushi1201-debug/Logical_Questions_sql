create database emp_mangt_db;
use emp_mangt_db;
create table emp_info(eid int primary key,ename varchar(250) not null,age int check(age>18),department varchar(250),city varchar(100) default 'Pune',salary decimal(10,2) not null,experience int,joining_date date ,email varchar(200) unique);
desc emp_info; 
INSERT INTO emp_info (eid, ename, age, department, city, salary, experience, joining_date, email) VALUES
(101, 'Aarav Sharma', 28, 'Engineering', 'Pune', 85000.00, 5, '2021-06-15', 'aarav.sharma@example.com'),
(102, 'Priya Nair', 34, 'HR', 'Mumbai', 72000.50, 9, '2017-03-10', 'priya.nair@example.com'),
(103, 'Rohan Kulkarni', 24, 'Sales', 'Bengaluru', 48000.00, 2, '2024-01-20', 'rohan.kulkarni@example.com'),
(104, 'Sneha Deshmukh', 41, 'Finance', 'Mumbai', 125000.00, 15, '2011-08-01', 'sneha.deshmukh@example.com'),
(105, 'Vikram Joshi', 29, NULL, 'Hyderabad', 64000.00, 4, '2022-04-12', 'vikram.joshi@example.com'),
(106, 'Ananya Iyer', 22, 'Marketing', NULL, 42000.75, 1, '2025-07-05', 'ananya.iyer@example.com'),
(107, 'Karthik Menon', 37, 'Engineering', 'Chennai', 98000.00, NULL, '2018-11-19', 'karthik.menon@example.com'),
(108, 'Meera Patwardhan', 26, 'Operations', 'Pune', 55000.00, 3, NULL, 'meera.patwardhan@example.com'),
(109, 'Siddharth Verma', 45, 'Finance', 'Delhi', 145000.00, 18, '2008-05-22', 'siddharth.verma@example.com'),
(110, 'Neha Gupta', 31, 'Product', 'Bengaluru', 92000.00, 6, '2020-02-14', 'neha.gupta@example.com'),
(111, 'Aditya Rao', 23, NULL, NULL, 38000.00, NULL, '2025-09-01', 'aditya.rao@example.com'),
(112, 'Pooja Gokhale', 33, 'HR', 'Pune', 68000.00, 7, NULL, 'pooja.gokhale@example.com'),
(113, 'Rakesh Pillai', 39, 'Sales', 'Kolkata', 81000.00, 11, '2015-10-30', 'rakesh.pillai@example.com'),
(114, 'Divya Chatterjee', 27, 'Engineering', 'Hyderabad', 76000.00, 4, '2022-08-18', 'divya.chatterjee@example.com'),
(115, 'Manish Tiwari', 52, 'Executive', 'Delhi', 195000.00, 24, '2002-01-10', 'manish.tiwari@example.com');
select * from emp_info;

select ucase(ename) ename,lcase(department) department from emp_info;
select ename,salary,salary*12 annual_sal from emp_info;
select * from emp_info where salary > (select avg(salary) from emp_info);
select * from emp_info where salary > 30000 and department='Engineering';
select * from emp_info where department in ('Executive','Engineering','Marketing');
select * from emp_info where department is null or experience is null;
select * from emp_info where ename like '%a';
select * from emp_info where ename like '_____';
select * from emp_info where experience > 2 and salary between 25000 and 50000;
select * from emp_info order by salary desc limit 5;
select * from emp_info where salary =(select max(salary) from emp_info where salary<(select max(salary) from emp_info ));
select * from emp_info order by salary desc limit 1,1;
select sum(salary) total_sal from emp_info;
select department,min(salary),max(salary),avg(salary) from emp_info group by department;
select department from emp_info group by department having count(*)>2;
select department,avg(salary) sal from emp_info group by department having sal>35000;
select department,count(*) total_emp,sum(salary) total_sal,avg(salary) avg_sal from emp_info where department is not null group by department;
select ename,date_format(joining_date,"%M") month_of_joining from emp_info;
select ename,timestampdiff(year,joining_date,curdate()) years_of_working from emp_info;
select * from emp_info where year(joining_date)=year(curdate());
update emp_info set salary=salary+(salary*10/100) where department='Operations';
