# Order Digger - MySQL Database Project

## Overview

Order Digger is a simple MySQL database project that demonstrates the use of SQL Data Definition Language (DDL), Data Manipulation Language (DML), aggregate functions, joins, filtering, sorting, and foreign key relationships.

The project manages customers, orders, products, and order details for a basic order management system.

---

## Database Name

```sql
order_digger
```

---

## Tables

### 1. Customers

Stores customer information.

| Column | Data Type |
|---------|-----------|
| customer_id | INT (Primary Key, Auto Increment) |
| name | VARCHAR(20) |
| email | VARCHAR(50) |
| address | VARCHAR(255) |

Operations Performed

- Create table
- Insert records
- Update customer address
- Delete customer
- Retrieve customers by name

---

### 2. Orders

Stores customer orders.

| Column | Data Type |
|---------|-----------|
| order_id | INT (Primary Key, Auto Increment) |
| customer_id | INT (Foreign Key) |
| order_date | DATE |
| total_amount | INT |

Foreign Key

```
customer_id → customers(customer_id)
ON DELETE SET NULL
```

Operations Performed

- Create table
- Insert sample orders
- Retrieve orders of a specific customer
- Update order amount
- Delete an order
- Retrieve orders from the last 30 days
- Find highest, lowest, and average order amount

---

### 3. Products

Stores product information.

| Column | Data Type |
|---------|-----------|
| product_id | INT (Primary Key) |
| product_name | VARCHAR(30) |
| price | INT |
| stock | INT |

Operations Performed

- Create table
- Insert products
- Update product price
- Delete products with zero stock
- Retrieve products within a price range
- Retrieve the most expensive and cheapest products

---

### 4. OrderDetails

Stores information about products included in each order.

| Column | Data Type |
|---------|-----------|
| OrderDetailID | INT (Primary Key) |
| OrderID | INT |
| ProductID | INT (Foreign Key) |
| Quantity | INT |
| SubTotal | DECIMAL(10,2) |

Foreign Key

```
ProductID → products(product_id)
```

Operations Performed

- Create table
- Insert order details
- Retrieve products of a specific order
- Calculate total revenue
- Find the top 3 most ordered products
- Count how many times a product has been sold

---

## SQL Concepts Used

### DDL (Data Definition Language)

- CREATE DATABASE
- CREATE TABLE

### DML (Data Manipulation Language)

- INSERT
- UPDATE
- DELETE

### DQL (Data Query Language)

- SELECT
- WHERE
- BETWEEN
- ORDER BY
- LIMIT

### Aggregate Functions

- SUM()
- AVG()
- MAX()
- MIN()
- COUNT()

### Joins

- INNER JOIN

### Constraints

- PRIMARY KEY
- FOREIGN KEY
- AUTO_INCREMENT

### Date Functions

- CURDATE()
- INTERVAL

---

## Sample Queries

### Retrieve Orders from Last 30 Days

```sql
SELECT *
FROM orders
WHERE order_date >= CURDATE() - INTERVAL 30 DAY;
```

---

### Find Highest, Lowest and Average Order Amount

```sql
SELECT
MAX(total_amount) AS highest_amount,
MIN(total_amount) AS lowest_amount,
AVG(total_amount) AS average_amount
FROM orders;
```

---

### Retrieve Most Expensive and Cheapest Product

```sql
SELECT *
FROM products
WHERE price = (SELECT MAX(price) FROM products)
OR price = (SELECT MIN(price) FROM products);
```

---

### Calculate Total Revenue

```sql
SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;
```

---

### Top 3 Most Ordered Products

```sql
SELECT
p.product_name,
SUM(od.Quantity) AS Total_Quantity
FROM OrderDetails od
JOIN products p
ON od.ProductID = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Total_Quantity DESC
LIMIT 3;
```

---

### Count How Many Times a Product Was Sold

```sql
SELECT
p.product_name,
COUNT(*) AS Times_Sold
FROM OrderDetails od
JOIN products p
ON od.ProductID = p.product_id
WHERE od.ProductID = 101
GROUP BY p.product_name;
```

---

## Learning Outcomes

This project demonstrates how to:

- Design relational databases.
- Create tables using primary and foreign keys.
- Insert, update, delete, and retrieve data.
- Work with aggregate functions.
- Use joins to combine data from multiple tables.
- Filter and sort records efficiently.
- Perform date-based queries.
- Analyze sales and order information using SQL.

---

## Author

Developed as a practice project for learning MySQL database design and querying.
