-- CREATE DATABASE order_digger;-- 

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
SELECT * FROM products WHERE price=MAX(price) OR price=MIN(price);
-- Most expensive product
SELECT * FROM products ORDER BY price DESC LIMIT 1;

-- Cheapest product
SELECT * FROM products ORDER BY price ASC LIMIT 1;




 