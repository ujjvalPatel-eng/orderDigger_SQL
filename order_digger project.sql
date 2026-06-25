CREATE DATABASE order_digger; 

USE order_digger;
 CREATE TABLE customers (customer_id INT PRIMARY KEY AUTO_INCREMENT,name VARCHAR(20),email VARCHAR(50),address VARCHAR(255));
INSERT INTO customers (name, email, address)
VALUES
('Alice', 'alice1@example.com', '123 Park Street, Mumbai'),
('Rahul', 'rahul@example.com', '45 MG Road, Bengaluru'),
('Alice', 'alice2@example.com', '78 Lake View, Pune'),
('Priya', 'priya@example.com', '12 Ring Road, Ahmedabad'),
('Amit', 'amit@example.com', '90 Station Road, Surat');

SELECT * FROM customers;
UPDATE customers SET address="123 Park colony,Mumbai" WHERE customer_id =1;
DELETE FROM customers WHERE customer_id="5";
SELECT * FROM customers WHERE name="Alice";


CREATE TABLE orders(order_id INT PRIMARY KEY AUTO_INCREMENT ,customer_id INT,order_date DATE,total_amount INT,FOREIGN KEY(customer_id) REFERENCES customers(customer_id) ON DELETE SET NULL);

INSERT INTO orders (customer_id, order_date, total_amount)
VALUES
(1, '2026-06-01', 2500),
(2, '2026-06-03', 1800),
(3, '2026-06-05', 3200),
(1, '2026-06-08', 1500),
(4, '2026-06-10', 4200);
select * from orders;
SELECT * FROM orders WHERE customer_id=1; 
UPDATE orders SET total_amount=1600 WHERE order_id=4;
DELETE FROM orders WHERE order_id=3;
SELECT * FROM orders WHERE order_date >= CURDATE() -INTERVAL 30 DAY; 
SELECT MAX(total_amount) AS highest_amount, MIN(total_amount) AS lowest_amount, AVG(total_amount) AS average_amount FROM orders;

CREATE TABLE products(product_id INT PRIMARY KEY, product_name VARCHAR(30),price INT,stock INT);
INSERT INTO products (product_id, product_name, price, stock)
VALUES (101, 'Laptop', 55000, 15),
    (102, 'Smartphone', 25000, 30),
    (103, 'Headphones', 3000, 50),
    (104, 'Keyboard', 1500, 40),
    (105, 'Mouse', 800, 60);
    
SELECT * FROM products ORDER BY  price DESC;
UPDATE products SET price=50000 WHERE product_name="laptop";
DELETE FROM products WHERE stock=0;
SELECT * FROM products WHERE price BETWEEN 500 AND 2000;
SELECT * FROM products WHERE price = (SELECT MAX(price) FROM products) OR price = (SELECT MIN(price) FROM products);


CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (ProductID) REFERENCES products(product_id)
);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES(1, 1, 101, 2, 110000.00),
    (2, 1, 105, 1, 800.00),
    (3, 2, 102, 3, 75000.00),
    (4, 3, 104, 5, 7500.00),
    (5, 4, 103, 2, 6000.00);
SELECT * FROM OrderDetails;
SELECT
    od.OrderDetailID,
    od.OrderID,
    p.product_name,
    od.Quantity,
    od.SubTotal
FROM OrderDetails od
JOIN products p
ON od.ProductID = p.product_id
WHERE od.OrderID = 1;
SELECT SUM(SubTotal) AS Total_Revenue FROM OrderDetails;

SELECT p.product_name,SUM(od.Quantity) AS Total_Quantity
FROM OrderDetails od
JOIN products p
ON od.ProductID = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Total_Quantity DESC
LIMIT 3;

SELECT p.product_name,COUNT(*) AS Times_Sold
FROM OrderDetails od
JOIN products p
ON od.ProductID = p.product_id
WHERE od.ProductID = 101
GROUP BY p.product_name;

 