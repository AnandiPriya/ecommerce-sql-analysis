USE ecommerce_db;
SELECT DATABASE();
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    city VARCHAR(50)
);
SHOW TABLES;

INSERT INTO customers VALUES
(1, 'Rahul', 25, 'Delhi'),
(2, 'Anjali', 30, 'Mumbai'),
(3, 'Amit', 28, 'Pune'),
(4, 'Sneha', 22, 'Bangalore');
SELECT * FROM customers;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount FLOAT,
    order_date DATE
);


INSERT INTO orders VALUES
(101, 1, 'Laptop', 50000, '2024-01-10'),
(102, 2, 'Mobile', 20000, '2024-02-15'),
(103, 1, 'Keyboard', 1500, '2024-03-05'),
(104, 3, 'Monitor', 12000, '2024-03-20');
SELECT * FROM orders;

SELECT c.name, o.product, o.amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

SELECT customer_id, SUM(amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;

SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC;

SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING total_spent > 20000;

SELECT MONTH(order_date) AS month, SUM(amount) AS total_sales
FROM orders
GROUP BY MONTH(order_date);


SELECT * FROM orders
ORDER BY amount DESC
LIMIT 1;