create database pro_sal_db;
use pro_sal_db;
create table pro_info(pid int primary key,pname varchar(250) not null,category varchar(100),price int check(price>0),quantity int check(quantity>0),city varchar(100) default 'Pune',supplier varchar(100),manufacturing_date date,expiry_date date,created_at date);
INSERT INTO pro_info (
    pid, pname, category, price, quantity, city, supplier, manufacturing_date, expiry_date, created_at
) VALUES
(101, 'Wireless Mechanical Keyboard', 'Electronics', 4500, 25, 'Pune', 'TechNova Distributors', '2025-11-10', NULL, CURDATE()),
(102, 'Organic Honey 500g', 'Groceries', 350, 100, 'Mumbai', 'NatureFresh Foods', '2026-01-15', '2027-07-15', CURDATE()),
(103, 'Ergonomic Mesh Office Chair', 'Furniture', 8999, 12, 'Bengaluru', 'ComfortZone Seating', '2025-09-20', NULL, CURDATE()),
(104, 'Vitamin C Face Serum', 'Personal Care', 649, 50, 'Delhi', 'GlowCraft Labs', '2026-02-01', '2027-02-01', CURDATE()),
(105, 'Stainless Steel Water Bottle 1L', NULL, 499, 80, DEFAULT, 'SteelWorks India', '2025-12-05', NULL, CURDATE()),
(106, 'Whole Wheat Pasta 1kg', 'Groceries', 180, 150, 'Hyderabad', NULL, '2026-03-10', '2027-03-10', CURDATE()),
(107, '27-inch 4K IPS Monitor', 'Electronics', 24500, 8, 'Chennai', 'VisionTech Corp', '2026-01-22', NULL, CURDATE()),
(108, 'Cotton Running Socks (Pack of 3)', 'Apparel', 299, 200, 'Pune', 'ActiveWear Co', NULL, NULL, CURDATE()),
(109, 'Almond Milk Unsweetened 1L', 'Beverages', 220, 40, 'Mumbai', 'NatureFresh Foods', '2026-04-05', '2026-10-05', CURDATE()),
(110, 'Wooden Study Desk', 'Furniture', 11200, 5, 'Bengaluru', NULL, '2025-10-18', NULL, CURDATE()),
(111, 'Herbal Anti-Dandruff Shampoo', 'Personal Care', 320, 65, 'Kolkata', 'GlowCraft Labs', NULL, '2028-01-30', CURDATE()),
(112, 'USB-C Fast Charging Cable', NULL, 399, 120, 'Delhi', 'TechNova Distributors', '2026-02-14', NULL, CURDATE()),
(113, 'Roasted Arabica Coffee Beans 250g', 'Beverages', 550, 35, DEFAULT, 'BeanCraft Roasters', '2026-05-01', '2026-11-01', CURDATE()),
(114, 'Yoga Mat 6mm Non-Slip', 'Sports & Fitness', 850, 45, 'Ahmedabad', 'FitLife Gear', NULL, NULL, CURDATE()),
(115, 'LED Smart Desk Lamp', 'Electronics', 1499, 15, 'Hyderabad', NULL, '2026-03-18', NULL, CURDATE());
select * from pro_info;

select ucase(pname),lcase(category) from pro_info;
select pname,price,quantity*price stock_value from pro_info;
select * from pro_info where price>(select avg(price) from pro_info);
select * from pro_info where price between 500 and 5000;
select * from pro_info where category in ('Electronics','Clothing','Furniture');
select * from pro_info where category is null or supplier is null;
select * from pro_info where pname like 'S%' and price > 1000;
select * from pro_info where pname like '__a%';
select * from pro_info order by price desc limit 5;
select * from pro_info where price=(select min(price) from pro_info);
select category,count(category) from pro_info group by category;
select category,count(category) product from pro_info group by category having product >2;
select sum(price*quantity) total from pro_info;
select category,min(price),max(price),avg(price) from pro_info group by category;
select category,avg(price) avg_price from pro_info group by category having avg_price >2000;
select * from pro_info where quantity < 10 or expiry_date is null;
select pname,manufacturing_date,date_format(manufacturing_date,'%M') month from pro_info; 
select pname,expiry_date,datediff(expiry_date,curdate()) from pro_info;
select pname,expiry_date from pro_info where expiry_date<curdate();
update pro_info set price=price+(price*15/100) where category='Electronics';
