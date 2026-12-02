# ==============================================================================
# CLASS NOTES: FILE HANDLING IN PYTHON
# Date: 02-12-2026
# ==============================================================================

# ------------------------------------------------------------------------------
# THE BIG PICTURE: WHY FILE HANDLING MATTERS IN DATA ENGINEERING
# ------------------------------------------------------------------------------
# Python file handling is the foundation for reading source files and writing
# pipeline outputs. Common file formats include plain text, CSV, JSON, Parquet,
# logs, configuration files, and data exports.
#
# Typical ETL flow:
#   1. Extract: read source files.
#   2. Transform: clean, validate, normalize, and aggregate records.
#   3. Load: write processed records to a destination file or database.
#
# Core concepts:
# - open(path, mode, encoding): creates a file object.
# - Context manager (`with`): closes files automatically and releases resources.
# - Text vs binary: text files use str; binary files use bytes.
# - Absolute vs relative paths: relative paths depend on the process working directory.

from pathlib import Path
import csv
import json

print("=" * 70)
print("--- 1. OPENING, READING, WRITING & CLOSING FILES ---")
print("=" * 70)

data_folder = Path("Python Files") / "Notes" / "_file_handling_examples"
data_folder.mkdir(parents=True, exist_ok=True)

text_path = data_folder / "pipeline_log.txt"

# Write text and replace the file if it already exists.
with text_path.open("w", encoding="utf-8") as file:
    file.write("Batch-101|SUCCESS|1250\n")
    file.write("Batch-102|FAILED|0\n")

# Read the complete file as one string.
with text_path.open("r", encoding="utf-8") as file:
    complete_text = file.read()
print("read() output:")
print(complete_text)

# Read one line at a time. This is memory-efficient for large files.
with text_path.open("r", encoding="utf-8") as file:
    print("readline() output:", repr(file.readline()))

# Iterating over the file is the best pattern for large streaming workloads.
print("Line iteration:")
with text_path.open("r", encoding="utf-8") as file:
    for line_number, line in enumerate(file, start=1):
        print(f"  Line {line_number}: {line.strip()}")

# readlines() returns every line as a list. It can consume significant memory.
with text_path.open("r", encoding="utf-8") as file:
    print("readlines() count:", len(file.readlines()))


# ==============================================================================
# 2. FILE MODES
# ==============================================================================
#
# Mode | Meaning
# ---- | -------
# r    | Read only. File must already exist.
# w    | Write only. Creates a file or truncates an existing file.
# x    | Exclusive creation. Raises FileExistsError if the file exists.
# a    | Append. Creates the file if missing and adds data at the end.
# r+   | Read and write without truncation.
# b    | Binary mode: rb, wb, ab.
# t    | Text mode: rt, wt, at (default).

print("\n" + "=" * 70)
print("--- 2. FILE MODES ---")
print("=" * 70)

append_path = data_folder / "append_log.txt"

with append_path.open("a", encoding="utf-8") as file:
    file.write("New event: pipeline started\n")

with append_path.open("a", encoding="utf-8") as file:
    file.write("New event: pipeline completed\n")

with append_path.open("r", encoding="utf-8") as file:
    print(file.read())

exclusive_path = data_folder / "exclusive.txt"
try:
    with exclusive_path.open("x", encoding="utf-8") as file:
        file.write("Created only once.\n")
except FileExistsError:
    print("Exclusive file already exists.")


# ==============================================================================
# 3. WRITING SINGLE LINES VS MULTIPLE LINES
# ==============================================================================
print("\n" + "=" * 70)
print("--- 3. WRITE AND WRITELINES ---")
print("=" * 70)

orders_path = data_folder / "orders.txt"
orders = ["TXN-1001|250.50\n", "TXN-1002|980.00\n", "TXN-1003|75.25\n"]

with orders_path.open("w", encoding="utf-8") as file:
    file.writelines(orders)

with orders_path.open("r", encoding="utf-8") as file:
    print("Written order lines:", file.readlines())


# ==============================================================================
# 4. pathlib: MODERN, PLATFORM-INDEPENDENT PATH HANDLING
# ==============================================================================
print("\n" + "=" * 70)
print("--- 4. PATHLIB ---")
print("=" * 70)

print("File name :", text_path.name)
print("Suffix    :", text_path.suffix)
print("Stem      :", text_path.stem)
print("Parent    :", text_path.parent)
print("Exists    :", text_path.exists())
print("Is file   :", text_path.is_file())

print("All example files:")
for path in sorted(data_folder.iterdir()):
    print(" ", path.name)


# ==============================================================================
# 5. FILE POINTER: tell(), seek(), and BINARY DATA
# ==============================================================================
print("\n" + "=" * 70)
print("--- 5. FILE POINTERS AND BINARY FILES ---")
print("=" * 70)

