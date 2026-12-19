"""
=====================================================================
     PROJECT 2 - HOSPITAL PATIENT MANAGEMENT SYSTEM
=====================================================================

Name        : J. Wasim Akthar
Date        : 19/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
"""

patients = [
    {"id": 1, "name": "Ravi", "age": 45, "dept": "Cardiology"},
    {"id": 2, "name": "Priya", "age": 30, "dept": "Neurology"},
    {"id": 3, "name": "Arun", "age": 60, "dept": "Cardiology"},
    {"id": 4, "name": "Meena", "age": 25, "dept": "Neurology"},
]


# ====================================================================
# Q1. Store patient details using a dictionary.
# ====================================================================

# ---- Write your answer below ----
patient = {"id": 5, "name": "Kumar", "age": 38, "dept": "Orthopaedics"}
print(patient)

# ---- Output ----
# {'id': 5, 'name': 'Kumar', 'age': 38, 'dept': 'Orthopaedics'}


# ====================================================================
# Q2. Find the oldest patient without using max().
# ====================================================================

# ---- Write your answer below ----
oldest = patients[0]
for current in patients:
    if current["age"] > oldest["age"]:
        oldest = current
print("Oldest Patient:", oldest["name"])

# ---- Output ----
# Oldest Patient: Arun


# ====================================================================
# Q3. Count the number of patients in each department.
# ====================================================================

# ---- Write your answer below ----
department_counts = {}
for patient in patients:
    department = patient["dept"]
    department_counts[department] = department_counts.get(department, 0) + 1

for department, count in department_counts.items():
    print(department + ": " + str(count))

# ---- Output ----
# Cardiology: 2
# Neurology: 2


# ====================================================================
# Q4. Identify duplicate patient IDs.
# ====================================================================

# ---- Write your answer below ----
seen_ids = set()
duplicate_ids = set()
for patient in patients:
    if patient["id"] in seen_ids:
        duplicate_ids.add(patient["id"])
    seen_ids.add(patient["id"])
print("Duplicate Patient IDs:", duplicate_ids)

# ---- Output ----
# Duplicate Patient IDs: set()


# ====================================================================
# Q5. Search for a patient using patient ID.
# ====================================================================

# ---- Write your answer below ----
def search_patient(patient_list, patient_id):
    for patient in patient_list:
        if patient["id"] == patient_id:
            return patient
    return None


print(search_patient(patients, 3))

# ---- Output ----
# {'id': 3, 'name': 'Arun', 'age': 60, 'dept': 'Cardiology'}


# ====================================================================
# Q6. Implement a queue system for patient appointments.
# ====================================================================

# ---- Write your answer below ----
appointment_queue = []


def add_appointment(name):
    appointment_queue.append(name)


def attend_patient():
    if appointment_queue:
        return appointment_queue.pop(0)
    return None


add_appointment("Ravi")
add_appointment("Priya")
print(attend_patient())
print(appointment_queue)

# ---- Output ----
# Ravi
# ['Priya']


# ====================================================================
# Q7. Give emergency patients priority over normal patients.
# ====================================================================

# ---- Write your answer below ----
normal_queue = ["Ravi", "Priya"]
emergency_queue = ["Arun"]


def attend_next():
    if emergency_queue:
        return emergency_queue.pop(0)
    if normal_queue:
        return normal_queue.pop(0)
    return None


print(attend_next())
print(attend_next())

# ---- Output ----
# Arun
# Ravi
