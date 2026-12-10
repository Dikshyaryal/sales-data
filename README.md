# Sales Data: EDA, Normalization and ER Diagram

## About the data
- 2,500 line items, 1,003 orders, 150 customers, 60 products
- Period: 2022-01-02 to 2024-12-26
- Total revenue: 3,296,364.59

## What I did
1. EDA (01_eda.sql): checked the data for missing values, duplicates and
   impossible values, and looked at revenue by category, customer, employee and month.
2. Normalization (02_normalization.sql): split the flat sales_data table into
   6 tables in 3NF: suppliers, employees, customers, products, orders, order_items.
3. Validation (03_validation.sql): checked that row counts and total revenue
   are the same before and after the split.
4. ER diagram (er_diagram.png): shows the tables and their relationships.

## Findings
- shipping_date is empty in 1,249 rows (about 50%): ...
- Revenue peaked in July 2022 and was lowest in February 2022.
- Other findings: ...

## Relationships
- One customer places many orders
- One employee handles many orders
- One supplier supplies many products
- One order has many order items
- One product appears in many order items
- ![ER diagram](er_diagram.png)
