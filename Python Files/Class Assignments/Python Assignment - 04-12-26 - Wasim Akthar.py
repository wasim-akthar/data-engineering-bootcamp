"""
=====================================================================
     PYTHON PROGRAMMING - ASSIGNMENT / PRACTICE QUESTIONS
     Topics : String, List, Set, Tuple, Dictionary
     Total  : 50 Questions (5 topics x 10 questions)
=====================================================================

Name        : J. Wasim Akthar
Date        : 04/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
  3. Keep the answers inside this file so it can be submitted as is.
"""




######################################################################
#  1. STRING - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Write a Python program to count the number of characters in a
# string.
# ====================================================================

# ---- Write your answer below ----
text = "Python"
print("Number of characters:", len(text))

# ---- Output ----
# Number of characters: 6



# ====================================================================
# Q2. Write a program to convert a string into uppercase and
# lowercase.
# ====================================================================

# ---- Write your answer below ----
text = "Python Programming"
print("Uppercase:", text.upper())
print("Lowercase:", text.lower())

# ---- Output ----
# Uppercase: PYTHON PROGRAMMING
# Lowercase: python programming



# ====================================================================
# Q3. Write a program to reverse a string without using slicing.
# ====================================================================

# ---- Write your answer below ----
text = "Python"
reversed_text = ""
for character in text:
    reversed_text = character + reversed_text
print("Reversed string:", reversed_text)

# ---- Output ----
# Reversed string: nohtyP



# ====================================================================
# Q4. Write a program to count the number of vowels in a given
# string.
# ====================================================================

# ---- Write your answer below ----
text = "Python Programming"
vowel_count = 0
for character in text.lower():
    if character in "aeiou":
        vowel_count += 1
print("Number of vowels:", vowel_count)

# ---- Output ----
# Number of vowels: 4



# ====================================================================
# Q5. Write a program to check whether a string is a palindrome.
# ====================================================================

# ---- Write your answer below ----
text = "madam"
reversed_text = ""
for character in text:
    reversed_text = character + reversed_text
print("Is palindrome:", text == reversed_text)

# ---- Output ----
# Is palindrome: True



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Write a program to count the frequency of each character in a
# string.
# ====================================================================

# ---- Write your answer below ----
text = "banana"
character_frequency = {}
for character in text:
    if character in character_frequency:
        character_frequency[character] += 1
    else:
        character_frequency[character] = 1
print(character_frequency)

# ---- Output ----
# {'b': 1, 'a': 3, 'n': 2}



# ====================================================================
# Q7. Write a program to remove all spaces from a given string.
# ====================================================================

# ---- Write your answer below ----
text = "Python is easy"
text_without_spaces = text.replace(" ", "")
print("Without spaces:", text_without_spaces)

# ---- Output ----
# Without spaces: Pythoniseasy



# ====================================================================
# Q8. Write a program to find the first non-repeating character in a
# string.
# ====================================================================

# ---- Write your answer below ----
text = "aabbccd"
character_frequency = {}
for character in text:
    character_frequency[character] = character_frequency.get(character, 0) + 1

first_non_repeating = None
for character in text:
    if character_frequency[character] == 1:
        first_non_repeating = character
        break
print("First non-repeating character:", first_non_repeating)

# ---- Output ----
# First non-repeating character: d



# ====================================================================
# Q9. Write a program to check whether two strings are anagrams.
# ====================================================================

# ---- Write your answer below ----
text1 = "listen"
text2 = "silent"
are_anagrams = sorted(text1) == sorted(text2)
print("Are anagrams:", are_anagrams)

# ---- Output ----
# Are anagrams: True



# ====================================================================
# Q10. Given a sentence, find the longest word without using
# external libraries.
# ====================================================================
sentence = "Python makes programming simple and powerful"

# ---- Write your answer below ----
words = sentence.split()
longest_word = words[0]
for word in words:
    if len(word) > len(longest_word):
        longest_word = word
print("Longest word:", longest_word)

# ---- Output ----
# Longest word: programming




######################################################################
#  2. LIST - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create a list of 10 numbers and print all elements using a
# loop.
# ====================================================================

# ---- Write your answer below ----
numbers = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
for number in numbers:
    print(number)

# ---- Output ----
# 10
# 20
# 30
# 40
# 50
# 60
# 70
# 80
# 90
# 100



# ====================================================================
# Q2. Find the largest and smallest number in a list.
# ====================================================================

# ---- Write your answer below ----
numbers = [12, 45, 7, 23, 89, 34]
print("Largest:", max(numbers))
print("Smallest:", min(numbers))

# ---- Output ----
# Largest: 89
# Smallest: 7



# ====================================================================
# Q3. Calculate the sum and average of all numbers in a list.
# ====================================================================

