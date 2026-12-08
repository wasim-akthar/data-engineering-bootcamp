# ==============================================================================
# CLASS NOTES: PYTHON MODULES (IMPORTS & MODULAR PROGRAMMING)
# Date: 04-12-2026
# ==============================================================================

# ------------------------------------------------------------------------------
# THE BIG PICTURE: WHAT IS A MODULE?
# ------------------------------------------------------------------------------
# A module is a Python file (`.py`) that can be imported and reused by another
# Python file. Functions, classes, variables, and executable statements in a
# module live in that module's namespace.
#
# WHY MODULES MATTER:
# 1. Reuse: share functions and classes without copying code.
# 2. Organization: group related responsibilities into focused files.
# 3. Testing: keep implementations separate from examples and test callers.
# 4. Data engineering: separate file readers, transformations, validation,
#    configuration, and pipeline orchestration into maintainable components.
#
# A package is a way to organize related modules in a directory. An
# `__init__.py` file is commonly used to mark a regular package and control its
# public interface. Python also supports namespace packages without that file.
#
# MODULE, PACKAGE, SCRIPT, LIBRARY:
# - Module: one importable unit, usually one `.py` file.
# - Package: a named collection of related modules/subpackages.
# - Script: a Python file run as a program; a script can also be imported.
# - Library: reusable code, often made up of multiple modules/packages.
#
# TYPES / SOURCES OF MODULES:
# 1. Built-in modules: available directly in the interpreter, such as `sys`,
#    `builtins`, and `time`. Some are implemented in C for interpreter services.
# 2. Standard-library modules: included with Python, such as `math`, `json`,
#    `csv`, `pathlib`, `statistics`, `datetime`, and `logging`.
# 3. Third-party modules: installed separately, commonly from PyPI, such as
#    `requests`, `numpy`, and `pandas`. A distribution/package can expose one
#    or more importable module names.
# 4. User-defined modules: project files written by you, such as `calculator.py`.
# 5. Extension modules: compiled modules, often implemented in C/C++; they may
#    be part of the standard library or distributed by a third party.
#
# These categories describe where modules come from / how they are implemented.
# Packages describe how multiple modules are grouped.

import math
import statistics
import sys

print("=" * 70)
print("--- 1. IMPORTING STANDARD-LIBRARY MODULES ---")
print("=" * 70)

# `import module` keeps the module namespace visible at the call site.
radius = 3
circle_area = math.pi * math.pow(radius, 2)
print(f"Area of a radius-{radius} circle: {circle_area:.2f}")

# `import module as alias` gives a module a shorter local name.
import statistics as stats

latencies_ms = [120, 98, 105, 140, 110]
print("Median latency:", stats.median(latencies_ms), "ms")

# `from module import name` imports selected names into the current namespace.
from math import sqrt

print("Square root of 81:", sqrt(81))

# Avoid `from module import *`: it obscures where names came from and can
# overwrite existing names in the importing module.
#
# Common import forms:
#   import math
#       Use names with their module prefix: math.sqrt(81).
#   import math as m
#       Use an alias: m.sqrt(81). The original module is not renamed.
#   from math import sqrt
#       Bind only `sqrt` in this module's namespace: sqrt(81).
#   from math import sqrt as square_root
#       Import one selected name under a local alias.
#   from package import submodule
#   from package.subpackage.module import ClassName
#       Import names from packages/subpackages using dotted paths.
#
# Prefer `import module` when the prefix improves clarity and selected imports
# when they make call sites clearer. Avoid wildcard imports (`*`), which hide
# the source of names and make collisions harder to diagnose.


# ==============================================================================
# 2. A MODULE'S NAMESPACE AND METADATA
# ==============================================================================
print("\n" + "=" * 70)
print("--- 2. MODULE NAMESPACES ---")
print("=" * 70)

print("Current script name:", __name__)
print("Current script path:", __file__)
print("Import search path entries:", len(sys.path))

