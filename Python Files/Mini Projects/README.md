# Python Mini Projects

A curated collection of **12 hands-on practice projects** organized into two tracks:

- **Python DSA (Projects 1–7)**: Standalone scripts covering Python data structures, algorithms, problem solving, and file handling. No database required.
- **Python + SQL (Projects 8–12)**: Database-backed scripts built with **MySQL Connector/Python**. Each script creates its own database/tables, seeds sample records, and runs analytical queries.

---

## 📂 Folder Structure

```plaintext
Mini Projects/
├── README.md
├── mysql_connection.py            # Shared .env-based MySQL connection helper
├── requirements.txt               # Dependencies for Python + SQL projects
├── Python DSA/
│   ├── Project 1 - E-Commerce Order Management System/
│   │   └── ecommerce_orders.py
│   ├── Project 2 - Hospital Patient Management System/
│   │   └── hospital_patients.py
│   ├── Project 3 - Banking Transaction Analyzer/
│   │   ├── bank_transactions.py
│   │   └── transaction_history.txt
│   ├── Project 4 - Food Delivery Management System/
│   │   └── food_delivery.py
│   ├── Project 5 - Employee Performance Analyzer/
│   │   ├── employee_performance.py
│   │   └── employee_performance_report.txt
│   ├── Project 6 - Movie Ticket Booking System/
│   │   ├── movie_booking.py
│   │   └── booking_details.txt
│   └── Project 7 - Student Result Management System/
│       ├── student_results.py
│       └── student_result_report.txt
└── Python + SQL/
    ├── Project 8 - Employee Management System/
    │   └── employee_management.py
    ├── Project 9 - Banking Management System/
    │   ├── banking_management.py
    │   └── transaction_report.txt
    ├── Project 10 - E-Commerce Order Management/
    │   ├── order_management.py
    │   └── order_report.txt
    ├── Project 11 - Student Management System/
    │   ├── student_management.py
    │   └── student_results.csv
    └── Project 12 - Food Delivery Management System/
        └── food_delivery_mysql.py
```

---

## ⚙️ Requirements & Setup

- **Python 3.10+**
- For **Python + SQL** projects: a running **MySQL Server 8.0+** with privileges to create databases and tables.

Install dependencies from the `Mini Projects` folder:

```powershell
python -m pip install -r requirements.txt
```

### Configuring `.env` (for Python + SQL projects)

Create a `.env` file inside `Python Files/Mini Projects/` with your local MySQL credentials:

```env
MYSQL_HOST=localhost
MYSQL_USER=root
MYSQL_PASSWORD=your_password_here
```

The shared [`mysql_connection.py`](./mysql_connection.py) helper loads `.env` using `python-dotenv` and falls back to `host="localhost"`, `user="root"`, and `password=""` if omitted. The `.env` file is Git-ignored — **never commit credentials**.

---

## 🧩 Track 1: Python DSA Projects (No Database Needed)

Run from the `Mini Projects` folder:

```powershell
python ".\Python DSA\Project 1 - E-Commerce Order Management System\ecommerce_orders.py"
```

| # | Project | Script | Key Concepts Practiced | Generated File |
| :---: | :--- | :--- | :--- | :--- |
| 1 | E-Commerce Order Management System | `ecommerce_orders.py` | Functions, dicts, grouping, deduplication, bubble sort, linear search | — |
| 2 | Hospital Patient Management System | `hospital_patients.py` | Dicts, sets, linear search, FIFO queue, priority queue | — |
| 3 | Banking Transaction Analyzer | `bank_transactions.py` | Aggregations, sets, two-sum pair search, file I/O | `transaction_history.txt` |
| 4 | Food Delivery Management System | `food_delivery.py` | Frequency maps, top-K without sort, deduplication, queue | — |
| 5 | Employee Performance Analyzer | `employee_performance.py` | Second-lowest logic, above-avg filtering, bubble sort, linear search, file I/O | `employee_performance_report.txt` |
| 6 | Movie Ticket Booking System | `movie_booking.py` | 2D lists, seat booking/cancellation, consecutive detection, stack | `booking_details.txt` |
| 7 | Student Result Management System | `student_results.py` | Nested dicts, subject stats, bubble sort, binary search, file I/O | `student_result_report.txt` |

---

## 🗄️ Track 2: Python + SQL Projects (MySQL)

Start MySQL, configure `.env`, and run each script from the `Mini Projects` folder:

```powershell
python ".\Python + SQL\Project 8 - Employee Management System\employee_management.py"
```

| # | Project | Script | Database | Tables | Generated File |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 8 | Employee Management System | `employee_management.py` | `employee_management_db` | `Employee` | — |
| 9 | Banking Management System | `banking_management.py` | `banking_management_db` | `Customer`, `Transaction` | `transaction_report.txt` |
| 10 | E-Commerce Order Management | `order_management.py` | `ecommerce_management_db` | `Customers`, `Products`, `Orders` | `order_report.txt` |
| 11 | Student Management System | `student_management.py` | `python_sql_student_results_db` | `Students`, `Subjects`, `Marks` | `student_results.csv` |
| 12 | Food Delivery Management System | `food_delivery_mysql.py` | `food_delivery_management_db` | `Restaurant`, `Customer`, `Orders` | — |

---

## 📏 Conventions & Best Practices Followed

- **Consistent question layout**: Every script uses the same docstring header (`Name`, `Date`, `Instructions`), `# ===...===` question banners, and `# ---- Write your answer below ----` markers (with verified `# ---- Output ----` blocks in DSA scripts).
- **Parameterized SQL**: User/script values are passed with `%s` placeholders instead of string interpolation.
- **Idempotent re-runs**: Seed statements use `CREATE TABLE IF NOT EXISTS` and `INSERT ... ON DUPLICATE KEY UPDATE`.
- **Safe resource cleanup**: Connections and cursors are always closed in `finally` blocks, and order placement uses transactions (`start_transaction()` / `rollback()`).

---

## 📝 Notes

- These are educational examples; do not use sample schemas or default settings as production configurations.
- `mysql_connection.py` interpolates the database identifier inside `CREATE DATABASE IF NOT EXISTS`; only pass trusted database names to `get_connection()`.
- Re-running an SQL project targets the same dedicated database and sample IDs. Review its statements before pointing at an existing database.