# ---- Write your answer below ----
numbers = [10, 20, 30, 40, 50]
total = sum(numbers)
average = total / len(numbers)
print("Sum:", total)
print("Average:", average)

# ---- Output ----
# Sum: 150
# Average: 30.0



# ====================================================================
# Q4. Add a new element to a list using append() and insert().
# ====================================================================

# ---- Write your answer below ----
numbers = [10, 20, 30]
numbers.append(40)
numbers.insert(1, 15)
print(numbers)

# ---- Output ----
# [10, 15, 20, 30, 40]



# ====================================================================
# Q5. Remove duplicate elements from a list.
# ====================================================================

# ---- Write your answer below ----
numbers = [1, 2, 2, 3, 4, 4, 5]
unique_numbers = []
for number in numbers:
    if number not in unique_numbers:
        unique_numbers.append(number)
print(unique_numbers)

# ---- Output ----
# [1, 2, 3, 4, 5]



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Find the second-largest number in a list.
# ====================================================================

# ---- Write your answer below ----
numbers = [12, 45, 7, 23, 89, 34]
unique_numbers = list(set(numbers))
unique_numbers.sort()
second_largest = unique_numbers[-2]
print("Second-largest:", second_largest)

# ---- Output ----
# Second-largest: 45



# ====================================================================
# Q7. Separate even and odd numbers into two different lists.
# ====================================================================

# ---- Write your answer below ----
numbers = [10, 21, 22, 33, 40, 55, 68]
even_numbers = []
odd_numbers = []
for number in numbers:
    if number % 2 == 0:
        even_numbers.append(number)
    else:
        odd_numbers.append(number)
print("Even:", even_numbers)
print("Odd:", odd_numbers)

# ---- Output ----
# Even: [10, 22, 40, 68]
# Odd: [21, 33, 55]



# ====================================================================
# Q8. Merge two lists and sort the final list.
# ====================================================================

# ---- Write your answer below ----
list1 = [3, 1, 5]
list2 = [8, 2, 4]
merged_list = list1 + list2
merged_list.sort()
print("Sorted merged list:", merged_list)

# ---- Output ----
# Sorted merged list: [1, 2, 3, 4, 5, 8]



# ====================================================================
# Q9. Find the common elements between two lists.
# ====================================================================

# ---- Write your answer below ----
list1 = [1, 2, 3, 4, 5]
list2 = [4, 5, 6, 7, 8]
common_elements = []
for element in list1:
    if element in list2 and element not in common_elements:
        common_elements.append(element)
print("Common elements:", common_elements)

# ---- Output ----
# Common elements: [4, 5]



# ====================================================================
# Q10. Rotate a list to the right by two positions.
# ====================================================================

# ---- Write your answer below ----
numbers = [1, 2, 3, 4, 5]
positions = 2
positions = positions % len(numbers)
rotated_list = numbers[-positions:] + numbers[:-positions]
print("Rotated list:", rotated_list)

# ---- Output ----
# Rotated list: [4, 5, 1, 2, 3]




######################################################################
#  3. SET - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create two sets of student names and display their elements.
# ====================================================================

# ---- Write your answer below ----
set1 = {"Aisha", "Rahul", "Wasim"}
set2 = {"Rahul", "Kavya", "Arun"}
print("Set 1:", sorted(set1))
print("Set 2:", sorted(set2))

# ---- Output ----
# Set 1: ['Aisha', 'Rahul', 'Wasim']
# Set 2: ['Arun', 'Kavya', 'Rahul']



# ====================================================================
# Q2. Add an element to a set using add().
# ====================================================================

# ---- Write your answer below ----
student_names = {"Aisha", "Rahul"}
student_names.add("Wasim")
print(sorted(student_names))

# ---- Output ----
# ['Aisha', 'Rahul', 'Wasim']



# ====================================================================
# Q3. Remove an element using remove() and discard().
# ====================================================================

# ---- Write your answer below ----
student_names = {"Aisha", "Rahul", "Wasim", "Arun"}
student_names.remove("Rahul")
student_names.discard("Kavya")
print(sorted(student_names))

# ---- Output ----
# ['Aisha', 'Arun', 'Wasim']



# ====================================================================
# Q4. Find the union of two sets.
# ====================================================================

# ---- Write your answer below ----
set1 = {"Aisha", "Rahul", "Wasim"}
set2 = {"Rahul", "Kavya", "Arun"}
print("Union:", sorted(set1 | set2))

# ---- Output ----
# Union: ['Aisha', 'Arun', 'Kavya', 'Rahul', 'Wasim']



# ====================================================================
# Q5. Find the intersection of two sets.
# ====================================================================

# ---- Write your answer below ----
set1 = {"Aisha", "Rahul", "Wasim"}
set2 = {"Rahul", "Kavya", "Arun"}
print("Intersection:", sorted(set1 & set2))