# A module's attributes can be inspected with `dir(module)`.
print("Some math module names:", [name for name in dir(math) if not name.startswith("_")][:8])
print("math module docstring available:", math.__doc__ is not None)
print("statistics module name:", statistics.__name__)
print("statistics module file:", statistics.__file__)

# Every module gets its own global namespace. The importing file uses its own
# local name binding for the module; imported names do not become globals in
# the module being imported.
#
# Useful inspection helpers:
#   dir(module)       -> names exposed by the module
#   help(module)      -> documentation in an interactive session
#   module.__name__   -> import name (or "__main__" when run directly)
#   module.__file__   -> source/extension file path when available; built-in or
#                        frozen modules may not define it
#   module.__doc__    -> module docstring, if provided


# ==============================================================================
# 3. CREATING AND IMPORTING A CUSTOM MODULE
# ==============================================================================
# Example project layout:
#
#   Python Files/
#   ├── Rough Work/
#   │   └── Modules/
#   │       ├── calculator.py       # Reusable Calculator class
#   │       └── Rough Work - Modules.py  # Imports and exercises that class
#   └── Notes/
#       └── Class Notes - 04-12-26 - Modules.py
#
# The calculator module defines reusable behavior:
#
#   class Calculator:
#       def add(self, a, b):
#           return a + b
#
# When a script in the same directory imports that class:
#
#   from calculator import Calculator
#   calculator = Calculator()
#   print(calculator.add(10, 5))
#
# `from calculator import Calculator` imports a class from `calculator.py`.
# The rough-work script beside that module demonstrates these imports in a
# directly runnable example.
#
# A reusable module usually contains definitions, not an interactive session:
#
#   """Small arithmetic helpers."""
#   __all__ = ["Calculator"]  # Optional public-name convention for `import *`.
#
#   class Calculator:
#       def add(self, left, right):
#           return left + right
#
# `__all__` documents the intended public names and is used by wildcard imports;
# it does not prevent other names from being accessed explicitly.

print("\n" + "=" * 70)
print("--- 3. CUSTOM MODULE STRUCTURE ---")
print("=" * 70)

print("A Python file can be imported by its module name without the `.py` suffix.")
print("The importing script must be able to find the module through `sys.path`.")


# ==============================================================================
# 4. MODULE SEARCH PATH AND IMPORT CACHE
# ==============================================================================
# Python searches for imports using `sys.path`, which can include:
# - The directory of the script being run (or the current directory in an
#   interactive session).
# - Directories from the PYTHONPATH environment variable.
# - Python's standard-library and installed-package locations.
#
# `sys.path` is a list of search locations, not a list of module names. Python
# searches locations in order and loads the first matching module/package it
# finds. `sys.path[0]` depends on how Python was started; do not assume the
# current directory is always the directory containing every source file.
#
# Avoid depending on an editor's working-directory setting. Prefer a clear
# package layout and run commands from a predictable project location.
#
# Import lifecycle, simplified:
# 1. Resolve the name against built-ins, finders, and import search locations.
# 2. Create a module object and register it in `sys.modules`.
# 3. Execute the module's top-level code to initialize its definitions.
# 4. Bind the module or selected names into the importing module.
#
# Python registers a module before executing all of it so recursive imports
# don't create an endless sequence of duplicate loads. This means circular
# imports can observe a partially initialized module. Avoid circular imports
# by making dependencies flow in one direction or extracting shared code.
#
# After import, `sys.modules` caches that module object. Re-imports in the same
# process normally reuse it rather than running its top-level code again.

print("\n" + "=" * 70)
print("--- 4. IMPORT LOOKUP AND CACHING ---")
print("=" * 70)

print("math is cached after import:", "math" in sys.modules)
print("Module lookup uses sys.path, not the importer's filename alone.")
print("math module is cached:", sys.modules["math"] is math)


