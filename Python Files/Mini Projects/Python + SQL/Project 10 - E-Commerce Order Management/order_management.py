"""
=====================================================================
     PROJECT 10 - E-COMMERCE ORDER MANAGEMENT (PYTHON + MYSQL)
=====================================================================

Name        : J. Wasim Akthar
Date        : 19/12/2026

Install dependencies from `Mini Projects/requirements.txt` and configure
`Mini Projects/.env`. Defaults in `mysql_connection.py`: host=`localhost`,
user=`root`, password=`""`.

Instructions:
  1. Start MySQL and configure `Mini Projects/.env` if needed.
  2. Run the script to execute each question and print its output.
"""

import os
import sys
from pathlib import Path

from mysql.connector import Error

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from mysql_connection import get_connection


DATABASE = "ecommerce_management_db"


def main():
    connection = get_connection(DATABASE)
    cursor = connection.cursor()
    try:
        # ====================================================================
        # Q1. Create all three tables with appropriate constraints.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Customers (
                customer_id INT PRIMARY KEY,
                customer_name VARCHAR(100) NOT NULL,
                email VARCHAR(255) NOT NULL UNIQUE
            )
        """)
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Products (
                product_id INT PRIMARY KEY,
                product_name VARCHAR(150) NOT NULL,
                price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
                stock INT NOT NULL CHECK (stock >= 0)
            )
        """)
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Orders (
                order_id INT PRIMARY KEY,
                customer_id INT NOT NULL,
                product_id INT NOT NULL,
                quantity INT NOT NULL CHECK (quantity > 0),
                unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0),
                order_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
                FOREIGN KEY (product_id) REFERENCES Products(product_id)
            )
        """)
        print("Q1. Customers, Products and Orders tables are ready.")

        # ====================================================================
        # Q2. Insert customer and product information through Python.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.executemany("""
            INSERT INTO Customers (customer_id, customer_name, email)
            VALUES (%s, %s, %s)
            ON DUPLICATE KEY UPDATE
                customer_name = VALUES(customer_name), email = VALUES(email)
        """, [
            (1, "Arun", "arun@example.com"),
            (2, "Priya", "priya@example.com"),
            (3, "Kumar", "kumar@example.com"),
            (4, "Meena", "meena@example.com"),
        ])
        cursor.executemany("""
            INSERT INTO Products (product_id, product_name, price, stock)
            VALUES (%s, %s, %s, %s)
            ON DUPLICATE KEY UPDATE
                product_name = VALUES(product_name),
                price = VALUES(price)
        """, [
            (201, "Keyboard", 2500, 20),
            (202, "Monitor", 12000, 8),
            (203, "Mouse", 800, 30),
        ])
        connection.commit()
        print("Q2. Sample customers and products inserted.")

        # ====================================================================
        # Q3. Place a new order.
        # ====================================================================

        # ---- Write your answer below ----
        order_id, customer_id, product_id, quantity = 301, 1, 201, 2
        connection.start_transaction()
        cursor.execute(
            "SELECT price, stock FROM Products WHERE product_id = %s FOR UPDATE",
            (product_id,),
        )
        product = cursor.fetchone()
        if product is None:
            connection.rollback()
            raise ValueError(f"Product ID {product_id} does not exist.")
        price, stock = product
        if stock < quantity:
            connection.rollback()
            raise ValueError("Order quantity exceeds available product stock.")

        cursor.execute("""
            INSERT INTO Orders
                (order_id, customer_id, product_id, quantity, unit_price)
            VALUES (%s, %s, %s, %s, %s)
            ON DUPLICATE KEY UPDATE order_id = VALUES(order_id)
        """, (order_id, customer_id, product_id, quantity, price))
        order_created = cursor.rowcount == 1
        if order_created:
            print("Q3. Order placed:", order_id)
        else:
            print("Q3. Order already exists; no duplicate was placed.")

        # ====================================================================
        # Q4. Reduce product stock after successful order placement.
        # ====================================================================

        # ---- Write your answer below ----
        if order_created:
            cursor.execute(
                "UPDATE Products SET stock = stock - %s WHERE product_id = %s",
                (quantity, product_id),
            )
            print("Q4. Product stock reduced by:", quantity)
        else:
            print("Q4. Stock unchanged because no new order was placed.")
        connection.commit()

        # ====================================================================
        # Q5. Display customer-wise orders using JOIN.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT c.customer_name, o.order_id, p.product_name,
                   o.quantity, o.unit_price
            FROM Customers AS c
            JOIN Orders AS o ON c.customer_id = o.customer_id
            JOIN Products AS p ON o.product_id = p.product_id
            ORDER BY c.customer_id, o.order_id
        """)
        order_rows = cursor.fetchall()
        print("\nQ5. Customer orders")
        for row in order_rows:
            print(row)

        # ====================================================================
        # Q6. Calculate total order amount.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("SELECT COALESCE(SUM(quantity * unit_price), 0) FROM Orders")
        print("\nQ6. Total order amount:", cursor.fetchone()[0])

        # ====================================================================
        # Q7. Find the most expensive product.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT product_name, price
            FROM Products
            ORDER BY price DESC
            LIMIT 1
        """)
        print("\nQ7. Most expensive product:", cursor.fetchone())

        # ====================================================================
        # Q8. Find customers who have never placed an order.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT c.customer_id, c.customer_name
            FROM Customers AS c
            LEFT JOIN Orders AS o ON c.customer_id = o.customer_id
            WHERE o.order_id IS NULL
            ORDER BY c.customer_id
        """)
        print("\nQ8. Customers without orders")
        for customer in cursor.fetchall():
            print(customer)

        # ====================================================================
        # Q9. Display the top three customers by purchase amount.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT c.customer_id, c.customer_name,
                   COALESCE(SUM(o.quantity * o.unit_price), 0) AS purchase_amount
            FROM Customers AS c
            LEFT JOIN Orders AS o ON c.customer_id = o.customer_id
            GROUP BY c.customer_id, c.customer_name
            ORDER BY purchase_amount DESC, c.customer_id
            LIMIT 3
        """)
        top_customers = cursor.fetchall()
        print("\nQ9. Top three customers")
        for customer in top_customers:
            print(customer)

        # ====================================================================
        # Q10. Generate an order report using Python file handling.
        # ====================================================================

        # ---- Write your answer below ----
        report_path = os.path.join(os.path.dirname(__file__), "order_report.txt")
        with open(report_path, "w", encoding="utf-8") as report:
            for row in order_rows:
                report.write(" | ".join(str(value) for value in row) + "\n")
        print("\nQ10. Report saved:", report_path)
    except Exception:
        connection.rollback()
        raise
    finally:
        cursor.close()
        connection.close()


if __name__ == "__main__":
    try:
        main()
    except (Error, ValueError) as error:
        raise SystemExit(f"Order management failed: {error}") from error
