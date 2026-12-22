/*
PROJECT: E-COMMERCE SALES & CUSTOMER ANALYTICS
DATABASE: ecommerce_analytics
TOOL: MySQL Workbench

PROJECT OBJECTIVE:
Analyze e-commerce sales, customer purchasing behavior,
product performance, inventory, and order trends.

TABLES:
1. customers
2. categories
3. products
4. orders
5. order_items

AUTHOR: VYSHNAVI - K
*/
-- DATABASE CREATION --
create database ecommerce_analytics;
use ecommerce_analytics;

-- TABLES CREATION --
-- Customers table --
create table customers (
customer_id int primary key auto_increment,
customer_name varchar(100) not null,
email varchar(100) unique not null,
city varchar(50),
signup_date date );

-- Categories Table --
create table categories(
category_id int primary key auto_increment,
category_name varchar(100) unique not null);

-- Products Table --
create table products(
product_id int primary key auto_increment,
product_name varchar(100) not null,
category_id int,
price decimal(10,2) not null,
stock int default 0,
foreign key (category_id)
references categories(category_id)); 

-- Orders Table --
create table orders(
order_id int primary key auto_increment,
customer_id int not null,
order_date date not null,
order_status varchar(30) default 'pending',
payment_method varchar(30),
foreign key(customer_id)
references customers(customer_id));

-- Orders items Table --
create table order_items (
order_item_id int primary key auto_increment,
order_id int not null,
product_id int not null,
quantity int not null,
unit_price decimal(10,2) not null,
foreign key (order_id)
references orders(order_id),
foreign key (product_id)
references products(product_id));

-- DATA INSERTION --
-- Insertion into Customers table --
insert into customers (customer_name,email,city,signup_date)
values
('Aarav Sharma', 'aarav@gmail.com', 'Hyderabad', '2025-01-12'),
('Priya Reddy', 'priya@gmail.com', 'Bengaluru', '2025-02-18'),
('Rahul Verma', 'rahul@gmail.com', 'Mumbai', '2025-03-05'),
('Sneha Patel', 'sneha@gmail.com', 'Pune', '2025-03-22'),
('Arjun Kumar', 'arjun@gmail.com', 'Hyderabad', '2025-04-10'),
('Ananya Rao', 'ananya@gmail.com', 'Chennai', '2025-04-25'),
('Karthik Nair', 'karthik@gmail.com', 'Kochi', '2025-05-14'),
('Meera Joshi', 'meera@gmail.com', 'Delhi', '2025-06-02'),
('Vikram Singh', 'vikram@gmail.com', 'Jaipur', '2025-06-19'),
('Divya Ramesh', 'divya@gmail.com', 'Hyderabad', '2025-07-08'),
('Rohan Gupta', 'rohan@gmail.com', 'Kolkata', '2025-08-11'),
('Ishita Das', 'ishita@gmail.com', 'Mumbai', '2025-09-03'),
('Aditya Rao', 'aditya@gmail.com', 'Vijayawada', '2025-10-17'),
('Pooja Menon', 'pooja@gmail.com', 'Bengaluru', '2025-11-09'),
('Sanjay Reddy', 'sanjay@gmail.com', 'Warangal', '2025-12-01');

-- Insertion into Categories table --
insert into categories(category_name)
values
('Electronics'),
('Clothing'),
('Home and Kitchen'),
('Beauty'),
('Books'),
('Sports');

-- Insertion into Products table --
insert into products (product_name,category_id,price,stock)
values
-- electronics 
('Samsung Galaxy M35', 1, 18999.00, 25),
('Apple iPhone 15', 1, 59999.00, 12),
('HP Pavilion Laptop', 1, 62999.00, 10),
('Boat Airdopes 141', 1, 1299.00, 50),
('Sony Bluetooth Speaker', 1, 3499.00, 20),

-- Clothing
('Nike Running T-Shirt', 2, 999.00, 40),
('Levis Denim Jeans', 2, 2499.00, 30),
('Cotton Kurti', 2, 799.00, 45),
('Formal Shirt', 2, 1199.00, 35),
('Winter Jacket', 2, 2999.00, 15),

-- Home and Kitchen
('Prestige Pressure Cooker', 3, 2199.00, 20),
('Philips Mixer Grinder', 3, 3499.00, 18),
('Milton Water Bottle', 3, 499.00, 60),
('Electric Kettle', 3, 1299.00, 25),
('Non Stick Cookware Set', 3, 2799.00, 12),

