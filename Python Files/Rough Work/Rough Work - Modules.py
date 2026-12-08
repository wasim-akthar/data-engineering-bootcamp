# ==============================================================================
# ROUGH WORK: PYTHON MODULES & CUSTOM IMPORTS
# ==============================================================================

from Modules import calculator as calculator_module
from Modules.calculator import Calculator
from math import pi, sqrt


def main():
    print("--- 1. STANDARD-LIBRARY IMPORTS ---")
    print("Square root of 144:", sqrt(144))
    print("Area of a circle with radius 2:", pi * 2 ** 2)

    print("\n--- 2. CUSTOM MODULE IMPORTS ---")
    print("Module name:", calculator_module.__name__)
    print("Module file:", calculator_module.__file__)
    print("Calculator class:", Calculator)

    calculator = Calculator()
    test_cases = [
        ("Addition", calculator.add, 10, 5),
        ("Subtraction", calculator.subtract, 10, 5),
        ("Multiplication", calculator.multiply, 10, 5),
        ("Division", calculator.divide, 10, 5),
        ("Modulo", calculator.mod, 10, 5),
        ("Power", calculator.power, 10, 5),
    ]

    for operation, function, left, right in test_cases:
        print(f"{operation:>14} ({left}, {right}) -> {function(left, right)}")

    print("\n--- 3. CHECK DIVISION-BY-ZERO HANDLING ---")
    print("divide(10, 0) ->", calculator.divide(10, 0))
    print("mod(10, 0)    ->", calculator.mod(10, 0))

    print("\n--- 4. MODULE MEMBERS ---")
    public_members = [
        name for name in dir(calculator_module)
        if not name.startswith("_")
    ]
    print("Public names in calculator:", public_members)

    # Practice:
    # 1. Add a `average(a, b)` method to calculator.py and call it here.
    # 2. Import calculator with only `import calculator_module` and qualify
    #    the class name through that module.
    # 3. Create a second module for temperature conversion and import it here.


if __name__ == "__main__":
    main()


import numpy as np

number_list = np.array([10,20,30,40,50])
result_number_array = number_list ** 4
print(result_number_array)