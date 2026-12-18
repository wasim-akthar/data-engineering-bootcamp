# Databricks notebook source
# MAGIC %sql
# MAGIC DROP TABLE customers;
# MAGIC CREATE TABLE customers (
# MAGIC     cus_id INT,
# MAGIC     cus_name VARCHAR(100),
# MAGIC     cus_age INT,
# MAGIC     cus_city VARCHAR(100),
# MAGIC     cus_phone BIGINT
# MAGIC     )

# COMMAND ----------

# MAGIC %sql
# MAGIC INSERT INTO customers VALUES
# MAGIC (1,'Ravi',25,'Hyderabad',9876543210),
# MAGIC (2,'Rajesh',28,'Bangalore',9876543211),
# MAGIC (3,'Venkat',30,'Hyderabad',9876543212),
# MAGIC (4,'Ramesh',29,'Bangalore',9876543213),
# MAGIC (5,'Sanjay',35,'Hyderabad',9876543214),
# MAGIC (6,'Suresh',32,'Bangalore',987696333);

# COMMAND ----------

df = spark.sql("SELECT * FROM customers")
display(df)
df.show()

# COMMAND ----------

hyd_ppl = spark.sql("SELECT * FROM customers WHERE cus_city = 'Hyderabad'")
display(hyd_ppl)
hyd_ppl.show()

# COMMAND ----------

# MAGIC %sql
# MAGIC UPDATE customers SET cus_city = "Chennai" WHERE cus_id = 3;