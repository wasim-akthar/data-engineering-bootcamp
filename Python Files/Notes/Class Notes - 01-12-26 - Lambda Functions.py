# ==============================================================================
# CLASS NOTES: PYTHON LAMBDA FUNCTIONS (ANONYMOUS & INLINE FUNCTIONS)
# Date: 01-12-2026
# ==============================================================================

# ------------------------------------------------------------------------------
# 🌟 THE BIG PICTURE: WHAT IS A LAMBDA FUNCTION?
# ------------------------------------------------------------------------------
# A Lambda function is a small, single-expression ANONYMOUS function (a function
# without a name) created using the `lambda` keyword instead of `def`.
#
# WHY DO DATA ENGINEERS & PYTHON DEVELOPERS USE LAMBDAS?
# 1. Inline Callbacks: Passing quick sorting/ranking keys to `sorted()`, `min()`, `max()`.
# 2. Functional Transformations: Streaming transformations with `map()`, `filter()`, `reduce()`.
# 3. DataFrames & Big Data: Pandas `.apply(lambda row: ...)`, `.assign()`, and PySpark UDFs.
# 4. Dispatch Tables & Factories: Mapping string commands/events to lightweight actions.


# ==============================================================================
# 1. SYNTAX & ANATOMY: `def` VS `lambda`
# ==============================================================================
# Syntax:
#   lambda parameter(s): single_expression
#
# Key Rules:
# 1. Keyword `lambda` replaces `def function_name`.
# 2. Can accept ANY number of parameters (0, 1, or many), separated by commas.
# 3. Can contain ONLY ONE expression (no statements like `return`, `pass`, `if` blocks,
#    `for`/`while` loops, or `try/except`).
# 4. The expression's value is IMPLICITLY returned (never write the `return` keyword!).
# 5. Its internal function name (`__name__`) is always `'<lambda>'`.

print("=" * 70)
print("--- 1. SYNTAX & ANATOMY (def vs lambda) ---")
print("=" * 70)

# Traditional `def` function:
def add_def(a, b):
    return a + b

# Equivalent `lambda` function:
add_lambda = lambda a, b: a + b

print("def result   :", add_def(10, 20))
print("lambda result:", add_lambda(10, 20))
print("def __name__   :", add_def.__name__)    # 'add_def'
print("lambda __name__:", add_lambda.__name__) # '<lambda>'

# ⚠️ PEP 8 STYLE RULE (E731):
# Assigning a lambda to a variable (`square = lambda x: x**2`) is shown above for
# learning, but in production code PEP 8 recommends using `def square(x):` if you
# need to name a function, and keeping `lambda` strictly INLINE as an argument!


# ==============================================================================
# 2. ALL ARGUMENT SIGNATURES SUPPORTED BY LAMBDAS
# ==============================================================================
# Just like `def`, lambdas support almost every Python parameter pattern:
# - Zero arguments
# - Single & multiple positional arguments
# - Default parameter values
# - Arbitrary positional (`*args`) & keyword (`**kwargs`) arguments
# - Positional-only (`/`) and keyword-only (`*`) markers

print("\n" + "=" * 70)
print("--- 2. LAMBDA ARGUMENT SIGNATURES ---")
print("=" * 70)

# A. Zero arguments:
get_pipeline_env = lambda: "PRODUCTION_WAREHOUSE"
print("Zero args   :", get_pipeline_env())

# B. Single argument:
square = lambda x: x ** 2
print("Single arg  :", square(6))

# C. Multiple arguments with defaults:
calc_tax = lambda amount, rate=0.18: round(amount * rate, 2)
print("Default arg :", calc_tax(1000))        # 180.0
print("Custom rate :", calc_tax(1000, 0.05))  # 50.0

# D. Variable-length *args and **kwargs:
sum_all = lambda *nums: sum(nums)
print("*args sum   :", sum_all(10, 20, 30, 40))

format_tag = lambda **meta: " | ".join(f"{k}={v}" for k, v in meta.items())
print("**kwargs tag:", format_tag(env="prod", layer="silver", owner="Wasim"))

# E. Keyword-only argument using `*`:
scale_value = lambda val, *, factor=10: val * factor
print("Keyword-only:", scale_value(5, factor=3))


# ==============================================================================
# 3. CONDITIONAL LOGIC INSIDE LAMBDAS (TERNARY EXPRESSIONS)
# ==============================================================================
# You CANNOT use standard `if / elif / else:` blocks inside a lambda.
# Instead, use Python's inline TERNARY EXPRESSION:
#   value_if_true if condition else value_if_false

print("\n" + "=" * 70)
print("--- 3. CONDITIONAL LOGIC (TERNARY EXPRESSIONS) ---")
print("=" * 70)

# A. Simple binary classification:
check_status = lambda score: "PASS" if score >= 50 else "FAIL"
print("Score 78:", check_status(78))
print("Score 42:", check_status(42))

# B. Chained ternary (simulating if / elif / else) for salary tiering:
classify_tier = lambda sal: (
    "Executive" if sal >= 150000
    else "Senior" if sal >= 90000
    else "Mid-Level" if sal >= 50000
    else "Junior"
)