# ==============================================================================
# 5. PACKAGE STRUCTURE AND ABSOLUTE / RELATIVE IMPORTS
# ==============================================================================
# Example package layout:
#
#   analytics/
#   ├── __init__.py
#   ├── extract/
#   │   ├── __init__.py
#   │   └── csv_reader.py
#   ├── transform.py
#   └── load.py
#
# `__init__.py` executes when a regular package is imported. It can be empty or
# define package-level setup/exports. Keep it lightweight; importing a package
# should not start a pipeline or perform expensive I/O.
#
# Python also permits namespace packages, which can combine package portions
# from multiple locations and do not require `__init__.py`. For a typical
# beginner project, an explicit `__init__.py` makes package intent clear.
#
# Absolute imports start at the top-level package:
#   from analytics.transform import clean_record
#
# Relative imports are written inside package modules:
#   from .transform import clean_record
#   from .extract.csv_reader import read_rows
#   from ..shared.validation import validate_row
#
# A leading dot means the current package; two dots mean its parent. Relative
# imports require package context and commonly fail if a package file is run
# directly by filename. Run package code with `python -m package.module` from
# the appropriate project location instead.

print("\n" + "=" * 70)
print("--- 5. PACKAGE CONCEPTS ---")
print("=" * 70)

print("A package groups modules; dotted names describe package/module paths.")
print("Use `python -m package.module` for modules that rely on package imports.")


# ==============================================================================
# 6. TOP-LEVEL CODE AND THE `__main__` GUARD
# ==============================================================================
# Python executes module-level statements when that module is imported. Keep
# top-level code focused on definitions and imports; put demonstrations or
# command-line behavior inside a function and guard it with:
#
#   if __name__ == "__main__":
#       main()
#
# When a file is run directly, its `__name__` is "__main__". When imported,
# `__name__` is the module name, so the guarded block does not run.

print("\n" + "=" * 70)
print("--- 6. THE MAIN GUARD ---")
print("=" * 70)

def show_module_demo():
    """Print a small demo when this notes file is run directly."""
    print("This function runs from the main guard, not just from an import.")
    print("Sample standard deviation:", statistics.stdev([2, 4, 6, 8]))


if __name__ == "__main__":
    show_module_demo()


# ==============================================================================
# 7. PRACTICAL PROJECT ORGANIZATION
# ==============================================================================
# A small data pipeline might be divided by responsibility:
#
#   project/
#   ├── pipeline/
#   │   ├── __init__.py
#   │   ├── extractors.py       # Read source files / API records
#   │   ├── validators.py       # Check required fields and data quality
#   │   ├── transforms.py       # Normalize and transform records
#   │   ├── loaders.py          # Persist results
#   │   └── run.py              # Coordinate the pipeline
#   └── tests/
#       └── test_transforms.py
#
# A module boundary should group related code and limit what other files need
# to know. Keep one clear responsibility per module; avoid creating a module for
# every tiny function when it makes navigation harder.
#
# Import third-party dependencies from the same Python environment that runs
# the project (for example, `python -m pip install pandas`). The install name
# and import name are not always identical.
#
# This repository's `Python Files/Examples` demonstrates a small package:
#
#   from shopping_app import payment, product
#   product.show_product()
#   payment.payment()
#
# Run its entry point from the repository root with:
#   python "Python Files/Examples/main.py"

print("\n" + "=" * 70)
print("--- 7. DATA-PIPELINE MODULE RESPONSIBILITIES ---")
print("=" * 70)

module_roles = {
    "extractors.py": "Read source records",
    "validators.py": "Check record quality",
    "transforms.py": "Clean and reshape data",
    "loaders.py": "Write data to its destination",
    "run.py": "Coordinate the pipeline",
}
for module, responsibility in module_roles.items():
    print(f" {module:<16} -> {responsibility}")


