CREATE DATABASE internship_sql;
USE internship_sql;

CREATE TABLE customers ( customer_id INT PRIMARY KEY, customer_name VARCHAR(50), city VARCHAR(50) );

CREATE TABLE orders ( order_id INT PRIMARY KEY, customer_id INT, product VARCHAR(50), amount INT );

INSERT INTO customers VALUES (1, 'Rahul', 'Mumbai'), (2, 'Anita', 'Pune'), (3, 'Vikram', 'Delhi');

INSERT INTO orders VALUES (101, 1, 'Laptop', 50000), (102, 1, 'Mouse', 500), (103, 2, 'Mobile', 20000);

SELECT customers.customer_name, orders.product, orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT customers.customer_name, orders.product
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT customers.customer_name, orders.product
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT customers.customer_name, orders.product
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
UNION
SELECT customers.customer_name, orders.product
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;