for salary in [40000, 75000, 115000, 200000]:
    print(f"  Salary ${salary:>7,} -> Tier: {classify_tier(salary)}")


# ==============================================================================
# 4. IMMEDIATELY INVOKED FUNCTION EXPRESSION (IIFE)
# ==============================================================================
# You can define and immediately execute a lambda in a single expression
# by wrapping it in parentheses and passing arguments right away:
#   (lambda x: x + 1)(5)

print("\n" + "=" * 70)
print("--- 4. IMMEDIATELY INVOKED LAMBDA (IIFE) ---")
print("=" * 70)

quick_calc = (lambda price, discount: price - (price * discount))(2500, 0.20)
print("IIFE discounted price:", quick_calc)


# ==============================================================================
# 5. SORTING & RANKING COMPLEX STRUCTURES (`sorted`, `min`, `max`)
# ==============================================================================
# The #1 real-world use case for lambdas in Python is the `key=` parameter!
# `key=` tells Python WHAT value to extract from each item before comparing.

print("\n" + "=" * 70)
print("--- 5. SORTING & RANKING WITH key=lambda ---")
print("=" * 70)

employees = [
    {"name": "Wasim", "dept": "Data Eng", "salary": 125000, "exp": 4},
    {"name": "Arun",  "dept": "Analytics", "salary": 95000,  "exp": 3},
    {"name": "Priya", "dept": "Data Eng", "salary": 140000, "exp": 6},
    {"name": "Kiran", "dept": "Analytics", "salary": 110000, "exp": 5},
]

# A. Sort by single field (salary descending):
by_salary_desc = sorted(employees, key=lambda emp: emp["salary"], reverse=True)
print("Sorted by Salary (High -> Low):")
for e in by_salary_desc:
    print(f"  {e['name']:<6} | {e['dept']:<10} | ${e['salary']:,}")

# B. Multi-level sort (Tuple Key): Department (A-Z), then Salary (High -> Low):
# Trick: Negate numeric fields (`-emp['salary']`) to sort descending on one field
# while keeping string fields ascending!
multi_sorted = sorted(employees, key=lambda emp: (emp["dept"], -emp["salary"]))
print("\nMulti-key Sort (Dept ASC, Salary DESC):")
for e in multi_sorted:
    print(f"  {e['dept']:<10} | {e['name']:<6} | ${e['salary']:,}")

# C. Finding min / max records using lambda:
highest_paid = max(employees, key=lambda emp: emp["salary"])
least_exp = min(employees, key=lambda emp: emp["exp"])
print(f"\nHighest Paid    : {highest_paid['name']} (${highest_paid['salary']:,})")
print(f"Least Experience: {least_exp['name']} ({least_exp['exp']} yrs)")

# D. Sorting a dictionary by its values:
word_counts = {"spark": 42, "python": 95, "sql": 88, "airflow": 31}
sorted_freq = sorted(word_counts.items(), key=lambda kv: kv[1], reverse=True)
print("Dictionary sorted by frequency:", sorted_freq)


# ==============================================================================
# 6. FUNCTIONAL PIPELINE TOOLS: `map()`, `filter()`, `reduce()`
# ==============================================================================
# `map` and `filter` return LAZY ITERATORS (O(1) memory until materialized).
# `reduce` aggregates a sequence down to a single cumulative result.

print("\n" + "=" * 70)
print("--- 6. FUNCTIONAL TOOLS (map, filter, reduce) ---")
print("=" * 70)

from functools import reduce

raw_names = ["  wasim akthar ", " arun kumar", "PRIYA SHARMA  "]

# A. map(func, iterable) -> Clean & standardize every record:
cleaned_names = list(map(lambda s: s.strip().title(), raw_names))
print("map() cleaned names :", cleaned_names)

# Passing multiple iterables to map():
prices = [100, 250, 400]
quantities = [2, 3, 1]
line_totals = list(map(lambda p, q: p * q, prices, quantities))
print("map() multi-iterable:", line_totals) # [200, 750, 400]

# B. filter(predicate, iterable) -> Keep only valid/matching items:
api_statuses = [200, 404, 201, 500, 200, 503, 204]
failed_calls = list(filter(lambda code: code >= 400, api_statuses))
print("filter() error codes:", failed_calls) # [404, 500, 503]

# Note: `filter(None, iterable)` strips all falsy values automatically!
dirty_list = ["order_1", "", None, "order_2", 0, "order_3"]
print("filter(None, ...)   :", list(filter(None, dirty_list)))

# C. reduce(func, iterable[, initial]) -> Cumulative aggregation:
orders = [{"id": 1, "amt": 250}, {"id": 2, "amt": 450}, {"id": 3, "amt": 300}]
total_revenue = reduce(lambda acc, order: acc + order["amt"], orders, 0)
print("reduce() total rev  :", total_revenue) # 1000