# ==============================================================================
# 8. MODULE API, EXECUTION, TESTING, AND BEST PRACTICES
# ==============================================================================
# - Public API: names other files are expected to use. Keep it small and
#   intentional; a leading underscore (for example, `_parse_row`) signals an
#   implementation detail by convention, not a strict access restriction.
# - Import safety: define functions/classes at module scope, but avoid starting
#   a job, prompting for input, opening output files, or making network calls
#   merely because another module imported this one.
# - Main guard: use `if __name__ == "__main__": main()` for command-line/demo
#   behavior that should run only when the file is launched directly.
# - Testing: import and test functions/classes directly. Keep test code separate
#   from production modules where practical.
# - Configuration: pass settings into functions or use a dedicated config
#   module; don't place credentials or environment-specific secrets in code.
# - Naming: use short, descriptive, lowercase filenames. Avoid names that
#   shadow standard modules (`json.py`, `math.py`, `statistics.py`, `random.py`).
# - Imports: place imports at the top; use standard-library, third-party, then
#   local-project imports as separate groups. Remove unused imports.
# - Circular imports: A imports B and B imports A can expose incomplete module
#   state. Extract shared code into a third module or invert the dependency.
# - Reloading: `importlib.reload(module)` re-executes a module, but names already
#   imported with `from module import name` are not automatically rebound.
#   Reloading is mostly useful in interactive sessions, not normal application
#   code.

print("\n" + "=" * 70)
print("--- 8. MODULE API / EXECUTION QUICK CHECK ---")
print("=" * 70)

print("This notes file is running directly:", __name__ == "__main__")
print("Import example module path:", statistics.__file__)


# ==============================================================================
# 9. COMMON IMPORT ERRORS AND DEBUGGING
# ==============================================================================
# ModuleNotFoundError:
# - Check the spelling and installed distribution.
# - Confirm the package is installed in the interpreter running the script.
# - Check the current launch method and `sys.path`.
# - For third-party tools, prefer `python -m pip show package_name`.
#
# ImportError:
# - The module was found, but the requested name may not exist, or importing
#   it may have failed while resolving its own dependencies.
# - Check the exact name and the traceback line where the import failed.
#
# Unexpected module / wrong version:
# - A local file may shadow a standard library or installed package.
# - Print `module.__file__` to see which file Python actually loaded.
# - Restart a long-running interpreter after changing module files; cached
#   module objects are not automatically refreshed.
#
# Relative import error:
# - Run the file as a module from the package context (`python -m ...`) rather
#   than executing a package file directly by its path.

print("\n" + "=" * 70)
print("--- 9. IMPORT DIAGNOSTICS ---")
print("=" * 70)

print("Loaded statistics module:", statistics.__file__)
print("Current Python executable:", sys.executable)
print("First import search location:", sys.path[0])


# ==============================================================================
# 10. QUICK REFERENCE / INTERVIEW CHEAT SHEET
# ==============================================================================
# 1. Module: one importable source unit; commonly a `.py` file.
# 2. Package: groups modules; `__init__.py` marks a regular package and may
#    define its public interface. Namespace packages can omit it.
# 3. Sources: built-in, standard library, third-party, user-defined, and
#    compiled extension modules.
# 4. `import module` -> access `module.name`.
# 5. `from module import name` -> bind `name` directly in the current namespace.
# 6. `as alias` -> local alias; does not rename the source module.
# 7. `sys.path` -> ordered search locations; `sys.modules` -> loaded-module cache.
# 8. Import runs a module's top-level code once per interpreter process, then
#    later imports normally reuse its cached module object.
# 9. `__name__` is "__main__" when directly executed; use the main guard to
#    separate reusable definitions from command-line behavior.
# 10. Absolute imports start at the top-level package; relative imports use dots
#     and require package context.
# 11. Use `python -m package.module` to run a package module with package context.
# 12. Avoid wildcard imports, circular imports, shadowed names, and import-time
#     side effects.
# 13. `module.__file__` helps identify which copy of a module was imported.