# ---- Output ----
# Intersection: ['Rahul']



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Find the difference between two sets of employees.
# ====================================================================

# ---- Write your answer below ----
employees1 = {"Arun", "Rahul", "Aisha"}
employees2 = {"Rahul", "Wasim", "Kavya"}
print("Difference:", sorted(employees1 - employees2))

# ---- Output ----
# Difference: ['Aisha', 'Arun']



# ====================================================================
# Q7. Find the symmetric difference between two sets.
# ====================================================================

# ---- Write your answer below ----
set1 = {"Arun", "Rahul", "Aisha"}
set2 = {"Rahul", "Wasim", "Kavya"}
print("Symmetric difference:", sorted(set1 ^ set2))

# ---- Output ----
# Symmetric difference: ['Aisha', 'Arun', 'Kavya', 'Wasim']



# ====================================================================
# Q8. Find common subjects studied by two students.
# ====================================================================

# ---- Write your answer below ----
subjects1 = {"Math", "Physics", "Chemistry"}
subjects2 = {"Physics", "Computer Science", "Math"}
print("Common subjects:", sorted(subjects1 & subjects2))

# ---- Output ----
# Common subjects: ['Math', 'Physics']



# ====================================================================
# Q9. Check whether one set is a subset of another set.
# ====================================================================

# ---- Write your answer below ----
set1 = {1, 2, 3}
set2 = {1, 2, 3, 4, 5}
print("Is set1 a subset:", set1.issubset(set2))

# ---- Output ----
# Is set1 a subset: True



# ====================================================================
# Q10. Given a list of email IDs, remove duplicates using a set.
# ====================================================================
emails = ["a@x.com", "b@x.com", "a@x.com", "c@x.com", "b@x.com"]

# ---- Write your answer below ----
unique_emails = set(emails)
print(sorted(unique_emails))

# ---- Output ----
# ['a@x.com', 'b@x.com', 'c@x.com']




######################################################################
#  4. TUPLE - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create a tuple containing five employee names and print each
# name.
# ====================================================================

# ---- Write your answer below ----
employee_names = ("Aisha", "Rahul", "Wasim", "Kavya", "Arun")
for name in employee_names:
    print(name)

# ---- Output ----
# Aisha
# Rahul
# Wasim
# Kavya
# Arun



# ====================================================================
# Q2. Access the first, last, and middle elements of a tuple.
# ====================================================================

# ---- Write your answer below ----
employee_names = ("Aisha", "Rahul", "Wasim", "Kavya", "Arun")
middle_index = len(employee_names) // 2
print("First:", employee_names[0])
print("Middle:", employee_names[middle_index])
print("Last:", employee_names[-1])

# ---- Output ----
# First: Aisha
# Middle: Wasim
# Last: Arun



# ====================================================================
# Q3. Find the length of a tuple.
# ====================================================================

# ---- Write your answer below ----
employee_names = ("Aisha", "Rahul", "Wasim", "Kavya", "Arun")
print("Tuple length:", len(employee_names))

# ---- Output ----
# Tuple length: 5



# ====================================================================
# Q4. Count how many times a particular number occurs using count().
# ====================================================================

# ---- Write your answer below ----
numbers = (10, 20, 10, 30, 10, 40)
print("Count of 10:", numbers.count(10))

# ---- Output ----
# Count of 10: 3



# ====================================================================
# Q5. Find the index of a given element using index().
# ====================================================================

# ---- Write your answer below ----
employee_names = ("Aisha", "Rahul", "Wasim", "Kavya", "Arun")
print("Index of Wasim:", employee_names.index("Wasim"))

# ---- Output ----
# Index of Wasim: 2



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Find the maximum and minimum values in a tuple.
# ====================================================================

# ---- Write your answer below ----
numbers = (12, 45, 7, 23, 89, 34)
print("Maximum:", max(numbers))
print("Minimum:", min(numbers))

# ---- Output ----
# Maximum: 89
# Minimum: 7



# ====================================================================
# Q7. Convert a tuple into a list, update one element, and convert
# it back into a tuple.
# ====================================================================

# ---- Write your answer below ----
numbers = (10, 20, 30, 40)
numbers_list = list(numbers)
numbers_list[1] = 25
numbers = tuple(numbers_list)
print(numbers)

# ---- Output ----
# (10, 25, 30, 40)



# ====================================================================
# Q8. Combine two tuples into a single tuple.
# ====================================================================

# ---- Write your answer below ----
tuple1 = (1, 2, 3)
tuple2 = (4, 5, 6)
combined_tuple = tuple1 + tuple2
print(combined_tuple)

# ---- Output ----
# (1, 2, 3, 4, 5, 6)



# ====================================================================
# Q9. Unpack a tuple containing employee details into separate
# variables.
# ====================================================================

