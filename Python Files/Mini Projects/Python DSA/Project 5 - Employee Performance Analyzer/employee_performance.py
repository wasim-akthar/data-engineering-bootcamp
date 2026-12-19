"""
=====================================================================
     PROJECT 5 - EMPLOYEE PERFORMANCE ANALYZER
=====================================================================

Name        : J. Wasim Akthar
Date        : 19/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
"""

import os

employees = {
    "Arun": 85,
    "Priya": 92,
    "Kumar": 70,
    "Meena": 95,
    "Ravi": 80,
}


# ====================================================================
# Q1. Store employee names and performance scores.
# ====================================================================

# ---- Write your answer below ----
print(employees)

# ---- Output ----
# {'Arun': 85, 'Priya': 92, 'Kumar': 70, 'Meena': 95, 'Ravi': 80}


# ====================================================================
# Q2. Find the second-lowest score without built-in sorting.
# ====================================================================

# ---- Write your answer below ----
scores = list(employees.values())
lowest = scores[0]
second_lowest = scores[0]
for score in scores:
    if score < lowest:
        second_lowest = lowest
        lowest = score
    elif score < second_lowest:
        second_lowest = score
print("Second Lowest Score:", second_lowest)

# ---- Output ----
# Second Lowest Score: 80


# ====================================================================
# Q3. Find employees with scores above the average.
# ====================================================================

# ---- Write your answer below ----
total = 0
for score in employees.values():
    total += score
average = total / len(employees)

above_average = []
for name, score in employees.items():
    if score > average:
        above_average.append(name)
print("Average Score:", average)
print("Above Average:", ", ".join(above_average))

# ---- Output ----
# Average Score: 84.4
# Above Average: Arun, Priya, Meena


# ====================================================================
# Q4. Identify duplicate employee records.
# ====================================================================

# ---- Write your answer below ----
employee_records = list(employees.items()) + [("Arun", 85)]
seen = set()
duplicates = []
for name, score in employee_records:
    record = (name, score)
    if record in seen:
        duplicates.append(record)
    seen.add(record)
print("Duplicate Employee Records:", duplicates)

# ---- Output ----
# Duplicate Employee Records: [('Arun', 85)]


# ====================================================================
# Q5. Rank employees based on scores using Bubble Sort.
# ====================================================================

# ---- Write your answer below ----
ranked = list(employees.items())
for i in range(len(ranked)):
    for j in range(len(ranked) - i - 1):
        if ranked[j][1] < ranked[j + 1][1]:
            ranked[j], ranked[j + 1] = ranked[j + 1], ranked[j]
print(ranked)

# ---- Output ----
# Meena 95, Priya 92, Arun 85, Ravi 80, Kumar 70


# ====================================================================
# Q6. Search for an employee using Linear Search.
# ====================================================================

# ---- Write your answer below ----
def linear_search(employee_list, target_name):
    for name, score in employee_list:
        if name == target_name:
            return score
    return None


print("Score of Priya:", linear_search(list(employees.items()), "Priya"))

# ---- Output ----
# Score of Priya: 92


# ====================================================================
# Q7. Find the employee with the longest name.
# ====================================================================

# ---- Write your answer below ----
longest_name = ""
for name in employees:
    if len(name) > len(longest_name):
        longest_name = name
print("Longest Name:", longest_name)

# ---- Output ----
# Longest Name: Priya


# ====================================================================
# Q8. Save employee performance reports into a file.
# ====================================================================

# ---- Write your answer below ----
report_path = os.path.join(
    os.path.dirname(__file__), "employee_performance_report.txt"
)
with open(report_path, "w") as file:
    for name, score in employees.items():
        file.write(name + ": " + str(score) + "\n")

with open(report_path, "r") as file:
    print(file.read())

# ---- Output ----
# Arun: 85
# Priya: 92
# Kumar: 70
# Meena: 95
# Ravi: 80
