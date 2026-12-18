# Import the mysql.connector module
import mysql.connector as mysql

# Connect to the MySQL database
mydb = mysql.connect(
  host="localhost",
  user="root",
  password="root",
  database="techmart",
)

# Create a cursor object to interact with the database
cursor = mydb.cursor()

# Execute a query to fetch all records from the customers table
if mydb.is_connected():
    print("Connected to MySQL database")

# Execute a query to fetch all records from the customers table
customer_list = cursor.execute("SELECT * FROM customers")

# Fetch and print the results
for customer in cursor.fetchall():
    print(customer)

# Create a new table for products
cursor.execute("""
    CREATE TABLE IF NOT EXISTS products (
        product_id INT AUTO_INCREMENT PRIMARY KEY,
        product_name VARCHAR(255) NOT NULL,
        price DECIMAL(10, 2) NOT NULL,
        stock_quantity INT NOT NULL
    )
""")

# Insert sample data into the products table
cursor.execute("""
    INSERT INTO products (product_name, price, stock_quantity)
    VALUES  ('Laptop', 1200.00, 10),
            ('Smartphone', 800.00, 20),
            ('Headphones', 150.00, 30),
            ('Tablet', 400.00, 15)
""")


# Commit the changes to the database
mydb.commit()

# Execute a query to fetch all records from the products table
cursor.execute("SELECT * FROM products")
for product in cursor.fetchall():
    print(product)