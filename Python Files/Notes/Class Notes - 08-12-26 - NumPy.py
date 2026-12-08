# ==============================================================================
# CLASS NOTES: NUMPY (BEGINNER TO ADVANCED — COMPLETE METHOD & CONCEPT GUIDE)
# Date: 08-12-2026
# ==============================================================================

# ------------------------------------------------------------------------------
# 🌟 BEGINNER'S ANALOGY: WHAT IS NUMPY AND WHY DO WE NEED IT?
# ------------------------------------------------------------------------------
# Imagine storing 1,000,000 numbers:
# - A Python `list` is like 1,000,000 sticky notes scattered across different rooms.
#   Python keeps a notebook of addresses (pointers) telling it which room each
#   sticky note is in, and has to check "Is this a number or text?" on every single note!
# - A NumPy `ndarray` (N-Dimensional Array) is like ONE giant Excel sheet laid out
#   side-by-side in a single continuous block of RAM where EVERY cell holds the exact
#   same data type (e.g., 64-bit integer or 32-bit float).
#
# Because every cell is identical and adjacent in memory, your CPU can process
# multiple elements in a SINGLE hardware instruction (SIMD Vectorization), making
# NumPy 10x to 100x faster than Python loops while using a fraction of the RAM!
#
# In Data Engineering, NumPy is the core engine inside Pandas, Polars, PyArrow,
# Scikit-Learn, TensorFlow, and PySpark numerical UDFs.

import os
import sys
import tempfile
import time
import numpy as np


# ==============================================================================
# 1. PYTHON LIST VS NUMPY NDARRAY (MEMORY & SPEED BENCHMARK)
# ==============================================================================
# Methods introduced:
# - `np.arange(stop)`        : Creates evenly spaced values `[0, 1, ..., stop-1]`.
# - `sys.getsizeof(obj)`     : Returns memory size (bytes) of a Python container.
# - `time.perf_counter()`    : High-precision timer for benchmarking code speed.
# - `arr.nbytes`             : Exact RAM (in bytes) used by the NumPy array data.

print("=" * 75)
print("--- 1. PYTHON LIST VS NUMPY NDARRAY (RAM & SPEED) ---")
print("=" * 75)

n_elements = 100_000
py_list = list(range(n_elements))
np_arr = np.arange(n_elements, dtype=np.int64)

