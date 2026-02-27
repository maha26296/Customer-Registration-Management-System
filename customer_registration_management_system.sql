create database customer_registration_management_system
use customer_registration_management_system
create table customers (
    customer_id int primary key auto_increment,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100) unique,
    phone varchar(15),
    gender varchar(10),
    city varchar(50),
    created_at date
)
create table login (
    login_id int primary key auto_increment,
    customer_id int,
    username varchar(50) unique,
    password varchar(100),
    foreign key (customer_id) references customers(customer_id)
)

create table categories (
    category_id int primary key auto_increment,
    category_name varchar(50)
)

create table products (
    product_id int primary key auto_increment,
    product_name varchar(100),
    category_id int,
    price decimal(10,2),
    stock int,
    foreign key (category_id) references categories(category_id)
)

create table orders (
    order_id int primary key auto_increment,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id)
)

create table order_details (
    order_detail_id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int,
    price decimal(10,2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
)

create table payments (
    payment_id int primary key auto_increment,
    order_id int,
    payment_date DATE,
    payment_method varchar(50),
    amount decimal(10,2),
    foreign key (order_id) references orders(order_id)
)

create table shipping (
    shipping_id int primary key auto_increment,
    order_id int,
    shipping_address text,
    shipping_status varchar(50),
    foreign key (order_id) references orders(order_id)
)

create table reviews (
    review_id int primary key auto_increment,
    customer_id int,
    product_id int,
    rating int,
    comment text,
    foreign key (customer_id) references customers(customer_id),
    foreign key (product_id) references products(product_id)
)

create table admin (
    admin_id int primary key auto_increment,
    admin_name varchar(50),
    email varchar(100),
    role varchar(50)
)

insert into customers (first_name,last_name,email,phone,gender,city,created_at) values
('Arun','Kumar','arun@gmail.com','9871111111','Male','Chennai','2025-01-01'),
('Priya','Raj','priya@gmail.com','9872222222','Female','Madurai','2025-01-02'),
('Karthik','M','karthik@gmail.com','9873333333','Male','Coimbatore','2025-01-03'),
('Divya','S','divya@gmail.com','9874444444','Female','Trichy','2025-01-04'),
('Vijay','R','vijay@gmail.com','9875555555','Male','Salem','2025-01-05'),
('Meena','P','meena@gmail.com','9876666666','Female','Erode','2025-01-06'),
('Rahul','T','rahul@gmail.com','9877777777','Male','Chennai','2025-01-07'),
('Sneha','L','sneha@gmail.com','9878888888','Female','Madurai','2025-01-08'),
('Ajay','K','ajay@gmail.com','9879999999','Male','Chennai','2025-01-09'),
('Anu','R','anu@gmail.com','9870000000','Female','Trichy','2025-01-10')

insert into login (customer_id, username, password) values
(1,'arun123','pass1'),
(2,'priya123','pass2'),
(3,'karthik123','pass3'),
(4,'divya123','pass4'),
(5,'vijay123','pass5'),
(6,'meena123','pass6'),
(7,'rahul123','pass7'),
(8,'sneha123','pass8'),
(9,'ajay123','pass9'),
(10,'anu123','pass10')


select * from customers
select customer_id from customers

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE login;
TRUNCATE TABLE customers;

SET FOREIGN_KEY_CHECKS = 1;

select * from login

insert into categories (category_name) values
('Electronics'),('Clothing'),('Books'),('Home Appliances'),('Sports')

select * from categories

insert into products (product_name,category_id,price,stock) values
('Laptop',1,55000,10),
('Mobile',1,20000,20),
('T-shirt',2,500,50),
('Jeans',2,1200,30),
('Novel',3,300,40),
('Mixer',4,2500,15),
('Football',5,800,25),
('Washing Machine',4,18000,5),
('Tablet',1,15000,12),
('Shoes',2,2000,35)

select * from products

insert into orders (customer_id,order_date,total_amount) values
(1,'2025-02-01',55000),
(2,'2025-02-02',20000),
(3,'2025-02-03',1500),
(4,'2025-02-04',2500),
(5,'2025-02-05',800),
(6,'2025-02-06',18000),
(7,'2025-02-07',300),
(8,'2025-02-08',2000),
(9,'2025-02-09',15000),
(10,'2025-02-10',1200)

select * from orders

insert into order_details (order_id, product_id, quantity, price) values
(1,1,1,55000),
(2,2,1,20000),
(3,3,2,1000),
(4,6,1,2500),
(5,7,1,800),
(6,8,1,18000),
(7,5,1,300),
(8,10,1,2000),
(9,9,1,15000),
(10,4,1,1200)

select * from order_details

insert into payments (order_id, payment_date, payment_method, amount) values
(1,'2025-02-01','Credit Card',55000),
(2,'2025-02-02','UPI',20000),
(3,'2025-02-03','Debit Card',1500),
(4,'2025-02-04','Cash',2500),
(5,'2025-02-05','UPI',800),
(6,'2025-02-06','Credit Card',18000),
(7,'2025-02-07','Cash',300),
(8,'2025-02-08','Debit Card',2000),
(9,'2025-02-09','UPI',15000),
(10,'2025-02-10','Credit Card',1200)

select * from payments

insert into shipping (order_id, shipping_address, shipping_status) values
(1,'Chennai - Anna Nagar','Delivered'),
(2,'Madurai - KK Nagar','Delivered'),
(3,'Coimbatore - RS Puram','Shipped'),
(4,'Trichy - Srirangam','Delivered'),
(5,'Salem - Fairlands','Pending'),
(6,'Erode - Perundurai','Delivered'),
(7,'Chennai - T Nagar','Delivered'),
(8,'Madurai - Anna Nagar','Shipped'),
(9,'Chennai - Velachery','Delivered'),
(10,'Trichy - Cantonment','Pending')

select * from shipping

insert into reviews (customer_id, product_id, rating, comment) values
(1,1,5,'Excellent Laptop'),
(2,2,4,'Good Mobile'),
(3,3,3,'Average Quality'),
(4,6,5,'Very Useful'),
(5,7,4,'Nice Product'),
(6,8,5,'Worth the Price'),
(7,5,4,'Interesting Book'),
(8,10,3,'Comfortable Shoes'),
(9,9,5,'Great Tablet'),
(10,4,4,'Good Jeans')

select * from reviews

insert into admin (admin_name, email, role) values
('Admin1','admin1@gmail.com','Manager'),
('Admin2','admin2@gmail.com','Support'),
('Admin3','admin3@gmail.com','Inventory'),
('Admin4','admin4@gmail.com','Sales'),
('Admin5','admin5@gmail.com','Super Admin')

select * from admin


select * from customers

select * from customers where city="Chennai"

select count(*) as total_customers from customers

select max(total_amount) as high_order_amount from orders

select sum(amount) as total_sales from payments

select * from products where stock<10

select customer_id from orders 

select a.customer_id,b.order_id,c.*
from customers as a 
left join orders as b on a.customer_id=b.customer_id
left join order_details as c on b.order_id=c.order_id

select a.customer_id,b.order_id,c.*
from customers as a 
left join orders as b on a.customer_id=b.customer_id
left join payments as c on b.order_id=c.order_id

select a.*,b.category_name
from products as a
left join categories as b on a.category_id=b.category_id

select b.customer_id,count(a.order_id)as total_count
from orders as a
inner join customers as b on a.customer_id=b.customer_id group by b.customer_id

select * from customers limit 3

select Avg(price)as average_product_price from products

select b.product_id,sum(a.quantity * a.price)as total_revenue,c.category_name 
from order_details as a
inner join products as b on a.product_id=b.product_id
inner join categories as c on b.product_id=c.category_id group by a.product_id

select * from orders where month(order_date)=2
or
select * from orders where order_date between '2025-02-01' and '2025-02-10'

select a.customer_id,b.order_id
from customers as a
left join orders as b on a.customer_id=b.customer_id where order_id=0
or
select a.customer_id,b.order_id
from customers as a
left join orders as b on a.customer_id=b.customer_id where b.order_id is null

update products set stock=99 where category_id=1
select * from products 

delete from customers where customer_id not in (select customer_id from orders)
select * from customers where customer_id not in (select customer_id from orders)

select * from products where product_id in (select product_id from reviews where rating=5)

select * from orders order by order_date desc limit 1

select payment_method,sum(amount)as total_amount from payments group by payment_method

select a.customer_id,a.first_name,b.* 
from customers as a
left join reviews as b on a.customer_id=b.customer_id

select b.product_name,max(a.rating) as highest_rating_product
from reviews as a 
left join products as b on a.product_id=b.product_id group by b.product_name

select * from shipping where shipping_status='pending' 

select * from admin

select city,count(*)as duplicate_city from customers group by city having count(*)>1

select a.order_date,count(b.shipping_status)
from orders as a
left join shipping as b on a.order_id=b.order_id where b.shipping_status="delivered" group by a.order_date having count(b.shipping_status) 

select month(a.order_date)as mont,sum(b.quantity * b.price) as total_sales
from orders as a
inner join order_details as b on a.order_id=b.order_id group by month(a.order_date) order by mont

select a.*,b.product_name
from order_details as a
left join products as b on a.product_id=b.product_id

select customer_id,count(order_id)as total_orders
from orders group by customer_id having count(order_id) >2

create view customer_summary as select * from customers
select * from customer_summary