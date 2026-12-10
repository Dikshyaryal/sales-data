USE sales_project;

-- impossible values 
SELECT SUM(quantity<=0) AS bad_qty, SUM(unit_price<=0) AS bad_price,
       SUM(total_amount<0) AS neg_total, SUM(shipping_date<order_date) AS shipped_before_ordered,
       MIN(discount_pct) AS min_disc, MAX(discount_pct) AS max_disc
FROM sales_data;

-- duplicate order or product lines 
SELECT COUNT(*) AS duplicate_lines FROM
 (SELECT order_id, product_id FROM sales_data GROUP BY order_id, product_id HAVING COUNT(*)>1) x;

-- total_amount
SELECT SUM(ABS(total_amount - quantity*unit_price*(1-discount_pct/100))>0.01) AS mismatch_if_discount_is_percent,
       SUM(ABS(total_amount - quantity*unit_price*(1-discount_pct))>0.01) AS mismatch_if_discount_is_fraction,
       SUM(ABS(total_amount - quantity*unit_price)>0.01) AS mismatch_if_no_discount
FROM sales_data;

-- empty shipping_date
SELECT order_status, COUNT(*) AS line_count, SUM(shipping_date IS NULL) AS no_shipping_date
FROM sales_data GROUP BY order_status;

-- category values
SELECT payment_method, COUNT(*) FROM sales_data GROUP BY payment_method;
SELECT order_status, COUNT(*) FROM sales_data GROUP BY order_status;
SELECT customer_country, COUNT(*) FROM sales_data GROUP BY customer_country;

--  revenue by category, top customers, revenue by employee
SELECT product_category, ROUND(SUM(total_amount),2) AS revenue FROM sales_data GROUP BY product_category ORDER BY revenue DESC;
SELECT customer_id, customer_name, ROUND(SUM(total_amount),2) AS revenue FROM sales_data GROUP BY customer_id, customer_name ORDER BY revenue DESC LIMIT 10;
SELECT employee_id, employee_name, ROUND(SUM(total_amount),2) AS revenue FROM sales_data GROUP BY employee_id, employee_name ORDER BY revenue DESC;