-- Beauty
('Lakme Face Cream', 4, 399.00, 50),
('Maybelline Mascara', 4, 599.00, 35),
('Nivea Body Lotion', 4, 299.00, 55),
('Minimalist Serum', 4, 699.00, 40),
('Mamaearth Face Wash', 4, 249.00, 45),

-- Books
('Atomic Habits', 5, 499.00, 30),
('The Alchemist', 5, 299.00, 40),
('Rich Dad Poor Dad', 5, 399.00, 25),
('Ikigai', 5, 350.00, 35),
('The Psychology of Money', 5, 450.00, 28),

-- Sports
('Yonex Badminton Racket', 6, 1899.00, 15),
('Cosco Football', 6, 899.00, 25),
('Yoga Mat', 6, 699.00, 40),
('Dumbbell Set', 6, 1499.00, 20),
('Skipping Rope', 6, 299.00, 50);

-- Insertion into Orders table --
insert into orders (customer_id,order_date,order_status,payment_method)
values
(1, '2026-01-05', 'Delivered', 'UPI'),
(2, '2026-01-08', 'Delivered', 'Credit Card'),
(3, '2026-01-12', 'Shipped', 'Debit Card'),
(4, '2026-01-15', 'Cancelled', 'UPI'),
(5, '2026-01-20', 'Delivered', 'Cash'),

(1, '2026-02-02', 'Delivered', 'UPI'),
(6, '2026-02-05', 'Delivered', 'Credit Card'),
(7, '2026-02-10', 'Processing', 'Debit Card'),
(8, '2026-02-14', 'Delivered', 'UPI'),
(9, '2026-02-19', 'Returned', 'Credit Card'),

(10, '2026-03-01', 'Delivered', 'UPI'),
(2, '2026-03-04', 'Delivered', 'Cash'),
(11, '2026-03-09', 'Shipped', 'Credit Card'),
(12, '2026-03-13', 'Delivered', 'Debit Card'),
(3, '2026-03-18', 'Delivered', 'UPI'),

(13, '2026-04-02', 'Processing', 'Credit Card'),
(14, '2026-04-07', 'Delivered', 'UPI'),
(5, '2026-04-11', 'Delivered', 'Debit Card'),
(15, '2026-04-16', 'Cancelled', 'Cash'),
(6, '2026-04-21', 'Delivered', 'UPI'),

(7, '2026-05-03', 'Delivered', 'Credit Card'),
(8, '2026-05-08', 'Shipped', 'UPI'),
(9, '2026-05-12', 'Delivered', 'Debit Card'),
(10, '2026-05-17', 'Delivered', 'Cash'),
(11, '2026-05-22', 'Returned', 'UPI'),

(12, '2026-06-01', 'Delivered', 'Credit Card'),
(13, '2026-06-06', 'Delivered', 'UPI'),
(14, '2026-06-11', 'Processing', 'Debit Card'),
(15, '2026-06-16', 'Delivered', 'Cash'),
(4, '2026-06-21', 'Delivered', 'UPI');

-- Insertion into order items table --
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 18999),
(1, 4, 2, 1299),

(2, 6, 2, 999),
(2, 21, 1, 499),

(3, 2, 1, 59999),
(3, 5, 1, 3499),

(4, 8, 2, 799),

(5, 11, 1, 2199),
(5, 13, 2, 499),

(6, 3, 1, 62999),
(6, 19, 1, 699),

(7, 7, 1, 2499),
(7, 22, 2, 299),

(8, 12, 1, 3499),
(8, 14, 1, 1299),

(9, 16, 2, 399),
(9, 20, 1, 249),

(10, 26, 1, 1899),
(10, 27, 2, 899),

(11, 9, 2, 1199),
(11, 10, 1, 2999),

(12, 23, 1, 399),
(12, 24, 2, 350),

(13, 15, 1, 2799),
(13, 28, 2, 699),

(14, 17, 2, 599),
(14, 18, 1, 299),

(15, 30, 3, 299),
(15, 29, 1, 1499),

(16, 1, 1, 18999),
(16, 21, 2, 499),

(17, 25, 1, 450),
(17, 22, 1, 299),

(18, 2, 1, 59999),
(18, 4, 1, 1299),

(19, 8, 1, 799),

(20, 12, 1, 3499),
(20, 13, 3, 499),

(21, 5, 2, 3499),
(21, 26, 1, 1899),

(22, 6, 1, 999),
(22, 7, 1, 2499),

