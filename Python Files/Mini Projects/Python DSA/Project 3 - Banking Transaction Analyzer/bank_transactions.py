"""
=====================================================================
     PROJECT 3 - BANKING TRANSACTION ANALYZER
=====================================================================

Name        : J. Wasim Akthar
Date        : 19/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
"""

import os

transactions = [1000, -500, 2000, -300, 1000, -700]
target = 1500


# ====================================================================
# Q1. Store customer transactions in a list.
# ====================================================================

# ---- Write your answer below ----
print(transactions)

# ---- Output ----
# [1000, -500, 2000, -300, 1000, -700]


# ====================================================================
# Q2. Calculate total deposits and withdrawals.
# ====================================================================

# ---- Write your answer below ----
total_deposit = 0
total_withdrawal = 0
for amount in transactions:
    if amount >= 0:
        total_deposit += amount
    else:
        total_withdrawal += abs(amount)

print("Total Deposit:", total_deposit)
print("Total Withdrawal:", total_withdrawal)

# ---- Output ----
# Total Deposit: 4000
# Total Withdrawal: 1500


# ====================================================================
# Q3. Find the highest transaction without using max().
# ====================================================================

# ---- Write your answer below ----
highest = transactions[0]
for amount in transactions:
    if amount > highest:
        highest = amount
print("Highest Transaction:", highest)

# ---- Output ----
# Highest Transaction: 2000


# ====================================================================
# Q4. Find the first repeated transaction amount.
# ====================================================================

# ---- Write your answer below ----
seen = set()
repeated = None
for amount in transactions:
    if amount in seen:
        repeated = amount
        break
    seen.add(amount)
print("Repeated Transaction:", repeated)

# ---- Output ----
# Repeated Transaction: 1000


# ====================================================================
# Q5. Identify customers who have a negative balance.
# ====================================================================

# ---- Write your answer below ----
customer_balances = {"Arun": 1000, "Priya": -300, "Kumar": 500}
negative_customers = []
for customer, balance in customer_balances.items():
    if balance < 0:
        negative_customers.append(customer)
print("Negative Balance Customers:", ", ".join(negative_customers))

# ---- Output ----
# Negative Balance Customers: Priya


# ====================================================================
# Q6. Find two transactions whose sum equals a given target amount.
# ====================================================================

# ---- Write your answer below ----
pair = None
for i in range(len(transactions)):
    for j in range(i + 1, len(transactions)):
        first = transactions[i]
        second = abs(transactions[j])
        if first + second == target:
            pair = (first, second)
            break
    if pair:
        break
print("Pair for Target 1500: " + str(pair[0]) + ", " + str(pair[1]))

# ---- Output ----
# Pair for Target 1500: 1000, 500


# ====================================================================
# Q7. Detect customers who perform more than three withdrawals.
# ====================================================================

# ---- Write your answer below ----
customer_withdrawals = {"Arun": 4, "Priya": 2, "Kumar": 5}
frequent_withdrawers = []
for customer, count in customer_withdrawals.items():
    if count > 3:
        frequent_withdrawers.append(customer)
print("Customers with More Than Three Withdrawals:",
      ", ".join(frequent_withdrawers))

# ---- Output ----
# Customers with More Than Three Withdrawals: Arun, Kumar


# ====================================================================
# Q8. Store transaction history in a text file.
# ====================================================================

# ---- Write your answer below ----
history_path = os.path.join(os.path.dirname(__file__), "transaction_history.txt")
with open(history_path, "w") as file:
    for amount in transactions:
        file.write(str(amount) + "\n")

with open(history_path, "r") as file:
    print(file.read())

# ---- Output ----
# 1000
# -500
# 2000
# -300
# 1000
# -700
