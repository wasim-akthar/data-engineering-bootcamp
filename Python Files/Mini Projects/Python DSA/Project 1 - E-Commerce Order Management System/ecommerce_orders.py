"""
=====================================================================
     PROJECT 1 - E-COMMERCE ORDER MANAGEMENT SYSTEM
=====================================================================

Name        : J. Wasim Akthar
Date        : 19/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
"""

orders = [
    {"id": 101, "customer_id": 1, "name": "Arun", "price": 2500},
    {"id": 102, "customer_id": 2, "name": "Priya", "price": 4500},
    {"id": 103, "customer_id": 3, "name": "Kumar", "price": 1500},
    {"id": 104, "customer_id": 1, "name": "Arun", "price": 3000},
]


# ====================================================================
# Q1. Create a function to add customer orders with order ID,
# customer name, product name and price.
# ====================================================================

# ---- Write your answer below ----
def add_order(order_list, order_id, customer_name, product_name, price):
    customer_ids = {"Arun": 1, "Priya": 2, "Kumar": 3, "Meena": 4}
    order_list.append({
        "id": order_id,
        "customer_id": customer_ids.get(customer_name, order_id),
        "name": customer_name,
        "product": product_name,
        "price": price,
    })


add_order(orders, 105, "Meena", "Keyboard", 1800)
print(orders[-1])

# ---- Output ----
# {'id': 105, 'customer_id': 4, 'name': 'Meena',
#  'product': 'Keyboard', 'price': 1800}


# ====================================================================
# Q2. Find the second-highest order amount without using sort() or max().
# ====================================================================

# ---- Write your answer below ----
highest = 0
second_highest = 0
for order in orders:
    amount = order["price"]
    if amount > highest:
        second_highest = highest
        highest = amount
    elif amount > second_highest and amount != highest:
        second_highest = amount
print("Second Highest Order:", second_highest)

# ---- Output ----
# Second Highest Order: 3000


# ====================================================================
# Q3. Identify duplicate orders using a dictionary or set.
# ====================================================================

# ---- Write your answer below ----
order_counts = {}
for order in orders:
    order_id = order["id"]
    order_counts[order_id] = order_counts.get(order_id, 0) + 1

duplicates = [order_id for order_id, count in order_counts.items() if count > 1]
print("Duplicate Orders:", duplicates)

# ---- Output ----
# Duplicate Orders: []


# ====================================================================
# Q4. Group orders based on customer ID using a dictionary.
# ====================================================================

# ---- Write your answer below ----
grouped_orders = {}
for order in orders:
    customer_id = order["customer_id"]
    grouped_orders.setdefault(customer_id, []).append(order)

print(grouped_orders)

# ---- Output ----
# Customer IDs 1, 2, 3 and 4 are grouped with their orders.


# ====================================================================
# Q5. Find customers whose total purchase amount is greater than 5000.
# ====================================================================

# ---- Write your answer below ----
customer_totals = {}
for order in orders:
    name = order["name"]
    customer_totals[name] = customer_totals.get(name, 0) + order["price"]

customers_above_5000 = [
    name for name, total in customer_totals.items() if total > 5000
]
print("Total Purchase of Arun:", customer_totals["Arun"])
print("Customers Above 5000:", ", ".join(customers_above_5000))

# ---- Output ----
# Total Purchase of Arun: 5500
# Customers Above 5000: Arun


# ====================================================================
# Q6. Implement a search function to find an order using its order ID.
# ====================================================================

# ---- Write your answer below ----
def search_order(order_list, order_id):
    for order in order_list:
        if order["id"] == order_id:
            return order
    return None


print(search_order(orders, 104))

# ---- Output ----
# {'id': 104, 'customer_id': 1, 'name': 'Arun', 'price': 3000}


# ====================================================================
# Q7. Sort customer orders based on price without using sort().
# ====================================================================

# ---- Write your answer below ----
sorted_orders = orders.copy()
for i in range(len(sorted_orders)):
    for j in range(0, len(sorted_orders) - i - 1):
        if sorted_orders[j]["price"] > sorted_orders[j + 1]["price"]:
            sorted_orders[j], sorted_orders[j + 1] = (
                sorted_orders[j + 1],
                sorted_orders[j],
            )

print(sorted_orders)

# ---- Output ----
# Orders arranged from price 1500 to 4500.