(23, 11, 1, 2199),
(23, 14, 2, 1299),

(24, 19, 2, 699),
(24, 20, 2, 249),

(25, 3, 1, 62999),
(25, 10, 1, 2999),

(26, 16, 1, 399),
(26, 17, 1, 599),

(27, 27, 2, 899),
(27, 28, 1, 699),

(28, 9, 1, 1199),
(28, 15, 1, 2799),

(29, 23, 2, 399),
(29, 24, 1, 350),

(30, 29, 2, 1499),
(30, 30, 2, 299);

-- DATA VALIDATION --
show tables;
select * from customers;
select count(*) as total_customers
from customers;
select * from categories;
select count(*) as total_categories 
from categories;
select count(*) as total_order_items 
from order_items;
select * from order_items;
select order_id, 
sum(quantity*unit_price) as order_total
from order_items
group by order_id
order by order_total desc;

-- BASIC DATA AND AGGREGATE ANALYSIS --
select * from products;
select round(avg(stock),2),product_id
from products;
select min(price) 
from products;
select customer_id,customer_name
from customers;
select count(*) as total_orders from orders;
select * from orders;
select order_status,count(*) as total_orders 
from orders
group by order_status; 
select * from products
where price>2000;
select * from products
where stock >=30;
select * from products
order by price desc;
select * from products
where price between 500 and 2000;
select product_name,product_id
from products;
select * from products 
where category_id=1; 
select * from products
order by price desc
limit 5;
select * from products 
where price<1000 and stock>20;

-- CATEGORY ANALYSIS --
select category_id,round(avg(price),2)
from products
group by category_id;
select category_id, count(product_id) 
from products
group by category_id
having count(product_id)>4;
select payment_method,count(payment_method) as total
from orders
group by payment_method
order by total desc;

-- CUSTOMER AND SALES ANALYSIS --
-- Customers who have placed orders --
select c.customer_id,
c.customer_name,
c.city,
o.order_id,
o.order_date,
o.order_status
from customers c
inner join orders o
on c.customer_id=o.customer_id;
-- total spending by each customer --
select c.customer_id,
c.customer_name,
sum(oi.quantity*oi.unit_price) as total_spent
from customers c 
inner join orders o
on c.customer_id=o.order_id
inner join order_items oi
on o.order_id=oi.order_id
group by c.customer_id,c.customer_name
order by total_spent desc;
-- customers who haven't placed any others --
select c.customer_id,
c.customer_name,
c.city
from customers c
left join orders o
on c.customer_id=o.customer_id
where o.order_id is null;
-- frequent buyers --
select c.customer_id,
count(o.order_id) as total_orders
from customers c
inner join orders o on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name
order by total_orders desc;
-- verification of exact count
select count(*) as total_customers,
sum(total_orders) as total_orders
from (
select c.customer_id,
count(o.order_id) as total_orders
from customers c
inner join orders o 
on c.customer_id=o.customer_id
group by c.customer_id
)as customer_orders;
-- Which product category generates highest revenue --
select ca.category_name,
sum(oi.quantity * oi.unit_price) as total_revenue
from categories ca
inner join products p
on ca.category_id=p.category_id
inner join order_items oi
on p.product_id=oi.product_id
inner join orders o
on oi.order_id=o.order_id
group by ca.category_id,ca.category_name
order by total_revenue desc;
-- Revenue generated by each city --
select c.city,
sum(oi.quantity*oi.unit_price) as total_revenue
from customers c
inner join orders o 
on c.customer_id=o.customer_id
inner join order_items oi
on o.order_id=oi.order_id
group by c.city
order by total_revenue desc;
-- Most popular products --
select p.product_name,
sum(oi.quantity) as total_quantites_sold
from products p
inner join order_items oi
on p.product_id=oi.product_id
group by p.product_name,p.product_id
order by total_quantites_sold desc
limit 5;
-- Find completed vs pending orders --
select order_status,
count(*) as total_orders
from orders
group by order_status
order by total_orders desc;
-- Average Order Value (AOV) --
select round(sum(quantity*unit_price)/count(distinct order_id),2) 
as average_order_value
from order_items;
-- highest value order --
select order_id,
sum(quantity*unit_price) as order_value
from order_items
group by order_id
order by order_value desc
limit 1;
-- Customer who placed this order --
select c.customer_id,
c.customer_name,
c.city,
sum(oi.quantity*oi.unit_price) as value
from customers c
inner join orders o
on c.customer_id=o.customer_id
inner join order_items oi
on o.order_id=oi.order_id
where o.order_id=25
group by c.customer_id,
c.customer_name,
c.city,
o.order_id;
-- each customer's most recent order --
select c.customer_name,
c.city,
max(o.order_date) as latest_order
from customers c
inner join orders o
on c.customer_id=o.customer_id
group by c.customer_name,
c.customer_id,
c.city
order by latest_order desc;
-- First order date in the business --
select min(order_date) as first_order,
max(order_date) as latest_order
from orders; 
-- Business Question:
-- Which month generated the highest revenue?
-- Monthly Revenue analysis --
select 
date_format(o.order_date,'%Y-%m') as order_month,
sum(oi.quantity*oi.unit_price) as monthly_revenue
from orders o
inner join order_items oi
on o.order_id=oi.order_id
group by date_format(o.order_date,'%Y-%m')
order by order_month;
-- Revenue by payment method --
select o.payment_method,
sum(oi.quantity*oi.unit_price) as total_revenue
from orders o
inner join order_items oi
on o.order_id = oi.order_id
group by o.payment_method
order by total_revenue desc;
-- Average product price by category --
select ca.category_id,
ca.category_name,
round(avg(p.price),2) as average_price
from categories ca
inner join products p
on ca.category_id=p.category_id
group by ca.category_id,ca.category_name
order by average_price desc;
-- Business Question:
-- Which products need inventory replenishment?
-- Low stock products --
select product_name,
stock,price
from products
where stock<20
order by stock asc;
-- Total iventory value --
select sum(stock*price) as inventory_value
from products;
-- Business Question:
-- Who are the highest-spending customers?
-- Top 5 customers by spending --
select c.customer_name,
c.city,
sum(oi.quantity*oi.unit_price) as total_spent
from customers c
inner join orders o
on c.customer_id=o.customer_id
inner join order_items oi
on o.order_id=oi.order_id
group by c.customer_id,
c.customer_name,
c.city
order by total_spent desc
limit 5;
-- Customer purchase frequency --
select 
c.customer_name,
count(distinct o.order_id) as total_orders,
case
	when count(distinct o.order_id)>=3 then 'Frequent'
	when count(distinct o.order_id)=2 then 'Regular'
	else 'Occasional'
