# ==============================================================================
# CLASS NOTES: SCOPE OF VARIABLES IN PYTHON (LEGB, NAMESPACES & GOTCHAS)
# Date: 02-12-2026
# ==============================================================================

# ------------------------------------------------------------------------------
# 🌟 THE BIG PICTURE: WHAT IS VARIABLE SCOPE?
# ------------------------------------------------------------------------------
# "Scope" defines WHERE in your code a variable can be accessed, modified, and
# how long it stays alive in memory (its lifetime).
#
# Behind the scenes, Python stores variable-to-object mappings in DICTIONARIES
# called NAMESPACES:
#   - Local Namespace      -> `locals()`
#   - Global Namespace     -> `globals()`
#   - Built-in Namespace   -> `builtins` module (`import builtins`)
#
# WHY UNDERSTANDING SCOPE MATTERS IN DATA ENGINEERING:
# 1. Bug Prevention: Eliminating `UnboundLocalError` and silent variable shadowing.
# 2. Thread / Pipeline Safety: Avoiding shared global state corruption in ETL tasks.
# 3. Closures & Decorators: Building stateful wrappers, metrics trackers, and UDFs.
# 4. Built-in Protection: Preventing accidental overrides like `list = [1, 2]` or `sum = 0`.


import builtins

# ==============================================================================
# 1. THE LEGB RULE (HOW PYTHON RESOLVES ANY VARIABLE NAME)
# ==============================================================================
# Whenever Python sees a variable name, it searches 4 scopes in STRICT ORDER:
#
#   ┌──────────────────────────────────────────────────────────────────────┐
#   │ 1. L — LOCAL      : Inside the current function or lambda            │
#   │ 2. E — ENCLOSING  : Inside any enclosing (outer) functions           │
#   │ 3. G — GLOBAL     : At the top-level of the current module/script    │
#   │ 4. B — BUILT-IN   : Pre-loaded Python names (len, sum, print, int)   │
#   └──────────────────────────────────────────────────────────────────────┘
#
# If the name is NOT found in any of L -> E -> G -> B, Python raises `NameError`.

print("=" * 70)
print("--- 1. THE LEGB RESOLUTION RULE ---")
print("=" * 70)

# G: Global Scope
pipeline_stage = "GLOBAL_BRONZE"

def outer_etl_job():
    # E: Enclosing Scope
    pipeline_stage = "ENCLOSING_SILVER"

    def inner_transform():
        # L: Local Scope
        pipeline_stage = "LOCAL_GOLD"
        # B: Built-in Scope -> `len` is resolved from Built-ins!
        print("  Inside inner_transform() [L]:", pipeline_stage, "| len:", len(pipeline_stage))

    inner_transform()
    print("  Inside outer_etl_job()   [E]:", pipeline_stage)

outer_etl_job()
print("At module top-level      [G]:", pipeline_stage)


# ==============================================================================
# 2. LOCAL SCOPE & LIFETIME
# ==============================================================================
# - Variables created INSIDE a function (including its parameters!) belong to Local scope.
# - They are created when the function starts executing and DESTROYED when it returns.
# - Two separate calls to the same function get completely fresh local namespaces.

print("\n" + "=" * 70)
print("--- 2. LOCAL SCOPE & NAMESPACE ISOLATION ---")
print("=" * 70)

def process_batch(batch_id):
    row_count = 500  # Local variable
    print(f"  Batch {batch_id} local namespace:", locals())
    return row_count

process_batch("B-101")

# Accessing `row_count` or `batch_id` outside raises NameError:
try:
    print(row_count)
except NameError as err:
    print("Outside function access blocked -> NameError:", err)


# ==============================================================================
# 3. ENCLOSING SCOPE & CLOSURES
# ==============================================================================
# - Applies ONLY to nested functions (a function defined inside another function).
# - An inner function can READ variables from its outer (enclosing) function,
#   even AFTER the outer function has already finished running! (Closure).

print("\n" + "=" * 70)
print("--- 3. ENCLOSING SCOPE & CLOSURES ---")
print("=" * 70)

def make_threshold_checker(min_threshold):
    # `min_threshold` lives in the ENCLOSING scope for `is_valid`
    def is_valid(value):
        return value >= min_threshold
    return is_valid

check_high_value = make_threshold_checker(1000)
print("Is 1500 valid (>= 1000)?:", check_high_value(1500)) # True
print("Is  450 valid (>= 1000)?:", check_high_value(450))  # False
print("Captured closure cell values:", [c.cell_contents for c in check_high_value.__closure__])


