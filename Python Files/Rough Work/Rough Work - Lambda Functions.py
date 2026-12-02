# ==============================================================================
# ROUGH WORK: PYTHON LAMBDA FUNCTIONS PRACTICE DRILLS
# ==============================================================================

from functools import reduce

# 1. BASIC ARITHMETIC & STRING LAMBDAS
print("--- 1. BASIC LAMBDAS ---")
cube = lambda x: x ** 3
full_name = lambda first, last: f"{first.strip().title()} {last.strip().title()}"
is_even = lambda n: n % 2 == 0

print("Cube of 4:", cube(4))
print("Full Name:", full_name("  wasim ", " akthar "))
print("Is 14 even?:", is_even(14))


# 2. CONDITIONAL TERNARY LAMBDAS
print("\n--- 2. TERNARY CONDITIONS ---")
grade_student = lambda marks: (
    "A+" if marks >= 90
    else "A" if marks >= 80
    else "B" if marks >= 70
    else "C" if marks >= 50
    else "F"
)

for score in [95, 82, 74, 55, 38]:
    print(f"  Score {score} -> Grade {grade_student(score)}")


# 3. SORTING TUPLES & DICTIONARIES
print("\n--- 3. SORTING DRILLS ---")
products = [
    ("Laptop", 75000, 4.7),
    ("Mouse", 1200, 4.5),
    ("Monitor", 22000, 4.8),
    ("Keyboard", 3500, 4.5),
]

# Sort by rating descending, then price ascending:
sorted_products = sorted(products, key=lambda p: (-p[2], p[1]))
print("Products (Rating DESC, Price ASC):")
for item in sorted_products:
    print(" ", item)


# 4. MAP, FILTER & REDUCE PRACTICE
print("\n--- 4. MAP, FILTER & REDUCE ---")
raw_prices = ["$120.50", "$45.00", "$999.99", "$15.25"]

# Strip '$' and convert to float using map:
float_prices = list(map(lambda p: float(p.lstrip("$")), raw_prices))
print("Parsed floats:", float_prices)

# Filter prices >= 100:
premium_prices = list(filter(lambda p: p >= 100.0, float_prices))
print("Premium (>= $100):", premium_prices)

# Sum all premium prices with reduce:
premium_total = reduce(lambda acc, p: acc + p, premium_prices, 0.0)
print(f"Premium Total: ${premium_total:,.2f}")


# 5. DATA CLEANING PIPELINE WITH LAMBDA
print("\n--- 5. LOG SEVERITY FILTER & TRANSFORM ---")
logs = [
    "INFO: Service started",
    "ERROR: Timeout connecting to DB",
    "WARN: High memory usage (82%)",
    "ERROR: Null pointer in ETL batch #42",
]

# Extract only ERROR messages and strip the 'ERROR: ' prefix:
error_details = list(
    map(
        lambda msg: msg.split(": ", 1)[1],
        filter(lambda line: line.startswith("ERROR:"), logs),
    )
)
print("Extracted Error Messages:", error_details)


# 6. LATE BINDING FIX DRILL
print("\n--- 6. LATE BINDING DRILL ---")
powers = [lambda base, exp=e: base ** exp for e in range(1, 5)]
print("2^1 to 2^4:", [fn(2) for fn in powers]) # [2, 4, 8, 16]


is_odd_even = lambda num: "Odd" if num % 2 != 0 else "Even"
print("Is 15 odd or even?", is_odd_even(15))



# Lambda Mapping

marks = [188.2, 192.3, 179.7, 165.3, 154.8, 199.5]
percentages = list(map(lambda x: round((x/200) * 100, 2), marks))
print("Percentages:", percentages)

# Lambda Filtering

amount = [1000, 2000, 2100, 4300, 3900, 2750, 5000, 6789, 4565, 3456]
filtered_amount = list(filter(lambda x: x > 3000, amount))
print("Filtered Amounts (greater than 3000):", filtered_amount)

# Lambda Sorting

employees = [
    ("Wasim", 20000),
    ("Akthar", 37000),
    ("Lochaa", 43000)
]

result = sorted(employees, key=lambda salary: salary[1])
print("Sorted employees based on salary: ", result)
