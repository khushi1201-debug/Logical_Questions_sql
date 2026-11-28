create database student_info_db;
use student_info_db;
create table std_info(sid int primary key,sname varchar(250) not null,sage int check(sage>18),city varchar(100) default "pune",mobile_no bigint unique,dob date,created_at date default(curdate()));
INSERT INTO std_info (sid, sname, sage, city, mobile_no, dob, created_at) VALUES
(1, 'Aarav Sharma', 20, 'Mumbai', 9876543210, '2006-05-14', CURDATE()),
(2, 'Ananya Deshmukh', 19, DEFAULT, 9876543211, '2007-08-22', DEFAULT),
(3, 'Rohan Kulkarni', 22, 'Nagpur', 9876543212, '2004-02-10', '2026-11-20'),
(4, 'Priya Patil', 21, 'Nashik', 9876543213, '2005-11-30', DEFAULT),
(5, 'Vikram Joshi', 23, DEFAULT, 9876543214, '2003-07-19', CURDATE()),
(6, 'Sneha Nair', 20, 'Bengaluru', 9876543215, '2006-01-25', '2026-11-21'),
(7, 'Aditya Verma', 24, 'Delhi', 9876543216, '2002-09-03', DEFAULT),
(8, 'Kavya Menon', 19, 'Hyderabad', 9876543217, '2007-04-12', CURDATE()),
(9, 'Siddharth Jain', 22, DEFAULT, 9876543218, '2004-12-05', '2026-11-22'),
(10, 'Neha Gupta', 21, 'Ahmedabad', 9876543219, '2005-03-18', DEFAULT),
(11, 'Karan Malhotra', 25, 'Chandigarh', 9876543220, '2001-06-28', CURDATE()),
(12, 'Pooja Reddy', 20, 'Chennai', 9876543221, '2006-10-09', '2026-11-23'),
(13, 'Rahul Chavan', 23, 'Kolhapur', 9876543222, '2003-08-15', DEFAULT),
(14, 'Divya Iyer', 19, 'Kochi', 9876543223, '2007-02-27', CURDATE()),
(15, 'Manish Tiwari', 22, DEFAULT, 9876543224, '2004-05-01', DEFAULT);

select ucase(sname) name,lcase(city) city from std_info;
select sname,timestampdiff(year,dob,curdate()) age from std_info;
select * from std_info where sage>(select avg(sage) from std_info);
select * from std_info where sname like 'A%' and city='pune';
select * from std_info where city in ('Pune',"Mumbai","Nashik") and not sage < 22;
select ucase(sname) from std_info where mobile_no is null;
select * from std_info where dob is null or city is null;
select sname from std_info where sname like '_a%';
select sname,sage from std_info order by sage limit 3;
select sname,sage from std_info order by sage desc limit 2 offset 1;
select city,count(*) as total from std_info group by city;
select city from std_info group by city having count(city)>2;
select max(sage) maxmimum_age,min(sage) minimum_age,avg(sage) average_age from std_info;
select sname from std_info where sage between 21 and 25 and city <> 'pune';
select sname,dob,date_format(dob,'%M') month from std_info;
select sname,timestampdiff(day,dob,curdate()) no_of_days from std_info;
select * from std_info where month(dob)=month(curdate());
select sname from std_info where length(sname)=(select max(length(sname))from std_info);
update std_info set sage=sage+1 where city='Mumbai';
update std_info set city="pune" where city is null;