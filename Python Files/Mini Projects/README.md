# Python Mini Projects

This folder contains practice projects in two groups:

- **Python DSA**: seven standalone projects using Python data structures,
  algorithms, and file handling. These do not require a database.
- **Python + SQL**: five projects using Python with MySQL Connector/Python.
  Each script creates and seeds its own database when run.

## Requirements

- Python 3.10 or later
- For the SQL projects: a running MySQL server and a MySQL account with
  permission to create databases and tables

Install the SQL project dependencies from this folder:

```powershell
python -m pip install -r requirements.txt
```

The shared [mysql_connection.py](./mysql_connection.py) module reads MySQL
settings from the `.env` file in this folder. Configure it for your local
MySQL server before running an SQL project. The `.env` file is Git-ignored;
do not commit database credentials.

## Python DSA projects

Run a script from the Mini Projects folder, for example:

```powershell
python ".\Python DSA\Project 1 - E-Commerce Order Management System\ecommerce_orders.py"
```

The seven projects are:

1. E-Commerce Order Management System
2. Hospital Patient Management System
3. Banking Transaction Analyzer
4. Food Delivery Management System
5. Employee Performance Analyzer
6. Movie Ticket Booking System
7. Student Result Management System

Some projects create a report or history text file in their own project
folder when they run.

## Python + SQL projects

Start MySQL, configure `.env`, then run each project separately from this
folder. For example:

```powershell
python ".\Python + SQL\Project 8 - Employee Management System\employee_management.py"
```

| Project | Script | Database |
| --- | --- | --- |
| Employee Management System | `Python + SQL\Project 8 - Employee Management System\employee_management.py` | `employee_management_db` |
| Banking Management System | `Python + SQL\Project 9 - Banking Management System\banking_management.py` | `banking_management_db` |
| E-Commerce Order Management | `Python + SQL\Project 10 - E-Commerce Order Management\order_management.py` | `ecommerce_management_db` |
| Student Management System | `Python + SQL\Project 11 - Student Management System\student_management.py` | `python_sql_student_results_db` |
| Food Delivery Management System | `Python + SQL\Project 12 - Food Delivery Management System\food_delivery_mysql.py` | `food_delivery_management_db` |

Each SQL script contains its schema creation, sample data, and exercises.
The banking project writes `transaction_report.txt`, the e-commerce project
writes `order_report.txt`, and the student project exports
`student_results.csv` into their respective project folders.

## Notes

- Use parameterized SQL for values passed from Python.
- These are educational examples; do not use the sample schemas or credentials
  as production configurations.
- Re-running a project uses the same dedicated database and sample IDs. Review
  its statements before adapting it to an existing database.
