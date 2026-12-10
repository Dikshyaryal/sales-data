create database sales_3nf;
use sales_3nf;

-- suppliers
create table suppliers (
  supplier_id int primary key,
  supplier_name varchar(100),
  supplier_country varchar(50)
);

-- employees
create table employees (
  employee_id int primary key,
  employee_name varchar(100),
  employee_dept varchar(50)
);

-- customers
create table customers (
  customer_id int primary key,
  customer_name varchar(100),
  customer_email varchar(100),
  customer_phone varchar(50),
  customer_city varchar(50),
  customer_state varchar(50),
  customer_country varchar(100)
);

-- products
create table products (
  product_id int primary key,
  product_name varchar(100),
  product_category varchar(50),
  unit_price decimal(10,2),
  supplier_id int,
  foreign key (supplier_id) references suppliers(supplier_id)
);

-- orders
create table orders (
  order_id int primary key,
  order_date date,
  customer_id int,
  employee_id int,
  payment_method varchar(30),
  order_status varchar(20),
  foreign key (customer_id) references customers(customer_id),
  foreign key (employee_id) references employees(employee_id)
);

-- order items
create table order_items (
  row_id int primary key,
  order_id int,
  product_id int,
  quantity int,
  discount_pct decimal(5,2),
  total_amount decimal(10,2),
  shipping_date date,
  foreign key (order_id) references orders(order_id),
  foreign key (product_id) references products(product_id)
);

-- load data, parent tables first
insert into suppliers
select supplier_id, max(supplier_name), max(supplier_country)
from sales_project.sales_data
group by supplier_id;

insert into employees
select employee_id, max(employee_name), max(employee_dept)
from sales_project.sales_data
group by employee_id;

insert into customers
select customer_id, max(customer_name), max(customer_email), max(customer_phone),
       max(customer_city), max(customer_state), max(customer_country)
from sales_project.sales_data
group by customer_id;

insert into products
select product_id, max(product_name), max(product_category), max(unit_price), max(supplier_id)
from sales_project.sales_data
group by product_id;

insert into orders
select order_id, max(order_date), max(customer_id), max(employee_id), max(payment_method), max(order_status)
from sales_project.sales_data
group by order_id;

insert into order_items
select row_id, order_id, product_id, quantity, discount_pct, total_amount, shipping_date
from sales_project.sales_data;
