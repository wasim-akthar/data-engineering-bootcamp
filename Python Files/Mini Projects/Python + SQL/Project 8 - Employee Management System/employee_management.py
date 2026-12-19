"""
=====================================================================
     PROJECT 8 - EMPLOYEE MANAGEMENT SYSTEM (PYTHON + MYSQL)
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


DATABASE = "employee_management_db"
EMPLOYEES = [
    (101, "Arun", "Python", 35000),
    (102, "Priya", "SQL", 45000),
    (103, "Kumar", "Python", 30000),
    (104, "Meena", "Testing", 40000),
]


def find_employee(cursor, employee_id):
    if not isinstance(employee_id, int) or employee_id <= 0:
        raise ValueError("Employee ID must be a positive integer.")
    cursor.execute(
        "SELECT emp_id, emp_name, department, salary "
        "FROM Employee WHERE emp_id = %s",
        (employee_id,),
    )
    return cursor.fetchone()


def main():
    connection = get_connection(DATABASE)
    cursor = connection.cursor()
    try:
        # ====================================================================
        # Q1. Create an employee table using SQL.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Employee (
                emp_id INT PRIMARY KEY,
                emp_name VARCHAR(100) NOT NULL,
                department VARCHAR(100) NOT NULL,
                salary DECIMAL(10, 2) NOT NULL CHECK (salary >= 0)
            )
        """)
        print("Q1. Employee table created.")

        # ====================================================================
        # Q2. Insert employee details using Python.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.executemany("""
            INSERT INTO Employee (emp_id, emp_name, department, salary)
            VALUES (%s, %s, %s, %s)
            ON DUPLICATE KEY UPDATE
                emp_name = VALUES(emp_name),
                department = VALUES(department),
                salary = VALUES(salary)
        """, EMPLOYEES)
        cursor.execute("""
            INSERT INTO Employee (emp_id, emp_name, department, salary)
            VALUES (%s, %s, %s, %s)
            ON DUPLICATE KEY UPDATE
                emp_name = VALUES(emp_name),
                department = VALUES(department),
                salary = VALUES(salary)
        """, (105, "Ravi", "Data Engineering", 42000))
        connection.commit()
        print("Q2. Sample employees inserted.")

        # ====================================================================
        # Q3. Display all employees.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("SELECT emp_id, emp_name, department, salary FROM Employee")
        print("\nQ3. All employees")
        for employee in cursor.fetchall():
            print(employee)

        # ====================================================================
        # Q4. Find employees whose salary is above ₹35,000.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute(
            "SELECT emp_id, emp_name, department, salary "
            "FROM Employee WHERE salary > %s ORDER BY emp_id",
            (35000,),
        )
        print("\nQ4. Employees with salary above 35000")
        for employee in cursor.fetchall():
            print(employee)

        # ====================================================================
        # Q5. Update an employee's salary using employee ID.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute(
            "UPDATE Employee SET salary = %s WHERE emp_id = %s",
            (36000, 103),
        )
        connection.commit()
        print("\nQ5. Updated employee 103:", find_employee(cursor, 103))

        # ====================================================================
        # Q6. Delete an employee using employee ID.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("DELETE FROM Employee WHERE emp_id = %s", (104,))
        connection.commit()
        print("\nQ6. Deleted employee 104; rows affected:", cursor.rowcount)

        # ====================================================================
        # Q7. Find the highest salary using SQL.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("SELECT MAX(salary) FROM Employee")
        print("\nQ7. Highest salary:", cursor.fetchone()[0])

        # ====================================================================
        # Q8. Display department-wise employee count.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT department, COUNT(*)
            FROM Employee
            GROUP BY department
            ORDER BY department
        """)
        print("\nQ8. Employee count by department")
        for department_count in cursor.fetchall():
            print(department_count)

        # ====================================================================
        # Q9. Create a Python function to search for an employee.
        # ====================================================================

        # ---- Write your answer below ----
        print("\nQ9. Search employee 101:", find_employee(cursor, 101))

        # ====================================================================
        # Q10. Handle invalid employee IDs using exception handling.
        # ====================================================================

        # ---- Write your answer below ----
        print("\nQ10. Validate an invalid employee ID")
        try:
            find_employee(cursor, "not-an-id")
        except ValueError as error:
            print("Invalid employee ID:", error)
    finally:
        cursor.close()
        connection.close()


if __name__ == "__main__":
    try:
        main()
    except Error as error:
        raise SystemExit(f"MySQL operation failed: {error}") from error