# Python lists store pointers (8 bytes each) + separate PyObject ints (~28 bytes each)
list_ram_bytes = sys.getsizeof(py_list) + sum(sys.getsizeof(x) for x in py_list[:100]) * (n_elements // 100)
print(f"Python list (~{n_elements:,} ints) RAM : ~{list_ram_bytes / (1024 * 1024):.2f} MB")
print(f"NumPy ndarray ({n_elements:,} int64) RAM: {np_arr.nbytes / (1024 * 1024):.2f} MB")

# Benchmark: squaring every element
t0 = time.perf_counter()
py_squares = [x * x for x in py_list]
list_ms = (time.perf_counter() - t0) * 1000

t1 = time.perf_counter()
np_squares = np_arr * np_arr  # Vectorized! No Python `for` loop needed!
numpy_ms = (time.perf_counter() - t1) * 1000

print(f"List comprehension time : {list_ms:.3f} ms")
print(f"NumPy vectorized time   : {numpy_ms:.3f} ms")


# ==============================================================================
# 2. LEVEL 1 (BEGINNER): CREATING ARRAYS FROM SCRATCH
# ==============================================================================
# Every constructor method explained:
#
# 1. `np.array(object, dtype=None, copy=True)`:
#    - Converts a Python list/tuple into a NumPy ndarray.
#    - If elements have mixed numeric types (e.g., `[1, 2.5]`), NumPy upcasts ALL
#      elements to the most general type (`float64`) to keep the array homogeneous.
#
# 2. `np.zeros(shape, dtype=float)`:
#    - Creates an array filled with `0.0` (useful for pre-allocating empty buffers).
#
# 3. `np.ones(shape, dtype=float)`:
#    - Creates an array filled with `1.0` (useful for masks or initial weights).
#
# 4. `np.full(shape, fill_value, dtype=None)`:
#    - Creates an array of `shape` where every cell equals `fill_value`.
#
# 5. `np.empty(shape, dtype=float)`:
#    - Allocates memory WITHOUT clearing old garbage bytes in RAM! Slightly faster
#      when you plan to overwrite every cell immediately—never read before filling!
#
# 6. `np.arange(start, stop, step, dtype=None)`:
#    - Like Python's `range()`, `stop` is EXCLUSIVE. Supports float steps too,
#      though `linspace` is safer for floats due to rounding precision.
#
# 7. `np.linspace(start, stop, num=50, endpoint=True)`:
#    - Generates `num` EVENLY spaced numbers between `start` and `stop`.
#    - Unlike `arange`, `stop` IS INCLUSIVE by default (`endpoint=True`).
#
# 8. `np.eye(N, M=None, k=0)`:
#    - Creates an `N x N` Identity Matrix (1s on the main diagonal, 0s elsewhere).
#
# 9. `np.random.default_rng(seed=None)` (Modern NumPy Random Generator API):
#    - Creates an isolated random generator object (preferred over legacy `np.random.seed`):
#      * `rng.random(size)`               -> Uniform floats in `[0.0, 1.0)`.
#      * `rng.integers(low, high, size)`  -> Random ints in `[low, high)`.
#      * `rng.normal(loc, scale, size)`   -> Bell-curve (Gaussian) values (mean=`loc`, std=`scale`).
#      * `rng.choice(arr, size, replace)` -> Random sampling with/without replacement.

print("\n" + "=" * 75)
print("--- 2. CREATING ARRAYS (BEGINNER CONSTRUCTORS) ---")
print("=" * 75)

arr_1d = np.array([10, 20, 30, 40])
arr_2d = np.array([[1, 2, 3], [4, 5, 6]])
upcast_demo = np.array([1, 2.5, 3])  # Upcast to float64 because 2.5 is a float

zeros_mat = np.zeros((2, 3), dtype=np.int32)
ones_mat = np.ones((2, 2), dtype=np.float32)
const_mat = np.full((2, 3), fill_value=99)
seq_arr = np.arange(0, 20, 5)        # [0, 5, 10, 15] -> 20 is excluded
lin_arr = np.linspace(0.0, 1.0, 5)   # [0.0, 0.25, 0.5, 0.75, 1.0] -> 5 points
identity_mat = np.eye(3, dtype=np.int32)

rng = np.random.default_rng(seed=42)
rand_uniform = rng.random((2, 3))
rand_ints = rng.integers(10, 100, size=(2, 4))
rand_normal = rng.normal(loc=50.0, scale=5.0, size=5)
rand_sample = rng.choice(["A", "B", "C", "D"], size=3, replace=False)

print("1D Array            :", arr_1d)
print("Upcast [1, 2.5, 3]  :", upcast_demo, "| dtype:", upcast_demo.dtype)
print("zeros((2, 3)):\n", zeros_mat)
print("full((2, 3), 99):\n", const_mat)
print("arange(0, 20, 5)    :", seq_arr)
print("linspace(0, 1, 5)   :", lin_arr)
print("eye(3):\n", identity_mat)
print("rng.integers(10,100):\n", rand_ints)
print("rng.normal(50, 5)   :", np.round(rand_normal, 2))
print("rng.choice (unique) :", rand_sample)


# ==============================================================================
# 3. LEVEL 1 (BEGINNER): ARRAY ANATOMY & DATA TYPES (`dtype`)
# ==============================================================================
# Core inspection attributes (these are PROPERTIES, not methods—no `()` needed):
# - `.ndim`     : Number of axes/dimensions (1D vector, 2D table, 3D tensor).
# - `.shape`    : Tuple of element counts along each axis `(rows, cols, ...)`.
# - `.size`     : Total number of elements (`rows * cols`).
# - `.dtype`    : Data type of every element (`int8`, `int32`, `int64`, `float32`, `float64`, `bool`).
# - `.itemsize` : Memory consumed by ONE element in bytes (e.g., `int64` = 8 bytes).
# - `.nbytes`   : Total buffer RAM in bytes (`size * itemsize`).
#
# Type casting method:
# - `arr.astype(new_dtype, copy=True)`:
#   - ALWAYS returns a NEW array converted to `new_dtype` (by default).
#   - Great for shrinking RAM (e.g., `float64` -> `float32` cuts memory by 50%).
#   - ⚠️ Warning: Casting `float` to `int` TRUNCATES decimals (3.99 -> 3), it does NOT round!

print("\n" + "=" * 75)
print("--- 3. ARRAY ANATOMY & DTYPE CONTROL ---")
print("=" * 75)

metrics = np.array([[100, 200, 300], [400, 500, 600]], dtype=np.int64)
print("Array:\n", metrics)
print("ndim     :", metrics.ndim)
print("shape    :", metrics.shape)
print("size     :", metrics.size)
print("dtype    :", metrics.dtype)
print("itemsize :", metrics.itemsize, "bytes per element")
print("nbytes   :", metrics.nbytes, "bytes total")

# Memory optimization with astype():
metrics_i16 = metrics.astype(np.int16)
print(f"Downcast int64 ({metrics.nbytes} B) -> int16 ({metrics_i16.nbytes} B)")

float_vals = np.array([1.9, 2.5, 3.1])
print("float -> int truncation via astype(int):", float_vals.astype(np.int32))  # [1, 2, 3]


# ==============================================================================
# 4. LEVEL 2 (CORE): INDEXING, SLICING, VIEWS VS COPIES & MASKING
# ==============================================================================
# Accessing & filtering data:
# 1. Basic Indexing (`arr[i]`, `mat[row, col]`):
#    - Single comma-separated tuple `[r, c]` is faster and cleaner than `mat[r][c]`.
#    - Negative indices count from the end (`-1` is the last element/row/col).
#
# 2. Slicing (`arr[start : stop : step]`):
#    - ⚠️ CRITICAL GOTCHA — SLICES RETURN VIEWS, NOT COPIES!
#      Unlike Python lists (`lst[1:3]` makes a new list), a NumPy slice shares
#      the EXACT SAME underlying memory buffer as the original array!
#    - `np.shares_memory(a, b)` -> Returns `True` if `a` and `b` share RAM.
#    - `arr.copy()`               -> Explicitly allocates an independent duplicate in RAM.
#
# 3. Boolean Masking (`arr[condition]`):
#    - Passing a True/False array selects only positions where the mask is `True`.
#    - Combine conditions with BITWISE operators (`&` AND, `|` OR, `~` NOT) and
#      ALWAYS wrap each condition in parentheses `(...)`!
#      (Using Python `and`/`or` raises `ValueError: The truth value of an array is ambiguous`!)
#    - Always returns a COPY (not a view).
#
# 4. Fancy Indexing (`arr[[idx1, idx2, ...]]`):
#    - Passing a list/array of integer positions picks elements in any order.
#    - Always returns a COPY.

print("\n" + "=" * 75)
print("--- 4. INDEXING, VIEWS VS COPIES & BOOLEAN MASKING ---")
print("=" * 75)

base = np.array([10, 20, 30, 40, 50])
slice_view = base[1:4]
print("Does slice_view share memory with base?:", np.shares_memory(base, slice_view))  # True
slice_view[0] = 999
print("Base mutated after editing slice_view  :", base)  # [10, 999, 30, 40, 50]

safe_copy = base[1:4].copy()
print("Does safe_copy share memory with base? :", np.shares_memory(base, safe_copy))   # False
safe_copy[0] = -1
print("Base untouched after editing safe_copy :", base)

# 2D Matrix Slicing:
grid = np.arange(1, 13).reshape(3, 4)
print("\nGrid (3x4):\n", grid)
print("Row 1, Col 2 (grid[1, 2])      :", grid[1, 2])      # 7
print("Last column  (grid[:, -1])     :", grid[:, -1])     # [4, 8, 12]
print("First 2 rows, cols 1..2:\n", grid[:2, 1:3])
print("Reversed rows (grid[::-1]):\n", grid[::-1])

# Boolean Masking:
mask = (grid > 4) & (grid % 2 == 0)
print("\nBoolean mask (grid > 4 & even):\n", mask)
print("Extracted matching values     :", grid[mask])  # 1D array of matches

# Fancy Indexing (arbitrary order & 2D coordinate pairs):
print("Fancy 1D [4, 0, 2]:", base[[4, 0, 2]])
print("Fancy 2D pairs (0,1) & (2,3):", grid[[0, 2], [1, 3]])  # [grid[0,1], grid[2,3]] = [2, 12]


# ==============================================================================
# 5. LEVEL 2 (CORE): RESHAPING, DIMENSIONS & COMBINING ARRAYS
# ==============================================================================
# Methods explained:
# - `arr.reshape(new_shape)`:
#   - Changes shape WITHOUT changing total element count (returns a VIEW when possible).
#   - Pass `-1` for ONE dimension to let NumPy auto-calculate its size!
# - `arr.ravel()`:
#   - Flattens N-D array to 1D. Returns a VIEW if contiguous (memory-efficient).
# - `arr.flatten()`:
#   - Flattens N-D array to 1D. ALWAYS returns a safe independent COPY.
# - `arr.T` / `np.transpose(arr)`:
#   - Swaps rows and columns (returns a VIEW).
# - `np.expand_dims(arr, axis)` / `arr[:, np.newaxis]`:
#   - Inserts a new dimension of size 1 (crucial for column-vector broadcasting!).
# - `np.squeeze(arr)`:
#   - Removes all dimensions of size 1 (e.g., `(1, 5, 1)` -> `(5,)`).
# - `np.concatenate((a, b), axis=0)`:
#   - Joins arrays along an existing axis (`axis=0` stacks rows, `axis=1` stacks cols).
# - `np.vstack(...)` / `np.hstack(...)`:
#   - Shorthand wrappers for vertical (row-wise) and horizontal (col-wise) stacking.
# - `np.split(arr, sections, axis=0)` / `np.array_split(arr, sections)`:
#   - Splits an array into sub-arrays (`array_split` allows uneven chunk sizes!).

print("\n" + "=" * 75)
print("--- 5. RESHAPING, DIMENSIONS & STACKING ---")
print("=" * 75)

flat = np.arange(1, 13)
mat_3x4 = flat.reshape(3, -1)  # Infers 4 columns automatically!
print("reshape(3, -1) -> shape", mat_3x4.shape, ":\n", mat_3x4)
print("Transpose (.T) -> shape", mat_3x4.T.shape)
print("ravel()   :", mat_3x4.ravel())
print("flatten() :", mat_3x4.flatten())

vec = np.array([10, 20, 30])          # shape (3,)
col_vec = np.expand_dims(vec, axis=1) # shape (3, 1) — same as vec[:, np.newaxis]
print("expand_dims shape:", vec.shape, "->", col_vec.shape)
print("squeeze back     :", np.squeeze(col_vec).shape)

a = np.array([[1, 2], [3, 4]])
b = np.array([[5, 6], [7, 8]])
print("concatenate axis=0 (vstack):\n", np.concatenate((a, b), axis=0))
print("concatenate axis=1 (hstack):\n", np.concatenate((a, b), axis=1))
print("array_split(7 items into 3 chunks):", [chunk.tolist() for chunk in np.array_split(np.arange(7), 3)])


# ==============================================================================
# 6. LEVEL 3 (INTERMEDIATE): UFUNCS, np.where(), np.select() & np.clip()
# ==============================================================================
# Universal Functions (UFuncs) operate element-by-element at compiled C speed:
# - Math UFuncs: `np.add`, `np.subtract`, `np.multiply`, `np.sqrt`, `np.exp`, `np.log`, `np.abs`, `np.round`.
#
# Conditional Vectorization (Replacing slow Python `if / elif / else` loops!):
# - `np.where(condition, x, y)`:
#   - Vectorized ternary (`x` where True, `y` where False).
#   - 1-argument form `np.where(condition)` returns a tuple of INDICES where True!
# - `np.select(condlist, choicelist, default=0)`:
#   - Vectorized `if / elif / elif / else` ladder across arrays!
# - `np.clip(arr, a_min, a_max)`:
#   - Clamps values below `a_min` up to `a_min`, and above `a_max` down to `a_max`.

print("\n" + "=" * 75)
print("--- 6. UFUNCS, np.where, np.select & np.clip ---")
print("=" * 75)

raw_values = np.array([-15, 0, 25, 64, 120])
print("np.clip(0, 100)       :", np.clip(raw_values, 0, 100))
print("np.sqrt on clipped    :", np.round(np.sqrt(np.clip(raw_values, 0, None)), 2))

# np.where (3 args = vectorized if-else):
scores = np.array([35, 58, 76, 92, 48])
pass_fail = np.where(scores >= 50, "PASS", "FAIL")
print("np.where pass/fail    :", pass_fail)

# np.where (1 arg = locate indices where condition is True):
high_idx = np.where(scores >= 75)[0]
print("Indices of scores>=75 :", high_idx, "| Values:", scores[high_idx])

# np.select (multi-branch if / elif / else):
conditions = [
    scores >= 90,
    scores >= 75,
    scores >= 50,
]
choices = ["Grade A", "Grade B", "Grade C"]
grades = np.select(conditions, choices, default="Grade F")
print("np.select multi-tier  :", grades)


# ==============================================================================
# 7. LEVEL 3 (INTERMEDIATE): BROADCASTING RULES
# ==============================================================================
# How does NumPy let you add a `(3, 3)` matrix and a `(3,)` 1D array without loops?
# Answer: BROADCASTING!
#
# THE 2 GOLDEN RULES OF BROADCASTING (compare shapes from RIGHT to LEFT):
# Two dimensions are compatible when:
#   1. They are EQUAL, OR
#   2. One of them is `1` (NumPy stretches it virtually with ZERO extra RAM copy!).
# If a shape is shorter, NumPy pads `1`s on the LEFT side.
#
# Visual Example:
#   Matrix A shape : (3, 4)
#   Vector B shape :    (4,)  --> padded left to (1, 4) --> stretches 1 -> 3! ✅ Valid!
#   Vector C shape : (3, 1)   --> stretches 1 -> 4!                           ✅ Valid!
#   Vector D shape : (3,)     --> padded left to (1, 3) vs (3, 4): 3 != 4!    ❌ ValueError!

print("\n" + "=" * 75)
print("--- 7. BROADCASTING IN ACTION ---")
print("=" * 75)

sales = np.array([
    [100, 200, 300],
    [150, 250, 350],
    [200, 300, 400],
])
col_bonus = np.array([10, 20, 30])          # shape (3,)  -> broadcasts across rows
row_tax = np.array([[0.90], [0.85], [0.80]])# shape (3,1) -> broadcasts across cols

print("Broadcasted (3,3) + (3,) col_bonus:\n", sales + col_bonus)
print("Broadcasted (3,3) * (3,1) row_tax:\n", sales * row_tax)


# ==============================================================================
# 8. LEVEL 3 (INTERMEDIATE): AGGREGATIONS, AXIS MECHANICS & NaN SAFETY
# ==============================================================================
# Understanding `axis` in 2D arrays `(rows, columns)`:
#
#                  axis = 1  (Operates ACROSS columns -> 1 result per ROW)
#               ──────────────────►
#              ┌────┬────┬────┐
#   axis = 0   │ 10 │ 20 │ 30 │  --> row sum = 60
#  (Down rows) ├────┼────┼────┤
#      │       │ 40 │ 50 │ 60 │  --> row sum = 150
#      ▼       └────┴────┴────┘
#  col sums:     50   70   90
#
# Key Aggregation Methods:
# - `sum()`, `mean()`, `median()`, `std()`, `var()`, `min()`, `max()`
# - `argmin()` / `argmax()` : Returns the INDEX of min/max (not the value itself!).
# - `cumsum()` / `cumprod()`: Running cumulative sum / product.
# - `np.percentile(arr, q)` : Computes quantiles (e.g., `q=95` for p95 latency!).
# - `keepdims=True`         : Preserves reduced axes as size `1` (essential so you can
#                             immediately broadcast row/col totals back onto the matrix!).
# - `np.nan*` variants      : `np.isnan()`, `np.nanmean()`, `np.nansum()`, `np.nanmedian()`.
#                             Regular `mean()` returns `nan` if even ONE value is `nan`!

print("\n" + "=" * 75)
print("--- 8. AGGREGATIONS, AXES, keepdims & NaN SAFETY ---")
print("=" * 75)

matrix = np.array([[10, 20, 30], [40, 50, 60]])
print("Global sum              :", matrix.sum())
print("Per-column sum (axis=0) :", matrix.sum(axis=0))        # [50, 70, 90]
print("Per-row sum    (axis=1) :", matrix.sum(axis=1))        # [60, 150]
print("keepdims=True  (axis=1) :", matrix.sum(axis=1, keepdims=True).shape) # (2, 1)

# Share of row total using keepdims=True + Broadcasting seamlessly:
row_pct = (matrix / matrix.sum(axis=1, keepdims=True)) * 100
print("Row percentage shares:\n", np.round(row_pct, 1))

# Cumulative sum & Percentile:
daily_rev = np.array([100, 250, 150, 400, 1000])
print("Running cumulative sum  :", np.cumsum(daily_rev))
print("80th Percentile         :", np.percentile(daily_rev, 80))

# NaN-safe statistics:
telemetry = np.array([22.5, 24.0, np.nan, 25.5, np.nan])
print("Regular np.mean (poisoned):", np.mean(telemetry))       # nan
print("Safe np.nanmean           :", np.nanmean(telemetry))    # 24.0
print("Missing count (isnan.sum) :", np.isnan(telemetry).sum())# 2


# ==============================================================================
# 9. LEVEL 4 (ADVANCED): SORTING, SET LOGIC & LINEAR ALGEBRA
# ==============================================================================
# Methods explained:
# - `np.sort(arr)` vs `arr.sort()`:
#   * `np.sort(arr)` returns a NEW sorted copy (safe!).
#   * `arr.sort()` sorts IN-PLACE and returns `None`!
# - `np.argsort(arr)`:
#   * Returns the INDICES that would sort the array (vital for ranking top-K rows!).
# - `np.unique(arr, return_counts=True)`:
#   * Finds sorted unique values and optionally their frequency counts.
# - Set Logic (1D):
#   * `np.isin(element, test_elements)` -> Boolean mask checking membership.
#   * `np.intersect1d(a, b)`            -> Common elements sorted.
#   * `np.setdiff1d(a, b)`              -> Elements in `a` NOT in `b` (data reconciliation!).
# - Linear Algebra (`@` / `np.linalg`):
#   * `A @ B` (or `np.dot(A, B)`)       -> Matrix / dot multiplication.
#   * `np.linalg.norm(v)`               -> Vector magnitude (Euclidean length).
#   * `np.linalg.solve(A, b)`           -> Solves linear system `Ax = b`.

print("\n" + "=" * 75)
print("--- 9. SORTING, SET RECONCILIATION & LINEAR ALGEBRA ---")
print("=" * 75)

latencies = np.array([140, 25, 310, 25, 85, 140, 25])
sorted_copy = np.sort(latencies)
rank_indices = np.argsort(latencies)
print("Sorted copy        :", sorted_copy)
print("Top 3 slowest (idx):", rank_indices[-3:][::-1], "-> values:", latencies[rank_indices[-3:][::-1]])

uniq_vals, uniq_counts = np.unique(latencies, return_counts=True)
print("Value counts       :", dict(zip(uniq_vals.tolist(), uniq_counts.tolist())))

# Set reconciliation between source IDs and warehouse IDs:
source_ids = np.array([101, 102, 103, 104, 105])
target_ids = np.array([102, 104, 106])
print("Missing in target (setdiff1d) :", np.setdiff1d(source_ids, target_ids))
print("Present in both (intersect1d) :", np.intersect1d(source_ids, target_ids))
print("In target mask (np.isin)      :", np.isin(source_ids, target_ids))

# Matrix multiplication (`@`) & linear system solve:
weights = np.array([0.5, 0.3, 0.2])
scores_vec = np.array([90, 80, 70])
print("Weighted score (weights @ scores):", weights @ scores_vec)

# Solve: 2x + y = 5, x + 3y = 10
A = np.array([[2, 1], [1, 3]])
b = np.array([5, 10])
solution = np.linalg.solve(A, b)
print("Linear solve [x, y]:", solution)


# ==============================================================================
# 10. LEVEL 4 (ADVANCED): PERFORMANCE, CHECKS & PRODUCTION PIPELINES
# ==============================================================================
# Boolean Reductions:
# - `np.any(cond)` -> True if AT LEAST ONE element satisfies `cond` (short-circuits).
# - `np.all(cond)` -> True only if ALL elements satisfy `cond` (data quality gate!).
#
# Interview Myth-Buster (`np.vectorize`):
# - `np.vectorize(py_func)` is ONLY a convenience syntax wrapper around a Python
#   `for` loop! It does NOT compile to C speed. Always prefer built-in NumPy ufuncs!
#
# Binary Persistence (`.npy` & `.npz`):
# - `np.save(file, arr)` / `np.savez_compressed(file, k1=a1, k2=a2)`:
#   Saves arrays in compact binary format (~10x faster and smaller than CSV!).
# - Always open `.npz` files with `with np.load(path) as data:` to release file handles!

print("\n" + "=" * 75)
print("--- 10. PRODUCTION DATA PIPELINE SCENARIOS ---")
print("=" * 75)

# ------------------------------------------------------------------------------
# SCENARIO A: DATA QUALITY GATE, IMPUTATION & Z-SCORE OUTLIER DETECTION
# ------------------------------------------------------------------------------
print("\n--- SCENARIO A: TELEMETRY QUALITY & OUTLIER PIPELINE ---")
raw_temps = np.array([21.2, 22.0, np.nan, 21.8, 99.5, 22.4, np.nan, 21.5])

print("Any NaNs present? (np.any):", np.any(np.isnan(raw_temps)))
print("All positive?     (np.all):", np.all(raw_temps[~np.isnan(raw_temps)] > 0))

# Step 1: Median imputation
clean_temps = np.where(np.isnan(raw_temps), np.nanmedian(raw_temps), raw_temps)

# Step 2: Z-score anomaly detection
z_scores = np.abs((clean_temps - clean_temps.mean()) / clean_temps.std())
status_tags = np.select(
    [z_scores > 2.0, z_scores > 1.0],
    ["CRITICAL_OUTLIER", "WARNING"],
    default="NORMAL",
)
print("Imputed temps:", np.round(clean_temps, 2))
print("Health tags  :", status_tags)

# ------------------------------------------------------------------------------
# SCENARIO B: COLUMN-WISE STANDARDIZATION & MIN-MAX SCALING
# ------------------------------------------------------------------------------
print("\n--- SCENARIO B: FEATURE SCALING WITH BROADCASTING ---")
# Rows = Users, Cols = [Clicks, SessionSeconds, SpendINR]
features = np.array([
    [10, 120,  500],
    [50, 600, 2500],
    [30, 360, 1500],
], dtype=np.float64)

col_min = features.min(axis=0, keepdims=True)
col_max = features.max(axis=0, keepdims=True)
min_max_scaled = (features - col_min) / (col_max - col_min)
z_standardized = (features - features.mean(axis=0, keepdims=True)) / features.std(axis=0, keepdims=True)

print("Min-Max Scaled [0..1]:\n", min_max_scaled)
print("Z-Score Standardized:\n", np.round(z_standardized, 3))

# ------------------------------------------------------------------------------
# SCENARIO C: FAST BINARY PERSISTENCE (.npz) WITH CONTEXT MANAGER
# ------------------------------------------------------------------------------
print("\n--- SCENARIO C: BINARY STORAGE (.npz) ---")
with tempfile.TemporaryDirectory() as tmp_dir:
    npz_path = os.path.join(tmp_dir, "pipeline_checkpoint.npz")
    np.savez_compressed(npz_path, temps=clean_temps, scaled=min_max_scaled)
    with np.load(npz_path) as loaded:
        print("Saved keys in .npz :", loaded.files)
        print("Reloaded temps match:", np.array_equal(clean_temps, loaded["temps"]))


# ==============================================================================
# 💡 SUMMARY & INTERVIEW CHEAT SHEET
# ==============================================================================
# Category       | Key Methods / Syntax                    | View or Copy? / Gotcha
# -------------- | --------------------------------------- | -----------------------------------
# Creation       | array, zeros, ones, full, arange,       | `linspace` includes stop; `arange`
#                | linspace, eye, default_rng              | excludes stop; `empty` is uninitialized
# Inspection     | ndim, shape, size, dtype, nbytes, astype| `astype()` always returns a NEW copy
# Selection      | arr[i:j], mask `&`/`|`/`~`, fancy `[[ ]]`| Slices = VIEW; Bool & Fancy = COPY
# Shape          | reshape(-1), ravel, flatten, T,         | `ravel` = view if possible;
#                | expand_dims, squeeze, concatenate, split| `flatten` = always a copy
# Vectorization  | ufuncs, np.where, np.select, np.clip    | Prefer built-in ufuncs over `vectorize`
# Aggregations   | sum, mean, std, argmax, keepdims, nan*  | `axis=0` per col; `axis=1` per row;
#                |                                         | standard `mean` fails on NaN -> `nanmean`
# Ranking / Sets | np.sort, argsort, unique, isin, setdiff | `arr.sort()` mutates in-place!
# Persistence    | np.save, np.savez_compressed, np.load   | Always wrap `np.load` on `.npz` in `with`