# ==============================================================================
# 4. GLOBAL SCOPE & SHADOWING
# ==============================================================================
# - Variables defined at the top level of a `.py` file are Global to that module.
# - Functions can READ global variables directly.
# - However, ASSIGNING to the same name inside a function creates a NEW LOCAL
#   variable that "shadows" (hides) the global one without changing it!

print("\n" + "=" * 70)
print("--- 4. GLOBAL SCOPE & SHADOWING ---")
print("=" * 70)

db_host = "prod-db.internal"  # Global variable

def read_global():
    # Only reading -> finds `db_host` in Global scope
    print("  read_global() sees  :", db_host)

def shadow_global():
    # Assigning -> creates a separate LOCAL `db_host`!
    db_host = "local-docker-db"
    print("  shadow_global() sees:", db_host)

read_global()
shadow_global()
print("Global db_host untouched:", db_host)  # Still 'prod-db.internal'!


# ==============================================================================
# 5. BUILT-IN SCOPE & THE SHADOWING TRAP
# ==============================================================================
# Built-in names (`len`, `max`, `min`, `sum`, `list`, `dict`, `str`, `id`)
# live in the Built-in scope (searched LAST in LEGB).
#
# ⚠️ CLASSIC BEGINNER BUG:
# Writing `list = [1, 2, 3]` or `sum = 100` in Global or Local scope shadows
# Python's built-in function, causing `TypeError: 'int' object is not callable`!

print("\n" + "=" * 70)
print("--- 5. BUILT-IN SCOPE & SHADOWING TRAP ---")
print("=" * 70)

print("Total built-in names available:", len(dir(builtins)))

def shadowing_demo():
    sum = 100  # Shadows built-in `sum()` locally!
    try:
        total = sum([1, 2, 3])  # Tries to call integer 100(...)
    except TypeError as err:
        print("  Shadowed built-in error:", err)
        # Safe workaround if needed: call via `builtins.sum(...)`
        print("  Recovered via builtins.sum:", builtins.sum([1, 2, 3]))

shadowing_demo()
print("Built-in sum() still intact outside:", sum([10, 20, 30]))


# ==============================================================================
# 6. MODIFYING OUTER VARIABLES: `global` AND `nonlocal` KEYWORDS
# ==============================================================================
# By default, any assignment (`x = ...` or `x += 1`) inside a function marks `x`
# as LOCAL to that function.
#
# To REBIND (reassign) a variable in an outer scope:
#   - `global var_name`   -> Binds to the module-level GLOBAL variable.
#   - `nonlocal var_name` -> Binds to the nearest ENCLOSING function variable.
#                            (Cannot skip all functions to bind to global!)

print("\n" + "=" * 70)
print("--- 6. `global` AND `nonlocal` KEYWORDS ---")
print("=" * 70)

# A. Using `global`:
total_errors = 0

def log_error():
    global total_errors
    total_errors += 1  # Modifies the module-level variable

log_error()
log_error()
print("Global total_errors after 2 calls:", total_errors)  # 2

# B. Using `nonlocal` for Stateful Closures:
def create_batch_counter(start=0):
    count = start  # Enclosing variable

    def increment(step=1):
        nonlocal count  # Tells Python NOT to create a local `count`
        count += step
        return count

    return increment

batch_counter = create_batch_counter(100)
print("nonlocal call 1:", batch_counter())    # 101
print("nonlocal call 2:", batch_counter(5))   # 106


# ==============================================================================
# 7. CRITICAL SCOPE TRAPS & PYTHON-SPECIFIC RULES
# ==============================================================================

print("\n" + "=" * 70)
print("--- 7. CRITICAL SCOPE TRAPS & GOTCHAS ---")
print("=" * 70)

# ------------------------------------------------------------------------------
# TRAP 1: `UnboundLocalError` (Compile-Time Scope Binding!)
# ------------------------------------------------------------------------------
# Python scans the ENTIRE function body at compile time. If a variable is
# assigned ANYWHERE in the function (even AFTER a `print`!), Python treats it
# as LOCAL for the entire function, causing `UnboundLocalError` before assignment!
print("\n--- Trap 1: UnboundLocalError ---")

rate = 0.10

def buggy_tax_calc():
    try:
        print(rate)       # Crashes! Python sees `rate = 0.20` below -> marks `rate` local
        rate = 0.20
    except UnboundLocalError as err:
        print("  Caught UnboundLocalError:", err)

buggy_tax_calc()


