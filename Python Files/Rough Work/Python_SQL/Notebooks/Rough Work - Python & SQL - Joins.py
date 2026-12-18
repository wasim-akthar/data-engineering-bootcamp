# Databricks notebook source
# MAGIC %sql
# MAGIC CREATE TABLE customers (
# MAGIC     customer_id INT PRIMARY KEY,
# MAGIC     customer_name VARCHAR(50),
# MAGIC     city VARCHAR(50)
# MAGIC );
# MAGIC  
# MAGIC INSERT INTO customers VALUES
# MAGIC (1, 'Arun', 'Chennai'),
# MAGIC (2, 'Priya', 'Bangalore'),
# MAGIC (3, 'Kumar', 'Coimbatore'),
# MAGIC (4, 'Divya', 'Madurai'),
# MAGIC (5, 'Rahul', 'Chennai');
# MAGIC
# MAGIC CREATE TABLE products (
# MAGIC     product_id INT PRIMARY KEY,
# MAGIC     product_name VARCHAR(50),
# MAGIC     price INT
# MAGIC );
# MAGIC  
# MAGIC INSERT INTO products VALUES
# MAGIC (101, 'Laptop', 60000),
# MAGIC (102, 'Mobile', 25000),
# MAGIC (103, 'Headphones', 2000),
# MAGIC (104, 'Keyboard', 1500);
# MAGIC
# MAGIC CREATE TABLE orders (
# MAGIC     order_id INT PRIMARY KEY,
# MAGIC     customer_id INT,
# MAGIC     product_id INT,
# MAGIC     quantity INT,
# MAGIC     order_amount INT,
# MAGIC     status VARCHAR(30),
# MAGIC     FOREIGN KEY (customer_id)
# MAGIC         REFERENCES customers(customer_id),
# MAGIC     FOREIGN KEY (product_id)
# MAGIC         REFERENCES products(product_id)
# MAGIC );
# MAGIC  
# MAGIC INSERT INTO orders VALUES
# MAGIC (1001, 1, 101, 1, 60000, 'Delivered'),
# MAGIC (1002, 2, 102, 2, 50000, 'Delivered'),
# MAGIC (1003, 1, 103, 2, 4000, 'Pending'),
# MAGIC (1004, 3, 104, 2, 3000, 'Delivered'),
# MAGIC (1005, 4, 102, 1, 25000, 'Cancelled'),
# MAGIC (1006, 2, 101, 1, 60000, 'Delivered');

# COMMAND ----------

# Q1. Display the customer name, order ID, product name, quantity, and order amount for all customers who have placed orders.

ans_1 = spark.sql("""
                  SELECT c.customer_name, o.order_id, p.product_name, o.quantity, o.order_amount
                  FROM customers AS c
                  INNER JOIN orders AS o ON c.customer_id = o.customer_id
                  INNER JOIN products AS p ON o.product_id = p.product_id
                  """)
display(ans_1)


# Q2. Display the order ID, customer name, product name, product price, quantity, and order amount for every order.

ans_2 = spark.sql("""
                  SELECT o.order_id, c.customer_name, p.product_name, p.price, o.quantity, o.order_amount
                  FROM customers AS c
                  INNER JOIN orders AS o ON c.customer_id = o.customer_id
                  INNER JOIN products AS p ON o.product_id = p.product_id
                  """)
display(ans_2)


# Q3. Display all customers along with their order IDs and order statuses. Include customers who have never placed an order.

ans_3 = spark.sql("""
                  SELECT c.customer_name, o.order_id, o.status
                  FROM customers AS c
                  LEFT JOIN orders AS o ON c.customer_id = o.customer_id
                  """)
display(ans_3)


# Q4. Display all products along with their order IDs and customer IDs. Include products that have never been ordered.

ans_4 = spark.sql("""
                  SELECT p.product_name, o.order_id, o.customer_id
                  FROM products AS p
                  LEFT JOIN orders AS o ON p.product_id = o.product_id
                  """)
display(ans_4)


# Q5. Display all customers and their corresponding orders. Include customers who have not placed any orders and orders that do not have a matching customer.

ans_5 = spark.sql("""
                  SELECT c.customer_name, o.order_id
                  FROM customers AS c
                  FULL OUTER JOIN orders AS o ON c.customer_id = o.customer_id
                  """)
display(ans_5)


# Q6. Generate every possible combination of customers and products. Display customer name, city, product name, and product price.

ans_6 = spark.sql("""
                  SELECT c.customer_name, c.city, p.product_name, p.price
                  FROM customers AS c
                  CROSS JOIN products AS p
                  """)
display(ans_6)


# Q7. Find pairs of different customers who belong to the same city. Display both customer names and their city. Avoid duplicate pairs and matching a customer with themselves.

ans_7 = spark.sql("""
                  SELECT c1.customer_name, c1.city, c2.customer_name
                  FROM customers AS c1
                  INNER JOIN customers AS c2 ON c1.city = c2.city
                  WHERE c1.customer_id < c2.customer_id
                  """)
display(ans_7)


# Q8. Display customer name, city, product name, quantity, order amount, and status for orders that are Delivered and have an order amount greater than 10000. Sort the results by order amount in descending order.

ans_8 = spark.sql("""
                  SELECT c.customer_name, c.city, p.product_name, o.quantity, o.order_amount, o.status
                  FROM customers AS c
                  INNER JOIN orders AS o ON c.customer_id = o.customer_id
                  INNER JOIN products AS p ON o.product_id = p.product_id
                  WHERE o.status = 'Delivered' AND o.order_amount > 10000
                  ORDER BY o.order_amount DESC
                  """)
display(ans_8)


# Q9. Find the total number of orders placed by each customer. Include customers who have placed zero orders. Display customer name, city, and total orders.

ans_9 = spark.sql("""
                  SELECT c.customer_name, c.city, COUNT(o.order_id) AS total_orders
                  FROM customers AS c
                  LEFT JOIN orders AS o ON c.customer_id = o.customer_id
                  GROUP BY c.customer_name, c.city
                  """)
display(ans_9)


# Q10. Combine customer and order information. Display customer ID, customer name, order ID, and order amount. Use COALESCE() to display the customer ID even when it is available in only one of the tables.

ans_10 = spark.sql("""
                   SELECT COALESCE(c.customer_id, o.customer_id) AS customer_id,
                          c.customer_name, o.order_id, o.order_amount
                   FROM customers AS c
                   FULL OUTER JOIN orders AS o ON c.customer_id = o.customer_id
                   """)
display(ans_10)