pointer_path = data_folder / "pointer_demo.txt"
with pointer_path.open("w+", encoding="utf-8") as file:
    file.write("DATA-ENGINEERING")
    print("Pointer after write:", file.tell())
    file.seek(5)
    print("Characters from index 5:", file.read())
    file.seek(0)
    print("Characters from beginning:", file.read(4))

binary_path = data_folder / "binary_demo.bin"
payload = b"\x00\x01\x02\xFF"
with binary_path.open("wb") as file:
    file.write(payload)

with binary_path.open("rb") as file:
    print("Binary bytes:", file.read())


# ==============================================================================
# 6. CSV FILES
# ==============================================================================
print("\n" + "=" * 70)
print("--- 6. CSV FILES ---")
print("=" * 70)

csv_path = data_folder / "customers.csv"
customers = [
    {"customer_id": "C001", "name": "Wasim Akthar", "city": "Chennai"},
    {"customer_id": "C002", "name": "Priya Sharma", "city": "Mumbai"},
]

with csv_path.open("w", newline="", encoding="utf-8") as file:
    writer = csv.DictWriter(file, fieldnames=["customer_id", "name", "city"])
    writer.writeheader()
    writer.writerows(customers)

print("CSV records:")
with csv_path.open("r", newline="", encoding="utf-8") as file:
    for row in csv.DictReader(file):
        print(" ", row)


# ==============================================================================
# 7. JSON FILES
# ==============================================================================
print("\n" + "=" * 70)
print("--- 7. JSON FILES ---")
print("=" * 70)

json_path = data_folder / "pipeline_config.json"
config = {
    "pipeline": "customer_cleaning",
    "batch_size": 500,
    "source_format": "csv",
    "enable_validation": True,
}

with json_path.open("w", encoding="utf-8") as file:
    json.dump(config, file, indent=4)

with json_path.open("r", encoding="utf-8") as file:
    loaded_config = json.load(file)

print("Loaded JSON config:", loaded_config)


# ==============================================================================
# 8. ERROR HANDLING: EXCEPTIONS AND SAFE FILE OPERATIONS
# ==============================================================================
print("\n" + "=" * 70)
print("--- 8. FILE EXCEPTION HANDLING ---")
print("=" * 70)

missing_path = data_folder / "missing.txt"
try:
    with missing_path.open("r", encoding="utf-8") as file:
        print(file.read())
except FileNotFoundError as error:
    print("Missing file caught:", error.filename)
except PermissionError:
    print("The process cannot access this file.")
except OSError as error:
    print("General operating-system file error:", error)

try:
    with (data_folder / "read_only.txt").open("x", encoding="utf-8") as file:
        file.write("safe write\n")
except FileExistsError:
    pass


# ==============================================================================
# 9. STREAMING AN ETL LOG FILE
# ==============================================================================
print("\n" + "=" * 70)
print("--- 9. PRODUCTION-LIKE ETL LOG PROCESSING ---")
print("=" * 70)

transaction_path = data_folder / "transactions.csv"
transaction_rows = [
    {"transaction_id": "TXN-01", "customer": " Wasim ", "amount": "1250.50", "status": "SUCCESS"},
    {"transaction_id": "TXN-02", "customer": " Arun ", "amount": "-20.00", "status": "FAILED"},
    {"transaction_id": "TXN-03", "customer": " Priya ", "amount": "3400.00", "status": "SUCCESS"},
]

with transaction_path.open("w", newline="", encoding="utf-8") as file:
    writer = csv.DictWriter(
        file,
        fieldnames=["transaction_id", "customer", "amount", "status"],
    )
    writer.writeheader()
    writer.writerows(transaction_rows)

valid_transactions = []
with transaction_path.open("r", newline="", encoding="utf-8") as file:
    for row in csv.DictReader(file):
        amount = float(row["amount"])
        if row["status"] == "SUCCESS" and amount > 0:
            valid_transactions.append({
                "transaction_id": row["transaction_id"],
                "customer": row["customer"].strip().title(),
                "amount": amount,
            })

print("Validated streaming records:")
for transaction in valid_transactions:
    print(" ", transaction)


# ==============================================================================
# 10. BEST PRACTICES & INTERVIEW CHEAT SHEET
# ==============================================================================
# 1. Always use a context manager (`with`) for deterministic resource cleanup.
# 2. Always specify `encoding="utf-8"` for text files.
# 3. Use streaming iteration for large files instead of read() or readlines().
# 4. Use newline="" when reading or writing CSV files.
# 5. Use csv.DictReader / csv.DictWriter for named column handling.
# 6. Use json.dump() / json.load() for JSON serialization and deserialization.
# 7. Use pathlib.Path for readable, cross-platform path operations.
# 8. Never use w or wb if overwriting data is accidental: verify the destination first.
# 9. Handle FileNotFoundError, PermissionError, and OSError for robust pipelines.
# 10. For critical outputs, write to a temporary file and atomically replace the
#     destination only after the write and validation succeed.
