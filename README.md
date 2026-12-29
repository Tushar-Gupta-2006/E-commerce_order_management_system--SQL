# E-Commerce Order Management System

## Project Overview
This project is an **E-Commerce Order Management System** built using **MySQL**. It manages products, categories, customers, orders, order items, payments, and shipping details.

## Database Schema
The database (`ecommerce_db`) consists of 7 tables connected with Primary and Foreign Keys:

1. **Categories**: `category_id` (PK), `category_name`
2. **Products**: `product_id` (PK), `name`, `category_id` (FK), `price`, `stock_quantity`, `added_date`
3. **Customers**: `customer_id` (PK), `name`, `email`, `phone_number`, `address`, `registration_date`
4. **Orders**: `order_id` (PK), `customer_id` (FK), `order_date`, `total_amount`, `status`
5. **Order_Items**: `order_item_id` (PK), `order_id` (FK), `product_id` (FK), `quantity`, `subtotal`
6. **Payments**: `payment_id` (PK), `order_id` (FK), `payment_date`, `payment_method`, `payment_status`
7. **Shipping**: `shipping_id` (PK), `order_id` (FK), `shipping_date`, `delivery_date`, `shipping_status`

## Tasks Covered
1. CRUD Operations (Insert, Update, Delete)
2. SQL Clauses (`WHERE`, `HAVING`, `LIMIT`)
3. SQL Operators (`AND`, `OR`, `NOT`)
4. Sorting & Grouping (`ORDER BY`, `GROUP BY`)
5. Aggregate Functions (`SUM`, `AVG`, `COUNT`)
6. Primary & Foreign Key Relationships
7. Joins (`INNER`, `LEFT`, `RIGHT`, `FULL OUTER` using `UNION`)
8. Subqueries
9. Date & Time Functions (`MONTH`, `DATEDIFF`, `DATE_FORMAT`)
10. String Manipulation Functions (`UPPER`, `TRIM`, `COALESCE`)
11. Window Functions (`RANK()`, `SUM() OVER()`, `COUNT() OVER()`)
12. `CASE` Expressions (Customer `Loyalty_Status` and Product categorization)

## How to Run
1. Open MySQL Workbench or any MySQL client.
2. Open the `ecommerce_management.sql` file.
3. Run the script to create the database, insert sample data, and execute all queries.