# ------------------------------------------------------------------------------
# TRAP 2: NO BLOCK SCOPE FOR `if`, `for`, `while`, `with`, `try`!
# ------------------------------------------------------------------------------
# Unlike C, Java, or JS (`let`/`const`), Python does NOT create a new scope for
# `if`, `for`, `while`, `with`, or `try` blocks!
# Loop variables and conditional variables LEAK into the enclosing function/module.
print("\n--- Trap 2: No Block Scope (Loop & If Leakage) ---")

if True:
    config_mode = "STRICT"

for idx in range(3):
    last_item = idx * 10

print("Leaked from `if` block  :", config_mode) # 'STRICT'
print("Leaked from `for` loop  :", idx, last_item) # 2, 20


# ------------------------------------------------------------------------------
# TRAP 3: LIST COMPREHENSIONS DO HAVE THEIR OWN SCOPE (Python 3+)
# ------------------------------------------------------------------------------
# Unlike standard `for` loops, comprehension loop variables stay ISOLATED and
# do NOT leak or overwrite outer variables with the same name!
print("\n--- Trap 3: Comprehension Scope Isolation ---")

x = "OUTER_VALUE"
squares = [x ** 2 for x in range(4)]
print("Comprehension result:", squares)
print("Outer `x` remained untouched:", x)  # Still 'OUTER_VALUE'!


# ------------------------------------------------------------------------------
# TRAP 4: MUTATING VS REASSIGNING OUTER MUTABLE OBJECTS
# ------------------------------------------------------------------------------
# You ONLY need `global` or `nonlocal` to REASSIGN (`=`) a variable name.
# You do NOT need `global`/`nonlocal` to MUTATE a mutable object (`list`, `dict`,
# `set`) in-place via `.append()`, `.update()`, or `dict[k] = v`!
print("\n--- Trap 4: Mutating Outer Mutable Objects ---")

pipeline_audit_log = []

def record_event(event):
    # No `global` keyword needed because we are NOT reassigning `pipeline_audit_log = ...`!
    pipeline_audit_log.append(event)

record_event("EXTRACT_OK")
record_event("LOAD_OK")
print("Mutated global list without `global`:", pipeline_audit_log)


# ------------------------------------------------------------------------------
# TRAP 5: CLASS BODY SCOPE IS SKIPPED BY METHODS (NOT PART OF `E` IN LEGB!)
# ------------------------------------------------------------------------------
# A class body has its own temporary namespace during class creation, NOT an
# enclosing function scope! Methods inside a class look up `L -> G -> B`,
# bypassing class-body names unless accessed via `self.attr` or `ClassName.attr`.
print("\n--- Trap 5: Class Scope vs Method LEGB ---")

region = "GLOBAL_US_EAST"

class WarehouseJob:
    region = "CLASS_AP_SOUTH"  # Class attribute, NOT enclosing scope!

    def show_scope(self):
        # Unqualified `region` skips the class body and finds GLOBAL!
        print("  Unqualified `region` inside method:", region)
        print("  Qualified `self.region` inside method:", self.region)

WarehouseJob().show_scope()


# ==============================================================================
# 8. PRODUCTION DATA ENGINEERING BEST PRACTICES
# ==============================================================================
# 1. Prefer Pure Functions over `global`:
#    In multi-threaded/distributed pipelines (PySpark, Airflow), global mutable
#    variables cause race conditions. Pass parameters in and `return` results out!
# 2. Use `UPPER_SNAKE_CASE` for Read-Only Module Constants:
#    e.g., `MAX_RETRIES = 3`, `DEFAULT_SCHEMA = "analytics"`.
# 3. Use `nonlocal` or Classes for Encapsulated State:
#    Keep state scoped inside a class instance (`self.count`) or a closure instead
#    of polluting the global module namespace.
# 4. Inspect Namespaces When Debugging:
#    Use `globals().keys()` and `locals()` to trace unexpected variable overrides.


# ==============================================================================
# 💡 SUMMARY & INTERVIEW CHEAT SHEET
# ==============================================================================
# 1. LEGB Order: Local -> Enclosing -> Global -> Built-in.
# 2. `global` vs `nonlocal`: `global` rebinds module-level names; `nonlocal` rebinds
#    the nearest enclosing function's variable (raises SyntaxError if none exists).
# 3. `UnboundLocalError`: Triggered when a variable is read before local assignment
#    anywhere inside the same function body.
# 4. Block Scope: `if`, `for`, `while`, `try` do NOT create scopes; functions,
#    classes, modules, and comprehensions DO.
# 5. Mutable Objects: In-place mutation (`.append()`) works without `global`/`nonlocal`;
#    rebinding (`=`) requires them.
# 6. Class Scope Quirk: Methods do NOT include the class namespace in LEGB lookup;
#    always access class attributes with `self.attr` or `cls.attr`.

