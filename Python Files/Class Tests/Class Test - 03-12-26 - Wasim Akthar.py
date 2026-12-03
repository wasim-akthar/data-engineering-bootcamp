import re

# =====================================================================
#         Topic : Functions, Lambda, Regex and Scope
# =====================================================================
# Q1. 
# Given a list of employee salaries, use lambda and filter() to
# display the salaries above Rs. 30,000.
# =====================================================================
salaries = [25000, 32000, 45000, 28000, 51000, 30000]

# ---- Write your answer below ----
filtered_salaries = list(filter(lambda salary: salary > 30000, salaries))
print("Filtered Salaries: ", filtered_salaries)

# =====================================================================
# Q2. 
# Given a paragraph containing mobile numbers and email addresses,
# use regex (the re module) to extract both.
# =====================================================================
text = ("Contact Arun at 9876543210 or arun@example.com. "
        "For support write to help@shop.in or call 9123456780.")

# ---- Write your answer below ----
mobile_numbers = re.findall(r"/d{10}", text)
person_email = re.findall(r"^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9]\.[a-zA-Z]{2,}", text)

# =====================================================================
# Q3.
# Create a function with a global variable total_sales. Update the
# value whenever a product is sold.
# =====================================================================

# ---- Write your answer below ----
total_sales = 10000

def product_sold(amount: int): 
  return total_sales + amount

total_sales += product_sold(100000)

# =====================================================================
# Q4. 
# Given a list of student names and marks, use lambda and sorted()
# to arrange the students in descending order of marks.
# =====================================================================
students = [("Priya", 78), ("Karthik", 92), ("Meena", 85), ("Ravi", 67)]

# ---- Write your answer below ----
ranked_marks = list(sorted(students, key=lambda student: student[1]))

# =====================================================================
# Q5. [10 Marks]
# Create a nested function to calculate an employee bonus using
# nonlocal. Update the bonus amount inside the inner function.
# =====================================================================

# ---- Write your answer below ----
salary = 20000
def salary_amount(salary):
  if(salary <= 0):
    salary = 10000
  def hike(salary):
    return salary + salary * 0.1
  hike(salary)
salary_amount()


# ********* End *********