# ==============================================================================
# ROUGH WORK: SCOPE OF VARIABLES (LEGB, GLOBAL, NONLOCAL & GOTCHAS)
# ==============================================================================

# 1. LEGB LOOKUP DRILL
print("--- 1. LEGB LOOKUP DRILL ---")
env = "GLOBAL_DEV"

def pipeline():
    env = "ENCLOSING_STAGING"

    def task():
        env = "LOCAL_TASK"
        print("Task sees (Local)    :", env)

    task()
    print("Pipeline sees (Encl.):", env)

pipeline()
print("Module sees (Global) :", env)


# 2. GLOBAL VS LOCAL SHADOWING
print("\n--- 2. GLOBAL VS LOCAL SHADOWING ---")
tax_rate = 0.18

def override_locally():
    tax_rate = 0.05  # Local shadow only
    print("Inside override_locally():", tax_rate)

def update_globally():
    global tax_rate
    tax_rate = 0.12  # Mutates module-level global

override_locally()
print("After local shadow :", tax_rate)  # Still 0.18
update_globally()
print("After global update:", tax_rate)  # Changed to 0.12


# 3. NONLOCAL STATEFUL CLOSURE (BATCH TRACKER)
print("\n--- 3. NONLOCAL STATEFUL TRACKER ---")
def make_row_tracker():
    processed = 0

    def add_batch(rows):
        nonlocal processed
        processed += rows
        return processed

    return add_batch

tracker = make_row_tracker()
print("After batch 1 (+250):", tracker(250))
print("After batch 2 (+400):", tracker(400))


# 4. BLOCK SCOPE LEAKAGE VS COMPREHENSION ISOLATION
print("\n--- 4. BLOCK SCOPE VS COMPREHENSION ---")
item = "INITIAL"
for i in range(3):
    last_seen = f"row_{i}"

print("Loop leaked `i` and `last_seen`:", i, last_seen)

doubled = [item * 2 for item in range(1, 4)]
print("Comprehension list:", doubled)
print("Outer `item` preserved:", item)


# 5. MUTABLE GLOBAL COLLECTION WITHOUT `global` KEYWORD
print("\n--- 5. MUTATING GLOBAL LIST IN-PLACE ---")
audit_trail = []

def log_step(step_name):
    audit_trail.append(step_name)

log_step("READ_CSV")
log_step("CLEAN_NULLS")
log_step("WRITE_PARQUET")
print("Audit Trail:", audit_trail)


# 6. UNBOUND LOCAL ERROR TRAP DEMO
print("\n--- 6. UNBOUND LOCAL ERROR DEMO ---")
counter = 10

def broken_increment():
    try:
        counter = counter + 1
    except UnboundLocalError as e:
        print("Caught expected error:", e)

broken_increment()


salary = 20000
def salary_inc():
    salary = 25000
    print("Salary:",salary)
    def hike():
        hike_salary = salary * 0.05
        print("Hike: ", hike_salary)
    hike()
salary_inc()