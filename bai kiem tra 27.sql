create database minimart_report_db;
use minimart_report_db;

create table customers (
    id int primary key auto_increment,
    full_name varchar(100),
    phone varchar(15),
    address varchar(100),
    customer_type enum('normal','vip')
);

create table products (
    id int primary key auto_increment,
    product_name varchar(100),
    category varchar(50),
    price int,
    stock int
);

create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    status enum('completed','cancelled'),
    foreign key (customer_id) references customers(id)
);

create table order_details (
    id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int,
    total_price int,
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);

insert into customers (full_name, phone, address, customer_type) values
('nguyễn văn a','0901','hà nội','vip'),
('trần thị b','0902','hải phòng','normal'),
('lê văn c','0903','đà nẵng','vip'),
('phạm thị d','0904','hà nội','normal'),
('hoàng văn e','0905','hcm','normal');

insert into products (product_name, category, price, stock) values
('coca cola','nước giải khát',15000,50),
('pepsi','nước giải khát',15000,40),
('trà xanh','nước giải khát',12000,30),
('bánh mì','thực phẩm',20000,20),
('sữa tươi','thực phẩm',30000,15),
('táo','thực phẩm',25000,25),
('dầu gội','gia dụng',80000,10),
('nước rửa chén','gia dụng',50000,12);

insert into orders (customer_id, order_date, status) values
(1,'2024-01-01','completed'),
(2,'2024-01-02','completed'),
(3,'2024-01-03','cancelled'),
(1,'2024-01-04','completed'),
(4,'2024-01-05','completed');

insert into order_details (order_id, product_id, quantity, total_price) values
(1,1,2,30000),
(1,4,1,20000),
(2,2,3,45000),
(2,5,1,30000),
(3,3,1,12000),
(4,1,5,75000),
(4,6,2,50000),
(5,7,1,80000),
(5,8,1,50000);

-- 1. tổng doanh thu chỉ tính đơn completed
select sum(od.total_price) as total_revenue
from orders o
join order_details od on o.id = od.order_id
where o.status = 'completed';

-- 2. thống kê theo danh mục
select 
    category,
    count(*) as total_products,
    avg(price) as avg_price
from products
group by category;

-- 3. khách hàng chi tiêu > 500000
select 
    c.full_name,
    sum(od.total_price) as total_spent
from customers c
join orders o on c.id = o.customer_id
join order_details od on o.id = od.order_id
where o.status = 'completed'
group by c.id, c.full_name
having sum(od.total_price) > 500000;

-- 4. sản phẩm có giá > trung bình toàn hệ thống
select *
from products
where price > (
    select avg(price)
    from products
);