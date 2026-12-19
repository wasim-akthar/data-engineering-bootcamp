"""
=====================================================================
     PROJECT 12 - FOOD DELIVERY MANAGEMENT SYSTEM (PYTHON + MYSQL)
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

import sys
from pathlib import Path

from mysql.connector import Error

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from mysql_connection import get_connection


DATABASE = "food_delivery_management_db"


def calculate_bill(amount):
    if amount < 0:
        raise ValueError("Order amount cannot be negative.")
    discount_rate = 0.10 if amount >= 1000 else 0
    return round(amount * (1 - discount_rate), 2)


def main():
    connection = get_connection(DATABASE)
    cursor = connection.cursor()
    try:
        # ====================================================================
        # Q1. Create Restaurant, Customer and Orders tables.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Restaurant (
                restaurant_id INT PRIMARY KEY,
                restaurant_name VARCHAR(150) NOT NULL,
                location VARCHAR(150) NOT NULL
            )
        """)
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Customer (
                customer_id INT PRIMARY KEY,
                customer_name VARCHAR(100) NOT NULL,
                phone VARCHAR(30) NOT NULL UNIQUE
            )
        """)
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Orders (
                order_id INT PRIMARY KEY,
                restaurant_id INT NOT NULL,
                customer_id INT NOT NULL,
                amount DECIMAL(10, 2) NOT NULL CHECK (amount >= 0),
                delivery_partner VARCHAR(100) NOT NULL,
                order_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (restaurant_id)
                    REFERENCES Restaurant(restaurant_id),
                FOREIGN KEY (customer_id)
                    REFERENCES Customer(customer_id)
            )
        """)
        print("Q1. Restaurant, Customer and Orders tables are ready.")

        cursor.executemany("""
            INSERT INTO Restaurant (restaurant_id, restaurant_name, location)
            VALUES (%s, %s, %s)
            ON DUPLICATE KEY UPDATE
                restaurant_name = VALUES(restaurant_name),
                location = VALUES(location)
        """, [
            (1, "Spice House", "Chennai"),
            (2, "Green Bowl", "Tambaram"),
            (3, "Pizza Corner", "Velachery"),
        ])

        # ====================================================================
        # Q2. Register customers through Python.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.executemany("""
            INSERT INTO Customer (customer_id, customer_name, phone)
            VALUES (%s, %s, %s)
            ON DUPLICATE KEY UPDATE
                customer_name = VALUES(customer_name), phone = VALUES(phone)
        """, [
            (101, "Arun", "9000000001"),
            (102, "Priya", "9000000002"),
            (103, "Kumar", "9000000003"),
        ])
        connection.commit()
        print("Q2. Customers registered.")

        # ====================================================================
        # Q3. Display restaurant information.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT restaurant_id, restaurant_name, location
            FROM Restaurant
            ORDER BY restaurant_id
        """)
        restaurants = cursor.fetchall()
        print("\nQ3. Restaurants")
        for restaurant in restaurants:
            print(restaurant)

        # ====================================================================
        # Q4. Place customer orders.
        # ====================================================================

        # ---- Write your answer below ----
        order_values = [
            (501, 1, 101, 1200, "Ravi"),
            (502, 2, 102, 800, "Meena"),
            (503, 1, 103, 1500, "Ravi"),
        ]
        cursor.executemany("""
            INSERT INTO Orders
                (order_id, restaurant_id, customer_id, amount, delivery_partner)
            VALUES (%s, %s, %s, %s, %s)
            ON DUPLICATE KEY UPDATE order_id = VALUES(order_id)
        """, order_values)
        connection.commit()
        print("\nQ4. Sample customer orders inserted.")

        # ====================================================================
        # Q5. Calculate bill amount using Python functions.
        # ====================================================================

        # ---- Write your answer below ----
        print("\nQ5. Bill for order amount 1200:", calculate_bill(1200))

        # ====================================================================
        # Q6. Apply discount based on order amount.
        # ====================================================================

        # ---- Write your answer below ----
        amount = 1200
        discount_amount = amount - calculate_bill(amount)
        print("Q6. Discount for order amount 1200:", discount_amount)

        # ====================================================================
        # Q7. Find restaurant-wise revenue using GROUP BY.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT r.restaurant_name, SUM(o.amount) AS revenue
            FROM Restaurant AS r
            JOIN Orders AS o ON r.restaurant_id = o.restaurant_id
            GROUP BY r.restaurant_id, r.restaurant_name
            ORDER BY r.restaurant_id
        """)
        print("\nQ7. Restaurant-wise revenue")
        for revenue in cursor.fetchall():
            print(revenue)

        # ====================================================================
        # Q8. Find the highest-value order.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT order_id, amount
            FROM Orders
            ORDER BY amount DESC
            LIMIT 1
        """)
        print("\nQ8. Highest-value order:", cursor.fetchone())

        # ====================================================================
        # Q9. Display customer order history using JOIN.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT c.customer_name, o.order_id, r.restaurant_name,
                   o.amount, o.delivery_partner, o.order_time
            FROM Customer AS c
            JOIN Orders AS o ON c.customer_id = o.customer_id
            JOIN Restaurant AS r ON o.restaurant_id = r.restaurant_id
            ORDER BY c.customer_id, o.order_id
        """)
        order_history = cursor.fetchall()
        print("\nQ9. Customer order history")
        for order in order_history:
            print(order)

        # ====================================================================
        # Q10. Handle invalid orders using exception handling.
        # ====================================================================

        # ---- Write your answer below ----
        try:
            calculate_bill(-100)
        except ValueError as error:
            print("\nQ10. Invalid order:", error)
    finally:
        cursor.close()
        connection.close()


if __name__ == "__main__":
    try:
        main()
    except Error as error:
        raise SystemExit(f"MySQL operation failed: {error}") from error
