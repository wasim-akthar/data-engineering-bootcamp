"""
=====================================================================
     PROJECT 11 - STUDENT MANAGEMENT SYSTEM (PYTHON + MYSQL)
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

import csv
import os
import sys
from pathlib import Path

from mysql.connector import Error

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from mysql_connection import get_connection


DATABASE = "python_sql_student_results_db"
SAMPLE_STUDENTS = [
    (1001, "Arun"),
    (1002, "Priya"),
    (1003, "Kumar"),
]
SAMPLE_SUBJECTS = [(1, "Python"), (2, "SQL"), (3, "Testing")]
SAMPLE_MARKS = [
    (1001, 1, 85), (1001, 2, 78), (1001, 3, 90),
    (1002, 1, 92), (1002, 2, 88), (1002, 3, 81),
    (1003, 1, 35), (1003, 2, 55), (1003, 3, 60),
]


def grade_from_average(average):
    if average >= 90:
        return "A"
    if average >= 80:
        return "B"
    if average >= 70:
        return "C"
    if average >= 40:
        return "D"
    return "F"


def main():
    connection = get_connection(DATABASE)
    cursor = connection.cursor()
    try:
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Students (
                registration_no INT PRIMARY KEY,
                student_name VARCHAR(100) NOT NULL
            )
        """)
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Subjects (
                subject_id INT PRIMARY KEY,
                subject_name VARCHAR(100) NOT NULL UNIQUE
            )
        """)
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS Marks (
                registration_no INT NOT NULL,
                subject_id INT NOT NULL,
                marks DECIMAL(5, 2) NOT NULL CHECK (marks BETWEEN 0 AND 100),
                PRIMARY KEY (registration_no, subject_id),
                FOREIGN KEY (registration_no)
                    REFERENCES Students(registration_no),
                FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
            )
        """)
        print("Tables Students, Subjects and Marks are ready.")

        # ====================================================================
        # Q1. Register students using Python.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.executemany("""
            INSERT INTO Students (registration_no, student_name)
            VALUES (%s, %s)
            ON DUPLICATE KEY UPDATE student_name = VALUES(student_name)
        """, SAMPLE_STUDENTS + [(1004, "Meena")])

        # ====================================================================
        # Q2. Store subject marks in MySQL.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.executemany("""
            INSERT INTO Subjects (subject_id, subject_name)
            VALUES (%s, %s)
            ON DUPLICATE KEY UPDATE subject_name = VALUES(subject_name)
        """, SAMPLE_SUBJECTS)
        cursor.executemany("""
            INSERT INTO Marks (registration_no, subject_id, marks)
            VALUES (%s, %s, %s)
            ON DUPLICATE KEY UPDATE marks = VALUES(marks)
        """, SAMPLE_MARKS)
        connection.commit()
        print("Q1-Q2. Students registered and subject marks stored.")

        # ====================================================================
        # Q3. Calculate total and average marks.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT s.registration_no, s.student_name,
                   SUM(m.marks) AS total_marks, AVG(m.marks) AS average_marks
            FROM Students AS s
            JOIN Marks AS m ON s.registration_no = m.registration_no
            GROUP BY s.registration_no, s.student_name
            ORDER BY s.registration_no
        """)
        results = cursor.fetchall()
        print("\nQ3. Total and average marks")
        for result in results:
            print(result)

        # ====================================================================
        # Q4. Find students who scored above 80 in any subject.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT DISTINCT s.registration_no, s.student_name
            FROM Students AS s
            JOIN Marks AS m ON s.registration_no = m.registration_no
            WHERE m.marks > %s
            ORDER BY s.registration_no
        """, (80,))
        print("\nQ4. Students with a mark above 80")
        for student in cursor.fetchall():
            print(student)

        # ====================================================================
        # Q5. Identify students who failed in any subject (mark below 40).
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT DISTINCT s.registration_no, s.student_name
            FROM Students AS s
            JOIN Marks AS m ON s.registration_no = m.registration_no
            WHERE m.marks < %s
            ORDER BY s.registration_no
        """, (40,))
        print("\nQ5. Failed students")
        for student in cursor.fetchall():
            print(student)

        # ====================================================================
        # Q6. Display student-wise results using JOIN.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT s.registration_no, s.student_name, sub.subject_name, m.marks
            FROM Students AS s
            JOIN Marks AS m ON s.registration_no = m.registration_no
            JOIN Subjects AS sub ON m.subject_id = sub.subject_id
            ORDER BY s.registration_no, sub.subject_id
        """)
        joined_results = cursor.fetchall()
        print("\nQ6. Student-wise subject results")
        for result in joined_results:
            print(result)

        # ====================================================================
        # Q7. Find the highest scorer in each subject.
        # ====================================================================

        # ---- Write your answer below ----
        cursor.execute("""
            SELECT sub.subject_name, s.student_name, m.marks
            FROM Marks AS m
            JOIN Students AS s ON m.registration_no = s.registration_no
            JOIN Subjects AS sub ON m.subject_id = sub.subject_id
            WHERE m.marks = (
                SELECT MAX(m2.marks)
                FROM Marks AS m2
                WHERE m2.subject_id = m.subject_id
            )
            ORDER BY sub.subject_id
        """)
        print("\nQ7. Highest scorer in each subject")
        for result in cursor.fetchall():
            print(result)

        # ====================================================================
        # Q8. Generate grades using Python conditional statements.
        # ====================================================================

        # ---- Write your answer below ----
        print("\nQ8. Student grades")
        for registration_no, name, total, average in results:
            print(name, grade_from_average(float(average)))

        # ====================================================================
        # Q9. Search students using registration number.
        # ====================================================================

        # ---- Write your answer below ----
        registration_no = 1002
        cursor.execute("""
            SELECT registration_no, student_name
            FROM Students
            WHERE registration_no = %s
        """, (registration_no,))
        print("\nQ9. Student search:", cursor.fetchone())

        # ====================================================================
        # Q10. Export the result report to CSV.
        # ====================================================================

        # ---- Write your answer below ----
        csv_path = os.path.join(os.path.dirname(__file__), "student_results.csv")
        with open(csv_path, "w", newline="", encoding="utf-8") as csv_file:
            writer = csv.writer(csv_file)
            writer.writerow(
                ["registration_no", "student_name", "total_marks",
                 "average_marks", "grade"]
            )
            for registration_no, name, total, average in results:
                writer.writerow([
                    registration_no, name, total, average,
                    grade_from_average(float(average)),
                ])
        print("\nQ10. CSV report saved:", csv_path)
    finally:
        cursor.close()
        connection.close()


if __name__ == "__main__":
    try:
        main()
    except Error as error:
        raise SystemExit(f"MySQL operation failed: {error}") from error
