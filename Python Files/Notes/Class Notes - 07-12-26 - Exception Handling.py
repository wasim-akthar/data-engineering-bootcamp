# ==============================================================================
# CLASS NOTES: EXCEPTION HANDLING IN PYTHON
# Date: 07-12-2026
# ==============================================================================

# ------------------------------------------------------------------------------
# THE BIG PICTURE: WHY EXCEPTION HANDLING MATTERS
# ------------------------------------------------------------------------------
# An exception is a runtime event that interrupts normal program execution.
# Python represents exceptions as objects derived from BaseException.
# Application code usually handles exceptions derived from Exception.
#
# Common exception sources in data engineering:
# - Missing files or invalid file permissions
# - Malformed CSV, JSON, API, or database values
# - Type conversion and arithmetic errors
# - Network, database, timeout, and authentication failures
# - Invalid pipeline configuration or incomplete source records

print("=" * 70)
print("--- 1. EXCEPTION HIERARCHY AND DEFAULT BEHAVIOR ---")
print("=" * 70)

# BaseException
# |-- SystemExit
# |-- KeyboardInterrupt
# |-- GeneratorExit
# `-- Exception
#     |-- ArithmeticError
#     |   |-- ZeroDivisionError
#     |   `-- OverflowError
#     |-- LookupError
#     |   |-- IndexError
#     |   `-- KeyError
#     |-- OSError
#     |   |-- FileNotFoundError
#     |   `-- PermissionError
#     |-- TypeError
#     |-- ValueError
#     `-- RuntimeError

# Catch Exception for normal application errors, not BaseException.
# This allows critical process-control exceptions such as KeyboardInterrupt
# and SystemExit to continue to the interpreter.

try:
    value = 10 / 0
except ZeroDivisionError as error:
    print("ZeroDivisionError caught:", error)


# ==============================================================================
# 2. try, except, else, AND finally
# ==============================================================================
print("\n" + "=" * 70)
print("--- 2. COMPLETE try BLOCK STRUCTURE ---")
print("=" * 70)

# Execution flow:
# try     -> execute code that might raise
# except  -> run only when a matching exception occurs
# else    -> run only when try completes without an exception
# finally -> always run for cleanup, even if an exception propagates

def parse_positive_integer(raw_value):
    try:
        number = int(raw_value)
    except (TypeError, ValueError) as error:
        print("Conversion failed:", error)
    else:
        print("Conversion succeeded:", number)
        return number
    finally:
        print("Validation attempt completed.")


parse_positive_integer("25")
parse_positive_integer("not-a-number")


# ==============================================================================
# 3. CATCHING SPECIFIC EXCEPTIONS
# ==============================================================================
print("\n" + "=" * 70)
print("--- 3. SPECIFIC FIRST, GENERAL LAST ---")
print("=" * 70)

def read_record(record):
    try:
        print("Customer:", record["customer"])
        print("Quantity:", record["quantity"])
        print("Unit price:", record["unit_price"])
    except KeyError as error:
        print("Missing required field:", error)
    except TypeError as error:
        print("Record must be a mapping:", error)
    except Exception as error:
        print("Unexpected application error:", type(error).__name__, error)


read_record({"customer": "Wasim", "quantity": 2, "unit_price": 250})
read_record({"customer": "Wasim"})


# ==============================================================================
# 4. RAISE, re-RAISE, AND EXCEPTION CHAINING
# ==============================================================================
print("\n" + "=" * 70)
print("--- 4. RAISING AND CHAINING EXCEPTIONS ---")
print("=" * 70)

def divide(left, right):
    if right == 0:
        raise ZeroDivisionError("The divisor cannot be zero.")
    return left / right


try:
    print(divide(100, 0))
except ZeroDivisionError as error:
    print("Controlled division error:", error)

def load_age(raw_age):
    try:
        age = int(raw_age)
    except (TypeError, ValueError) as error:
        raise ValueError("Age must be an integer.") from error

    if age < 0:
        raise ValueError("Age cannot be negative.")
    return age


try:
    load_age("unknown")
except ValueError as error:
    print("Validated age error:", error)
    print("Root cause type:", type(error.__cause__).__name__)


# ==============================================================================
# 5. CUSTOM EXCEPTION CLASSES
# ==============================================================================
print("\n" + "=" * 70)
print("--- 5. DOMAIN-SPECIFIC EXCEPTIONS ---")
print("=" * 70)

class DataPipelineError(Exception):
    """Base exception for pipeline-specific failures."""


class InvalidSourceRecord(DataPipelineError):
    """Raised when a source record violates required pipeline rules."""