end as customer_type
from customers c
left join orders o
on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name
order by total_orders desc;
-- Order delivery rate --
select 
count(*) as total_orders,
sum(case when order_status='Delivered' then 1 else 0 end) as delivered_orders,
round(
sum(case when order_status='Delivered' then 1 else 0 end) *100.0 /count(*),2) 
as delivery_percentage
from orders;
-- Order Cancellation rate --
select count(*) as total_orders,
sum(case when order_status='Cancelled' then 1 else 0 end) as cancelled_orders,
round(
sum(case when order_status='Cancelled' then 1 else 0 end)*100.0/count(*),2)
as cancellation_percentage
from orders;
-- Order return rate --
select count(*) as total_orders,
sum(case when order_status='Returned' then 1 else 0 end) as returned_orders,
round(
sum(case when order_status='Returned' then 1 else 0 end)*100.0/count(*),2)
as return_percentage
from orders;

-- REVENUE ANALYSIS --
-- Business Question:
-- What is the total revenue generated by the e-commerce business?
-- total revenue --
select sum(quantity*unit_price) as total_revenue
from order_items;
-- Revenue by order status --
select
o.order_status,
count(distinct o.order_id) as total_orders,
sum(oi.quantity*oi.unit_price) as total_revenue
from orders o
inner join order_items oi
on o.order_id=oi.order_id
group by o.order_status
order by total_revenue desc;

-- FINAL DATA VALIDATION -- 
select c.customer_name,
sum(oi.quantity*oi.unit_price) as total_customer_spending
from customers c
join orders o
on c.customer_id=o.customer_id
join order_items oi
on o.order_id=oi.order_id
where c.customer_id=(
select customer_id
from orders
where order_id=25)
group by c.customer_id,c.customer_name;
select sum(customer_spending) as total_customer_spending
from(
select c.customer_id,
sum(oi.quantity*oi.unit_price) as customer_spending
from customers c
inner join orders o on c.customer_id=o.customer_id
inner join order_items oi
on o.order_id=oi.order_id
group by c.customer_id
) as customer_totals;

describe customers;
describe categories;
describe products;
describe orders;
describe order_items;
show databases;