# 💡 PYTHONIC COMPARISON: LAMBDA + map/filter VS LIST COMPREHENSIONS
# List comprehensions are often faster and more readable than map/filter with lambda:
#   map/filter : list(map(lambda x: x * 2, filter(lambda x: x > 0, nums)))
#   comprehension: [x * 2 for x in nums if x > 0]  <-- Preferred in Python!
# Use `map()` when passing an existing built-in/named function (e.g., `map(str.strip, data)`).


# ==============================================================================
# 7. CLOSURES & THE LATE-BINDING INTERVIEW TRAP
# ==============================================================================
# Lambdas can capture variables from enclosing scopes (Closures).
# ⚠️ CLASSIC INTERVIEW GOTCHA: Late Binding in Loops!

print("\n" + "=" * 70)
print("--- 7. CLOSURES & LATE-BINDING TRAP ---")
print("=" * 70)

# A. Lambda Factory (Closure):
def make_multiplier(factor):
    """Returns a custom lambda that remembers `factor`."""
    return lambda n: n * factor

double = make_multiplier(2)
triple = make_multiplier(3)
print("Closure double(15):", double(15)) # 30
print("Closure triple(15):", triple(15)) # 45

# B. THE LATE-BINDING BUG:
# In a loop, lambdas look up loop variable `i` WHEN CALLED, not when created!
buggy_funcs = [lambda x: x + i for i in range(3)]
print("Buggy late-binding outputs :", [fn(10) for fn in buggy_funcs]) # [12, 12, 12] (ALL use i=2!)

# C. THE FIX (Default Argument Early Binding):
# Default arguments are evaluated ONCE at function definition time!
fixed_funcs = [lambda x, i=i: x + i for i in range(3)]
print("Fixed early-binding outputs:", [fn(10) for fn in fixed_funcs]) # [10, 11, 12]


# ==============================================================================
# 8. PRODUCTION DATA ENGINEERING SCENARIOS
# ==============================================================================

print("\n" + "=" * 70)
print("--- 8. PRODUCTION DATA ENGINEERING SCENARIOS ---")
print("=" * 70)

# ------------------------------------------------------------------------------
# SCENARIO A: STREAMING ETL RECORD TRANSFORMATION & VALIDATION
# ------------------------------------------------------------------------------
print("\n--- SCENARIO A: ETL CLEANING & RANKING PIPELINE ---")

raw_txns = [
    {"txn_id": "TXN-01", "user": " wasim ", "amount": "1200.50", "status": "SUCCESS"},
    {"txn_id": "TXN-02", "user": " arun  ", "amount": "-50.00",  "status": "FAILED"},
    {"txn_id": "TXN-03", "user": " priya ", "amount": "3400.00", "status": "SUCCESS"},
    {"txn_id": "TXN-04", "user": " kiran ", "amount": "850.25",  "status": "SUCCESS"},
]

# 1. Filter valid positive successful transactions:
valid_txns = filter(
    lambda r: r["status"] == "SUCCESS" and float(r["amount"]) > 0,
    raw_txns,
)

# 2. Clean user strings, parse floats, and tag priority:
normalized_txns = map(
    lambda r: {
        "txn_id": r["txn_id"],
        "user": r["user"].strip().title(),
        "amount": float(r["amount"]),
        "tier": "HIGH_VALUE" if float(r["amount"]) >= 1000 else "STANDARD",
    },
    valid_txns,
)

# 3. Sort final clean dataset by amount descending:
final_report = sorted(normalized_txns, key=lambda r: r["amount"], reverse=True)
for row in final_report:
    print(" ", row)


# ------------------------------------------------------------------------------
# SCENARIO B: DISPATCH TABLE (REPLACING LONG IF-ELIF CHAINS)
# ------------------------------------------------------------------------------
print("\n--- SCENARIO B: AGGREGATION DISPATCH TABLE ---")

metric_data = [120, 450, 230, 890, 310]

aggregators = {
    "sum":   lambda vals: sum(vals),
    "avg":   lambda vals: round(sum(vals) / len(vals), 2) if vals else 0,
    "min":   lambda vals: min(vals),
    "max":   lambda vals: max(vals),
    "range": lambda vals: max(vals) - min(vals),
}

for op_name, op_func in aggregators.items():
    print(f"  Metric [{op_name:<5}] -> {op_func(metric_data)}")


# ==============================================================================
# 💡 SUMMARY & INTERVIEW CHEAT SHEET
# ==============================================================================
# 1. Definition: `lambda args: expr` creates a single-expression anonymous function.
# 2. Implicit Return: Never write `return` inside a lambda; it causes a SyntaxError.
# 3. Statements Prohibited: No assignments (`x = 1`), loops (`for`), or `try/except` inside lambdas.
# 4. Top Use Cases: `sorted(..., key=lambda ...)`, `min/max`, `map`, `filter`, `reduce`,
#    Pandas `.apply()`, and lightweight dispatch tables.
# 5. Late Binding Gotcha: Loop variables inside lambdas capture by reference; bind them
#    at creation time using a default argument (`lambda x, i=i: ...`).
# 6. Readability Rule: If a lambda requires complex logic or spans multiple lines, convert
#    it into a clean `def` function!
