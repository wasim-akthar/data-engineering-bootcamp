"""
=====================================================================
     PROJECT 7 - STUDENT RESULT MANAGEMENT SYSTEM
=====================================================================

Name        : J. Wasim Akthar
Date        : 19/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
"""

import os

students = {
    101: {"name": "Arun", "maths": 80, "science": 70, "english": 75},
    102: {"name": "Priya", "maths": 90, "science": 85, "english": 88},
    103: {"name": "Kumar", "maths": 60, "science": 55, "english": 65},
}


# ====================================================================
# Q1. Store student names and subject marks using nested dictionaries.
# ====================================================================

# ---- Write your answer below ----
print(students)

# ---- Output ----
# Nested dictionary containing 3 students and 3 subjects each


# ====================================================================
# Q2. Calculate total and average marks.
# ====================================================================

# ---- Write your answer below ----
for student_id, details in students.items():
    total = details["maths"] + details["science"] + details["english"]
    average = total / 3
    print(details["name"], "Total:", total, "Average:", round(average, 2))

# ---- Output ----
# Arun Total: 225 Average: 75.0
# Priya Total: 263 Average: 87.67
# Kumar Total: 180 Average: 60.0


# ====================================================================
# Q3. Find the second-highest scorer without using sort().
# ====================================================================

# ---- Write your answer below ----
highest_total = -1
second_highest_total = -1
highest_student = ""
second_highest_student = ""
for details in students.values():
    total = details["maths"] + details["science"] + details["english"]
    if total > highest_total:
        second_highest_total = highest_total
        second_highest_student = highest_student
        highest_total = total
        highest_student = details["name"]
    elif total > second_highest_total:
        second_highest_total = total
        second_highest_student = details["name"]
print("Second Highest Scorer:", second_highest_student, second_highest_total)

# ---- Output ----
# Second Highest Scorer: Arun 225


# ====================================================================
# Q4. Identify students who failed in any subject.
# ====================================================================

# ---- Write your answer below ----
failed_students = []
for details in students.values():
    for subject, mark in details.items():
        if subject != "name" and mark < 40:
            failed_students.append(details["name"])
            break
print("Failed Students:", failed_students)

# ---- Output ----
# Failed Students: []


# ====================================================================
# Q5. Find the most difficult subject based on average marks.
# ====================================================================

# ---- Write your answer below ----
subject_totals = {"maths": 0, "science": 0, "english": 0}
for details in students.values():
    subject_totals["maths"] += details["maths"]
    subject_totals["science"] += details["science"]
    subject_totals["english"] += details["english"]

subject_average = {}
for subject, total in subject_totals.items():
    subject_average[subject] = total / len(students)

difficult_subject = ""
lowest_average = 101
for subject, average in subject_average.items():
    if average < lowest_average:
        lowest_average = average
        difficult_subject = subject
print("Most Difficult Subject:", difficult_subject)
print("Average:", lowest_average)

# ---- Output ----
# Most Difficult Subject: science
# Average: 70.0


# ====================================================================
# Q6. Rank students using Bubble Sort.
# ====================================================================

# ---- Write your answer below ----
ranked_students = list(students.items())
for i in range(len(ranked_students)):
    for j in range(len(ranked_students) - i - 1):
        first_details = ranked_students[j][1]
        second_details = ranked_students[j + 1][1]
        first_total = (
            first_details["maths"]
            + first_details["science"]
            + first_details["english"]
        )
        second_total = (
            second_details["maths"]
            + second_details["science"]
            + second_details["english"]
        )
        if first_total < second_total:
            ranked_students[j], ranked_students[j + 1] = (
                ranked_students[j + 1],
                ranked_students[j],
            )
print(ranked_students)

# ---- Output ----
# Priya, Arun, Kumar


# ====================================================================
# Q7. Search for a student using Binary Search after sorting by ID.
# ====================================================================

# ---- Write your answer below ----
student_ids = sorted(students)


def binary_search(student_ids, target_id):
    low = 0
    high = len(student_ids) - 1
    while low <= high:
        middle = (low + high) // 2
        if student_ids[middle] == target_id:
            return students[target_id]
        if student_ids[middle] < target_id:
            low = middle + 1
        else:
            high = middle - 1
    return None


print(binary_search(student_ids, 102))

# ---- Output ----
# {'name': 'Priya', 'maths': 90, 'science': 85, 'english': 88}


# ====================================================================
# Q8. Generate a result report in a text file.
# ====================================================================

# ---- Write your answer below ----
report_path = os.path.join(
    os.path.dirname(__file__), "student_result_report.txt"
)
with open(report_path, "w") as file:
    for student_id, details in students.items():
        total = details["maths"] + details["science"] + details["english"]
        average = total / 3
        file.write(
            str(student_id) + " "
            + details["name"] + " "
            + "Total=" + str(total) + " "
            + "Average=" + str(round(average, 2)) + "\n"
        )

with open(report_path, "r") as file:
    print(file.read())

# ---- Output ----
# 101 Arun Total=225 Average=75.0
# 102 Priya Total=263 Average=87.67
# 103 Kumar Total=180 Average=60.0