class DataQuotaExceeded(DataPipelineError):
    """Raised when a pipeline exceeds an allowed volume."""


def validate_order(order):
    if not isinstance(order, dict):
        raise InvalidSourceRecord("Order must be a dictionary.")
    if "amount" not in order:
        raise InvalidSourceRecord("Missing required field: amount")
    if order["amount"] <= 0:
        raise InvalidSourceRecord("Order amount must be greater than zero.")
    return True


try:
    validate_order({"order_id": "O1001", "amount": 0})
except InvalidSourceRecord as error:
    print("Custom pipeline exception:", error)
except DataPipelineError as error:
    print("Other pipeline failure:", error)


# ==============================================================================
# 6. SAFE FILE AND JSON HANDLING
# ==============================================================================
print("\n" + "=" * 70)
print("--- 6. REAL-WORLD FILE EXCEPTION HANDLING ---")
print("=" * 70)

from pathlib import Path
import json

config_path = Path("pipeline_config.json")

try:
    with config_path.open("r", encoding="utf-8") as file:
        config = json.load(file)
except FileNotFoundError:
    print("Configuration file does not exist:", config_path)
except json.JSONDecodeError as error:
    print(f"Invalid JSON at line {error.lineno}, column {error.colno}: {error.msg}")
except PermissionError:
    print("Configuration file cannot be read due to permissions.")
except OSError as error:
    print("Operating-system error:", error)


# ==============================================================================
# 7. STREAMING ETL WITH ROW-LEVEL VALIDATION
# ==============================================================================
print("\n" + "=" * 70)
print("--- 7. PIPELINE ERROR QUARANTINE PATTERN ---")
print("=" * 70)

raw_transactions = [
    {"transaction_id": "T100", "amount": "1250.50"},
    {"transaction_id": "T101", "amount": "invalid"},
    {"transaction_id": "T102", "amount": "-40"},
    {"transaction_id": "T103", "amount": "900.00"},
]

valid_transactions = []
quarantined_transactions = []

for row in raw_transactions:
    try:
        amount = float(row["amount"])
        if amount <= 0:
            raise InvalidSourceRecord(
                f"Transaction {row['transaction_id']} has a non-positive amount."
            )
    except (KeyError, TypeError, ValueError) as error:
        quarantined_transactions.append({
            "row": row,
            "reason": f"Invalid field value: {error}",
        })
    except InvalidSourceRecord as error:
        quarantined_transactions.append({
            "row": row,
            "reason": str(error),
        })
    else:
        valid_transactions.append({
            "transaction_id": row["transaction_id"],
            "amount": amount,
        })

print("Valid transactions:", valid_transactions)
print("Quarantined transactions:", quarantined_transactions)


# ==============================================================================
# 8. ASSERTION VS EXCEPTION
# ==============================================================================
print("\n" + "=" * 70)
print("--- 8. ASSERTIONS ARE NOT USER-INPUT VALIDATION ---")
print("=" * 70)

# An assertion is mainly for internal invariants and can be disabled with
# python -O. Validate external and untrusted input with explicit exceptions.

def calculate_total(unit_price, quantity):
    if unit_price < 0:
        raise ValueError("unit_price cannot be negative")
    if quantity < 0:
        raise ValueError("quantity cannot be negative")
    return unit_price * quantity


print("Order total:", calculate_total(250, 3))


# ==============================================================================
# 9. LOGGING EXCEPTIONS SAFELY
# ==============================================================================
print("\n" + "=" * 70)
print("--- 9. LOGGING AND ERROR CONTEXT ---")
print("=" * 70)

import logging

logging.basicConfig(level=logging.ERROR)

try:
    result = 100 / 0
except ZeroDivisionError:
    logging.exception("Pipeline calculation failed")


# ==============================================================================
# 10. BEST PRACTICES AND INTERVIEW CHEAT SHEET
# ==============================================================================
# 1. Catch the narrowest exception that describes the failure.
# 2. Never use bare except: or catch BaseException in normal application code.
# 3. Handle errors at the layer that can recover or add useful context.
# 4. Preserve the original exception with `raise ... from error`.
# 5. Re-raise with a bare `raise` inside an except block to preserve traceback.
# 6. Use else for successful work that may itself raise unexpected exceptions.
# 7. Use finally only for cleanup; it runs after try/except/else.
# 8. Create custom exceptions for stable domain or pipeline error contracts.
# 9. Quarantine bad data records instead of stopping an entire batch when one
#    record is invalid.
# 10. Do not log secrets, passwords, tokens, or full sensitive payloads.
# 11. Prefer logging.exception() inside an except block to include the traceback.
