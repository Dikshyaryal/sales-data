use sales_3nf;

-- 1. inner join: who bought what
select o.order_id, o.order_date, c.customer_name, p.product_name, oi.quantity, oi.total_amount
from order_items oi
join orders o on o.order_id = oi.order_id
join customers c on c.customer_id = o.customer_id
join products p on p.product_id = oi.product_id
limit 20;

-- 2. revenue by supplier and category
select s.supplier_name, p.product_category, round(sum(oi.total_amount),2) as revenue
from order_items oi
join products p on p.product_id = oi.product_id
join suppliers s on s.supplier_id = p.supplier_id
group by s.supplier_name, p.product_category
order by revenue desc;

-- 3. revenue per employee
select e.employee_name, e.employee_dept, count(distinct o.order_id) as orders,
       round(sum(oi.total_amount),2) as revenue
from employees e
join orders o on o.employee_id = e.employee_id
join order_items oi on oi.order_id = o.order_id
group by e.employee_id, e.employee_name, e.employee_dept
order by revenue desc;

-- 4. left join: customers with no orders (empty = everyone ordered)
select c.customer_id, c.customer_name
from customers c
left join orders o on o.customer_id = c.customer_id
where o.order_id is null;

-- 5. left join: products never sold
select p.product_id, p.product_name
from products p
left join order_items oi on oi.product_id = p.product_id
where oi.row_id is null;

-- 6. cross join: every category with every payment method
select cat.product_category, pm.payment_method
from (select distinct product_category from products) cat
cross join (select distinct payment_method from orders) pm;

-- 7. self join: pairs of customers in the same city
select a.customer_name as customer_1, b.customer_name as customer_2, a.customer_city
from customers a
join customers b on a.customer_city = b.customer_city and a.customer_id < b.customer_id
limit 20;