# ---- Write your answer below ----
employee_details = ("Aisha", 101, 50000)
name, employee_id, salary = employee_details
print("Name:", name)
print("Employee ID:", employee_id)
print("Salary:", salary)

# ---- Output ----
# Name: Aisha
# Employee ID: 101
# Salary: 50000



# ====================================================================
# Q10. Find the second-largest number in a tuple.
# ====================================================================

# ---- Write your answer below ----
numbers = (12, 45, 7, 23, 89, 34)
unique_numbers = tuple(set(numbers))
sorted_numbers = sorted(unique_numbers)
second_largest = sorted_numbers[-2]
print("Second-largest:", second_largest)

# ---- Output ----
# Second-largest: 45




######################################################################
#  5. DICTIONARY - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create a dictionary containing employee ID, name, and salary.
# ====================================================================

# ---- Write your answer below ----
employee = {
    "employee_id": 101,
    "name": "Aisha",
    "salary": 50000
}
print(employee)

# ---- Output ----
# {'employee_id': 101, 'name': 'Aisha', 'salary': 50000}



# ====================================================================
# Q2. Access dictionary values using their keys.
# ====================================================================

# ---- Write your answer below ----
employee = {
    "employee_id": 101,
    "name": "Aisha",
    "salary": 50000
}
print("Employee ID:", employee["employee_id"])
print("Name:", employee["name"])
print("Salary:", employee["salary"])

# ---- Output ----
# Employee ID: 101
# Name: Aisha
# Salary: 50000



# ====================================================================
# Q3. Add a new key-value pair to an existing dictionary.
# ====================================================================

# ---- Write your answer below ----
employee = {"employee_id": 101, "name": "Aisha", "salary": 50000}
employee["department"] = "Data Engineering"
print(employee)

# ---- Output ----
# {'employee_id': 101, 'name': 'Aisha', 'salary': 50000, 'department': 'Data Engineering'}



# ====================================================================
# Q4. Update an employee's salary.
# ====================================================================

# ---- Write your answer below ----
employee = {"employee_id": 101, "name": "Aisha", "salary": 50000}
employee["salary"] = 60000
print("Updated salary:", employee["salary"])

# ---- Output ----
# Updated salary: 60000



# ====================================================================
# Q5. Delete a particular key using pop().
# ====================================================================

# ---- Write your answer below ----
employee = {
    "employee_id": 101,
    "name": "Aisha",
    "salary": 50000,
    "department": "Data Engineering"
}
removed_value = employee.pop("department")
print("Removed value:", removed_value)
print(employee)

# ---- Output ----
# Removed value: Data Engineering
# {'employee_id': 101, 'name': 'Aisha', 'salary': 50000}



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Count the frequency of each word in a sentence using a
# dictionary.
# ====================================================================

# ---- Write your answer below ----
sentence = "python is easy and python is powerful"
word_frequency = {}
for word in sentence.split():
    word_frequency[word] = word_frequency.get(word, 0) + 1
print(word_frequency)

# ---- Output ----
# {'python': 2, 'is': 2, 'easy': 1, 'and': 1, 'powerful': 1}



# ====================================================================
# Q7. Find the key with the maximum value in a dictionary.
# ====================================================================

# ---- Write your answer below ----
marks = {"Aisha": 78, "Rahul": 85, "Wasim": 92, "Kavya": 88}
key_with_maximum_value = max(marks, key=marks.get)
print("Key with maximum value:", key_with_maximum_value)

# ---- Output ----
# Key with maximum value: Wasim



# ====================================================================
# Q8. Merge two dictionaries.
# ====================================================================

# ---- Write your answer below ----
dict1 = {"A": 1, "B": 2}
dict2 = {"C": 3, "D": 4}
merged_dictionary = dict1.copy()
merged_dictionary.update(dict2)
print(merged_dictionary)

# ---- Output ----
# {'A': 1, 'B': 2, 'C': 3, 'D': 4}



# ====================================================================
# Q9. Create a dictionary from two lists (one containing keys and
# another containing values).
# ====================================================================

# ---- Write your answer below ----
keys = ["Name", "Course", "Duration"]
values = ["Wasim", "Data Engineering", "3 months"]
created_dictionary = dict(zip(keys, values))
print(created_dictionary)

# ---- Output ----
# {'Name': 'Wasim', 'Course': 'Data Engineering', 'Duration': '3 months'}



# ====================================================================
# Q10. Create a student marks dictionary and find the student who
# scored the highest marks.
# ====================================================================

# ---- Write your answer below ----
student_marks = {
    "Aisha": 78,
    "Rahul": 85,
    "Wasim": 92,
    "Kavya": 88
}
top_student = max(student_marks, key=student_marks.get)
print("Highest marks:", student_marks[top_student])
print("Top student:", top_student)

# ---- Output ----
# Highest marks: 92
# Top student: Wasim
