-- split lose check
SELECT
 (SELECT COUNT(*) FROM sales_project.sales_data) AS source_lines,
 (SELECT COUNT(*) FROM sales_3nf.order_items)    AS new_order_items,
 (SELECT COUNT(DISTINCT order_id) FROM sales_project.sales_data) AS source_orders,
 (SELECT COUNT(*) FROM sales_3nf.orders)         AS new_orders,
 (SELECT COUNT(DISTINCT customer_id) FROM sales_project.sales_data) AS source_customers,
 (SELECT COUNT(*) FROM sales_3nf.customers)      AS new_customers,
 (SELECT COUNT(DISTINCT product_id) FROM sales_project.sales_data) AS source_products,
 (SELECT COUNT(*) FROM sales_3nf.products)       AS new_products;

-- revenue check
SELECT (SELECT ROUND(SUM(total_amount),2) FROM sales_project.sales_data) AS source_revenue,
       (SELECT ROUND(SUM(total_amount),2) FROM sales_3nf.order_items)    AS new_revenue;

-- conflicting details check
SELECT 'customers' AS tbl, COUNT(*) AS conflicts FROM
 (SELECT customer_id FROM sales_project.sales_data GROUP BY customer_id
  HAVING COUNT(DISTINCT customer_name)>1 OR COUNT(DISTINCT customer_email)>1
      OR COUNT(DISTINCT customer_city)>1 OR COUNT(DISTINCT customer_country)>1) a
UNION ALL SELECT 'products', COUNT(*) FROM
 (SELECT product_id FROM sales_project.sales_data GROUP BY product_id
  HAVING COUNT(DISTINCT product_name)>1 OR COUNT(DISTINCT unit_price)>1
      OR COUNT(DISTINCT supplier_id)>1) b
UNION ALL SELECT 'orders', COUNT(*) FROM
 (SELECT order_id FROM sales_project.sales_data GROUP BY order_id
  HAVING COUNT(DISTINCT order_date)>1 OR COUNT(DISTINCT customer_id)>1
      OR COUNT(DISTINCT employee_id)>1 OR COUNT(DISTINCT order_status)>1) c
UNION ALL SELECT 'employees', COUNT(*) FROM
 (SELECT employee_id FROM sales_project.sales_data GROUP BY employee_id
  HAVING COUNT(DISTINCT employee_name)>1 OR COUNT(DISTINCT employee_dept)>1) d;