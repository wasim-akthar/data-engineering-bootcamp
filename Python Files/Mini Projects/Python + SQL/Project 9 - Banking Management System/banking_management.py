"""
=====================================================================
     PROJECT 9 - BANKING MANAGEMENT SYSTEM (PYTHON + MYSQL)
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


DATABASE = "banking_management_db"
SAMPLE_CUSTOMERS = [
    (1, "Arun", 40000),
    (2, "Priya", 60000),
    (3, "Kumar", 25000),
]


def account_balance(cursor, customer_id):
    cursor.execute("""
        SELECT c.opening_balance + COALESCE(SUM(
            CASE WHEN t.transaction_type = 'Deposit' THEN t.amount
                 ELSE -t.amount END
        ), 0)
        FROM Customer AS c
        LEFT JOIN `Transaction` AS t ON c.customer_id = t.customer_id
        WHERE c.customer_id = %s
        GROUP BY c.customer_id, c.opening_balance
    """, (customer_id,))
    result = cursor.fetchone()
    if result is None:
        raise ValueError(f"Customer ID {customer_id} does not exist.")
    return float(result[0])


def main():
    connection = get_connection(DATABASE)
    cursor = connection.cursor()
    try:
        # ====================================================================
        # Q1. Create Customer and Transaction tables.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Customer (
                customer_id INT PRIMARY KEY,
                customer_name VARCHAR(100) NOT NULL,
                opening_balance DECIMAL(12, 2) NOT NULL DEFAULT 0,
                CHECK (opening_balance >= 0)
            )
        """)
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS `Transaction` (
                transaction_id INT PRIMARY KEY,
                customer_id INT NOT NULL,
                transaction_type ENUM('Deposit', 'Withdrawal') NOT NULL,
                amount DECIMAL(12, 2) NOT NULL CHECK (amount > 0),
                transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
            )
        """)
        print("Q1. Customer and Transaction tables are ready.")

        # ====================================================================
        # Q2. Register new customers using Python.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.executemany("""
            INSERT INTO Customer (customer_id, customer_name, opening_balance)
            VALUES (%s, %s, %s)
            ON DUPLICATE KEY UPDATE
                customer_name = VALUES(customer_name),
                opening_balance = VALUES(opening_balance)
        """, SAMPLE_CUSTOMERS)
        cursor.execute("""
            INSERT INTO Customer (customer_id, customer_name, opening_balance)
            VALUES (%s, %s, %s)
            ON DUPLICATE KEY UPDATE customer_name = VALUES(customer_name)
        """, (4, "Meena", 10000))
        connection.commit()
        print("Q2. Registered customer 4: Meena")

        # ====================================================================
        # Q3. Deposit money into an account.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            INSERT INTO `Transaction`
                (transaction_id, customer_id, transaction_type, amount)
            VALUES (%s, %s, 'Deposit', %s)
            ON DUPLICATE KEY UPDATE amount = VALUES(amount)
        """, (1001, 1, 5000))
        connection.commit()
        print("Q3. Deposited 5000 into customer 1.")

        # ====================================================================
        # Q4. Withdraw money after checking available balance.
        # ====================================================================

        # ---- Write your answer below ----
        withdrawal_amount = 2000
        if account_balance(cursor, 1) >= withdrawal_amount:
            cursor.execute("""
                INSERT INTO `Transaction`
                    (transaction_id, customer_id, transaction_type, amount)
                VALUES (%s, %s, 'Withdrawal', %s)
                ON DUPLICATE KEY UPDATE amount = VALUES(amount)
            """, (1002, 1, withdrawal_amount))
            connection.commit()
            print("Q4. Withdrawal successful:", withdrawal_amount)
        else:
            print("Q4. Withdrawal declined: insufficient balance.")

        # ====================================================================
        # Q5. Display transaction history.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT transaction_id, customer_id, transaction_type, amount,
                   transaction_time
            FROM `Transaction`
            ORDER BY transaction_id
        """)
        history = cursor.fetchall()
        print("\nQ5. Transaction history")
        for transaction in history:
            print(transaction)

        # ====================================================================
        # Q6. Calculate total deposits and withdrawals.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT transaction_type, SUM(amount)
            FROM `Transaction`
            GROUP BY transaction_type
            ORDER BY transaction_type
        """)
        print("\nQ6. Deposit and withdrawal totals")
        for total in cursor.fetchall():
            print(total)

        # ====================================================================
        # Q7. Find customers with balances above 50000.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT c.customer_id, c.customer_name,
                   c.opening_balance + COALESCE(SUM(
                       CASE WHEN t.transaction_type = 'Deposit' THEN t.amount
                            ELSE -t.amount END
                   ), 0) AS balance
            FROM Customer AS c
            LEFT JOIN `Transaction` AS t ON c.customer_id = t.customer_id
            GROUP BY c.customer_id, c.customer_name, c.opening_balance
            HAVING balance > %s
            ORDER BY c.customer_id
        """, (50000,))
        print("\nQ7. Customers with balance above 50000")
        for customer in cursor.fetchall():
            print(customer)

        # ====================================================================
        # Q8. Use JOIN to display customer and transaction details.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT c.customer_name, t.transaction_type, t.amount,
                   t.transaction_time
            FROM Customer AS c
            JOIN `Transaction` AS t ON c.customer_id = t.customer_id
            ORDER BY t.transaction_id
        """)
        print("\nQ8. Customer transaction details")
        for transaction in cursor.fetchall():
            print(transaction)

        # ====================================================================
        # Q9. Create a Python function to calculate account balance.
        # ====================================================================

        # ---- Write your answer below ----
        print("\nQ9. Customer 1 balance:", account_balance(cursor, 1))

        # ====================================================================
        # Q10. Store transaction reports in a text file.
        # ====================================================================

        # ---- Write your answer below ----
        report_path = os.path.join(os.path.dirname(__file__), "transaction_report.txt")
        with open(report_path, "w", encoding="utf-8") as report:
            for transaction in history:
                report.write(" | ".join(str(value) for value in transaction) + "\n")
        print("\nQ10. Report saved:", report_path)
    finally:
        cursor.close()
        connection.close()


if __name__ == "__main__":
    try:
        main()
    except Error as error:
        raise SystemExit(f"MySQL operation failed: {error}") from error
