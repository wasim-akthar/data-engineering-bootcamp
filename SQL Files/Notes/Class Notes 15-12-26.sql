create database techmart;
use techmart;

CREATE TABLE
  customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
  );

INSERT INTO
  customers
VALUES
  (1, 'Arun', 'arun@gmail.com', 'Chennai'),
  (2, 'Priya', 'priya@gmail.com', 'Madurai'),
  (3, 'Kumar', 'kumar@gmail.com', 'Coimbatore'),
  (4, 'Divya', 'divya@gmail.com', 'Chennai'),
  (5, 'Rahul', 'rahul@gmail.com', 'Salem');


SELECT * FROM customers;

