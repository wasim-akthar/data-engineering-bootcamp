# ==============================================================================
# CLASS NOTES: PANDAS FOR DATA ENGINEERING (BEGINNER TO ADVANCED)
# Date: 15-12-2026
# ==============================================================================

# ------------------------------------------------------------------------------
# 🌟 BEGINNER'S ANALOGY: WHAT IS PANDAS & HOW DOES IT DIFFER FROM NUMPY?
# ------------------------------------------------------------------------------
# - NumPy (`ndarray`) is a super-fast calculator for HOMOGENEOUS numeric grids
#   (every cell must share the same data type, and rows/cols only have integer
#   positions 0, 1, 2...).
# - Pandas (`Series` & `DataFrame`) is built ON TOP OF NumPy and adds:
#   1. Labeled Columns & Row Indices (like an in-memory SQL table or Excel sheet).
#   2. Mixed Column Types (Column A = strings, Column B = integers, Column C = dates).
#   3. First-class Missing Data (`NaN`, `NaT`, `pd.NA`), SQL-style Joins (`merge`),
#      Group Aggregations (`groupby`), Window Functions (`rolling`, `shift`, `rank`),
#      and direct CSV / JSON / Parquet / SQL ingestion!

import os
import tempfile
import numpy as np
import pandas as pd


# ==============================================================================
# 1. LEVEL 1 (BEGINNER): CORE STRUCTURES — `Series` & `DataFrame`
# ==============================================================================
# 1. `pd.Series(data, index=None, dtype=None, name=None)`:
#    - A 1-Dimensional labeled array (a single column of a table).
#    - Has `.values` (underlying NumPy/extension array) and `.index` (row labels).
#
# 2. `pd.DataFrame(data, index=None, columns=None)`:
#    - A 2-Dimensional labeled table made of multiple `Series` sharing one row index.
#    - Commonly created from:
#      * A dictionary of lists: `{"col1": [...], "col2": [...]}`
#      * A list of dictionaries (JSON records): `[{"col1": 1}, {"col1": 2}]`

print("=" * 75)
print("--- 1. SERIES & DATAFRAME CREATION ---")
print("=" * 75)

# Creating a Series with custom index labels:
daily_sales = pd.Series([1200, 1850, 940, 2300], index=["Mon", "Tue", "Wed", "Thu"], name="sales_inr")
print("Series:\n", daily_sales)
print("Series index:", daily_sales.index.tolist(), "| Tue value:", daily_sales["Tue"])

# Creating a DataFrame from a dict of column lists:
employees_df = pd.DataFrame({
    "emp_id": [101, 102, 103, 104, 105],
    "name": ["Wasim", "Arun", "Priya", "Kiran", "Meera"],
    "dept": ["Data Eng", "Analytics", "Data Eng", "Analytics", "Data Eng"],
    "salary": [125000, 95000, 140000, 110000, 130000],
    "join_date": ["2024-01-15", "2024-06-01", "2023-03-10", "2025-02-20", "2024-11-05"],
})
print("\nEmployees DataFrame:\n", employees_df)


# ==============================================================================
# 2. LEVEL 1 (BEGINNER): INSPECTING DATA & FILE I/O
# ==============================================================================
# Essential Inspection Methods & Attributes:
# - `df.head(n=5)` / `df.tail(n=5)` : Preview first/last `n` rows.
# - `df.sample(n, random_state=42)` : Random sample of rows (reproducible with seed).
# - `df.shape`                      : Tuple `(num_rows, num_cols)`.
# - `df.columns` / `df.index`       : Column names and row index labels.
# - `df.dtypes`                     : Data type of each column.
# - `df.info()`                     : Concise schema summary: dtypes, non-null counts, RAM.
# - `df.describe(include="all")`    : Summary stats (count, mean, std, percentiles, top freq).
# - `s.nunique()`                   : Count of distinct non-null values in a Series.
# - `s.value_counts(dropna=False)`  : Frequency table of unique values (great for QA!).
#
# File I/O Methods:
# - `df.to_csv(path, index=False)`  : Write CSV (`index=False` avoids saving `0,1,2...`!).
# - `pd.read_csv(path, ...)`        : Read CSV (`usecols`, `dtype`, `parse_dates`, `na_values`, `chunksize`).
# - `df.to_json(path, orient="records", lines=True)` / `pd.read_json(..., lines=True)`:
#   JSON Lines (NDJSON) format widely used in data engineering pipelines!

print("\n" + "=" * 75)
print("--- 2. INSPECTING DATAFRAMES & CSV/JSON I/O ---")
print("=" * 75)

print("Shape:", employees_df.shape, "| Columns:", employees_df.columns.tolist())
print("\nHead(3):\n", employees_df.head(3))
print("\nDepartment value_counts():\n", employees_df["dept"].value_counts())
print("\nDescribe numeric columns:\n", employees_df.describe().round(2))

with tempfile.TemporaryDirectory() as tmp_dir:
    csv_path = os.path.join(tmp_dir, "employees.csv")
    employees_df.to_csv(csv_path, index=False)
    reloaded = pd.read_csv(csv_path, parse_dates=["join_date"])
    print("\nReloaded CSV dtypes:\n", reloaded.dtypes)


# ==============================================================================
# 3. LEVEL 2 (CORE): SELECTING & FILTERING — `.loc` VS `.iloc`
# ==============================================================================
# Selection Methods Explained:
# 1. Column Access:
#    - `df["col"]`          -> Returns a 1D `Series`.
#    - `df[["c1", "c2"]]`   -> Returns a 2D `DataFrame` (note the double brackets!).
#
# 2. `.loc[row_labels, col_labels]` (LABEL-BASED):
#    - Matches exact index labels / column names (or boolean masks!).
#    - ⚠️ GOTCHA: Label slices `df.loc[0:2]` INCLUDE the stop label `2`!
#
# 3. `.iloc[row_positions, col_positions]` (INTEGER-POSITION BASED):
#    - Matches 0-based integer positions regardless of index labels.
#    - Follows standard Python slicing: `df.iloc[0:2]` EXCLUDES position `2`!
#
# 4. `.at[row_label, col_label]` / `.iat[row_pos, col_pos]`:
#    - Fast scalar getter/setter for a single cell.
#
# 5. Boolean Filtering & `.query()` / `.isin()` / `.between()`:
#    - Combine boolean conditions with `&` (AND), `|` (OR), `~` (NOT) + parentheses `(...)`.
#    - `s.isin([...])`       -> SQL `IN (...)` filter.
#    - `s.between(low, high)`-> Inclusive range check `low <= s <= high`.
#    - `df.query("dept == 'Data Eng' and salary >= 130000")` -> Clean SQL-like syntax!
#
# ⚠️ AVOID `SettingWithCopyWarning`:
#    Never chain two brackets for assignment (`df[df["a"] > 0]["b"] = 1`).
#    ALWAYS use single-step `.loc[mask, "b"] = 1`!

print("\n" + "=" * 75)
print("--- 3. SELECTION (.loc vs .iloc) & FILTERING ---")
print("=" * 75)

print("First 2 rows via .iloc[0:2, 0:3] (stop exclusive):\n", employees_df.iloc[0:2, 0:3])
print("\nRows 0..2 via .loc[0:2, ['name', 'salary']] (stop INCLUSIVE!):\n", employees_df.loc[0:2, ["name", "salary"]])

# Boolean filtering + query():
high_de = employees_df[(employees_df["dept"] == "Data Eng") & (employees_df["salary"] >= 130000)]
print("\nHigh-paid Data Engineers (boolean mask):\n", high_de[["name", "salary"]])
print("\nSame filter via .query():\n", employees_df.query("dept == 'Data Eng' and salary >= 130000")[["name", "salary"]])
print("\nSalary between 100k and 130k:\n", employees_df[employees_df["salary"].between(100000, 130000)][["name", "salary"]])


# ==============================================================================
# 4. LEVEL 2 (CORE): DATA CLEANING, MISSING VALUES & `.str` ACCESSOR
# ==============================================================================
# Essential Cleaning Methods:
# - `.isna()` / `.notna()`             : Returns boolean mask of null / non-null cells.
# - `.dropna(subset=[...], how="any")` : Drops rows missing any (or all) specified columns.
# - `.fillna(value)`                   : Replaces nulls with a scalar, dict per column, or `ffill()`/`bfill()`.
# - `.duplicated(subset=[...])`        : Marks duplicate rows (`True` on repeats).
# - `.drop_duplicates(subset=[...], keep="first")` : Removes duplicate records.
# - `pd.to_numeric(s, errors="coerce")`: Safely converts strings to numbers; invalid text becomes `NaN`!
# - `pd.to_datetime(s, errors="coerce")`: Parses date strings; bad dates become `NaT`!
# - `.str` Vectorized String Methods   : `.str.strip()`, `.str.title()`, `.str.contains()`, `.str.extract()`.
# - `.assign(new_col=...)`             : Adds/updates columns cleanly, returning a new DataFrame for chaining.
# - `.rename(columns={...})`           : Renames columns cleanly.
# - `.drop(columns=[...])`             : Removes unwanted columns.

print("\n" + "=" * 75)
print("--- 4. DATA CLEANING, NULLS, TYPES & .str ACCESSOR ---")
print("=" * 75)

dirty_df = pd.DataFrame({
    "order_id": ["ORD-1", "ORD-2", "ORD-2", "ORD-3", "ORD-4"],
    "customer": ["  wasim akthar ", "ARUN KUMAR", "ARUN KUMAR", None, "  priya  "],
    "amount": ["1200.50", "invalid", "invalid", "450.00", None],
    "region": ["South", "North", "North", "West", np.nan],
})

clean_df = (
    dirty_df
    .drop_duplicates(subset=["order_id"], keep="first")
    .assign(
        customer=lambda d: d["customer"].fillna("Unknown").str.strip().str.title(),
        amount=lambda d: pd.to_numeric(d["amount"], errors="coerce"),
        region=lambda d: d["region"].fillna("UNASSIGNED"),
        order_num=lambda d: d["order_id"].str.extract(r"ORD-(\d+)").astype(int),
    )
)
# Median imputation for coerced NaN amounts:
clean_df["amount"] = clean_df["amount"].fillna(clean_df["amount"].median())
print("Cleaned DataFrame:\n", clean_df)


# ==============================================================================
# 5. LEVEL 3 (INTERMEDIATE): SORTING, GROUPBY & TRANSFORM (WINDOW EQUIVALENT)
# ==============================================================================
# Methods explained:
# - `.sort_values(by=[...], ascending=[...])` : Sort rows by one or more columns.
# - `.nlargest(n, col)` / `.nsmallest(n, col)`: Faster than full sort for Top-N queries!
# - `.groupby(by=[...], as_index=False)`      : Split-Apply-Combine aggregation (like SQL `GROUP BY`).
#   * Named Aggregation: `.agg(out_col=("src_col", "agg_func"))` gives clean flat column names!
# - `.groupby(...)[col].transform("sum")`     : Broadcasts group result BACK onto every original row!
#   (Exact Pandas equivalent of SQL `SUM(col) OVER (PARTITION BY group)`!)

print("\n" + "=" * 75)
print("--- 5. SORTING, GROUPBY & WINDOW-STYLE TRANSFORM ---")
print("=" * 75)

print("Top 2 highest-paid (nlargest):\n", employees_df.nlargest(2, "salary")[["name", "dept", "salary"]])

dept_summary = (
    employees_df
    .groupby("dept", as_index=False)
    .agg(
        headcount=("emp_id", "count"),
        avg_salary=("salary", "mean"),
        max_salary=("salary", "max"),
    )
)
print("\nDepartment Summary (Named Aggregations):\n", dept_summary)

# Window-style calculation with transform() + rank():
emp_enriched = employees_df.assign(
    dept_avg_sal=lambda d: d.groupby("dept")["salary"].transform("mean"),
    pct_of_dept=lambda d: (d["salary"] / d.groupby("dept")["salary"].transform("sum") * 100).round(1),
    dept_rank=lambda d: d.groupby("dept")["salary"].rank(method="dense", ascending=False).astype(int),
)
print("\nEnriched with Window Metrics (transform + rank):\n", emp_enriched[["name", "dept", "salary", "dept_avg_sal", "pct_of_dept", "dept_rank"]])


# ==============================================================================
# 6. LEVEL 3 (INTERMEDIATE): MERGE (JOINS), CONCAT & RESHAPING
# ==============================================================================
# Combining & Reshaping Methods:
# - `pd.merge(left, right, on=..., how="inner", indicator=False, validate=None)`:
#   * `how`: `"inner"`, `"left"`, `"right"`, `"outer"`, `"cross"`.
#   * `validate="many_to_one"`: Guardrail that crashes if right table has unexpected duplicate keys!
#   * `indicator=True`: Adds `_merge` column (`left_only`, `right_only`, `both`) to audit orphans!
# - `pd.concat([df1, df2], axis=0, ignore_index=True)`: Stacks rows (`UNION ALL`).
# - `df.pivot_table(index=..., columns=..., values=..., aggfunc="sum", fill_value=0)`:
#   Long-to-wide cross-tabulation summary.
# - `pd.melt(df, id_vars=[...], var_name=..., value_name=...)`:
#   Wide-to-long unpivoting (turning month columns into rows).
# - `df.explode("list_col")`: Turns a column of Python lists into one row per list element!

print("\n" + "=" * 75)
print("--- 6. MERGE (SQL JOINS), CONCAT, PIVOT, MELT & EXPLODE ---")
print("=" * 75)

customers = pd.DataFrame({"cust_id": [1, 2, 3], "cust_name": ["Wasim", "Arun", "Priya"]})
orders = pd.DataFrame({"order_id": [501, 502, 503], "cust_id": [1, 1, 99], "amount": [300, 450, 200]})

merged = pd.merge(orders, customers, on="cust_id", how="left", indicator=True)
print("Left Merge with orphan indicator:\n", merged)

# Pivot table & Melt round-trip:
sales_long = pd.DataFrame({
    "region": ["North", "North", "South", "South"],
    "quarter": ["Q1", "Q2", "Q1", "Q2"],
    "revenue": [100, 150, 200, 250],
})
pivoted = sales_long.pivot_table(index="region", columns="quarter", values="revenue", aggfunc="sum", fill_value=0).reset_index()
print("\nPivoted (Long -> Wide):\n", pivoted)
unpivoted = pd.melt(pivoted, id_vars=["region"], var_name="quarter", value_name="revenue")
print("\nMelted (Wide -> Long):\n", unpivoted)

# Exploding nested JSON tag lists:
tagged_orders = pd.DataFrame({"order_id": [1, 2], "tags": [["express", "fragile"], ["gift"]]})
print("\nExploded tags:\n", tagged_orders.explode("tags", ignore_index=True))


# ==============================================================================
# 7. LEVEL 4 (ADVANCED): TIME SERIES, ROLLING WINDOWS & PERFORMANCE
# ==============================================================================
# Time Series & Window Methods:
# - `.dt` accessor     : `.dt.year`, `.dt.month`, `.dt.day_name()`, `.dt.to_period("M")`.
# - `.shift(periods=1)`: Brings previous row's value forward (SQL `LAG()`).
# - `.diff()`          : Difference from previous row (`current - prev`).
# - `.rolling(window=N).mean()`: Moving average over last N rows.
# - `.resample("W").sum()`: Time-based bucket aggregation (requires DatetimeIndex or `on=`).
#
# Performance & Memory Methods:
# - `df.memory_usage(deep=True)`: Exact RAM usage including string object overhead.
# - `.astype("category")`: Compresses repeated string columns by 5x–20x!
# - Vectorized `np.select` / `np.where` vs `.apply(axis=1)`:
#   ALWAYS avoid `df.apply(..., axis=1)` on large data (it runs a slow Python loop per row).
# - `.pipe(func)`: Composes reusable functions cleanly in a fluent pipeline.

print("\n" + "=" * 75)
print("--- 7. TIME SERIES, ROLLING WINDOWS, .pipe() & MEMORY ---")
print("=" * 75)

ts_df = pd.DataFrame({
    "date": pd.date_range("2026-12-01", periods=6, freq="D"),
    "revenue": [1000, 1200, 1100, 1500, 1800, 1700],
})
ts_df = ts_df.assign(
    day_name=lambda d: d["date"].dt.day_name(),
    prev_day_rev=lambda d: d["revenue"].shift(1),
    daily_change=lambda d: d["revenue"].diff(),
    rolling_3d_avg=lambda d: d["revenue"].rolling(window=3).mean().round(2),
)
print("Time Series Metrics:\n", ts_df)

# Category dtype RAM optimization demo:
big_strings = pd.Series(["SUCCESS", "FAILED", "PENDING"] * 1000)
big_cats = big_strings.astype("category")
print(f"\nString RAM: {big_strings.memory_usage(deep=True):,} B vs Category RAM: {big_cats.memory_usage(deep=True):,} B")


# ==============================================================================
# 8. LEVEL 4 (ADVANCED): END-TO-END PRODUCTION ETL PIPELINE
# ==============================================================================
print("\n" + "=" * 75)
print("--- 8. PRODUCTION E-COMMERCE ETL PIPELINE ---")
print("=" * 75)

raw_customers = pd.DataFrame({
    "customer_id": [1, 2, 3],
    "name": [" wasim akthar", "arun kumar ", "priya sharma"],
    "city": ["Bangalore", "Chennai", "Mumbai"],
})

raw_txns = pd.DataFrame({
    "txn_id": ["T1", "T2", "T2", "T3", "T4", "T5"],
    "customer_id": [1, 2, 2, 1, 3, 2],
    "amount": ["1500", "800", "800", "bad_data", "3200", "1200"],
    "status": ["SUCCESS", "SUCCESS", "SUCCESS", "SUCCESS", "FAILED", "SUCCESS"],
    "txn_date": ["2026-12-01", "2026-12-02", "2026-12-02", "2026-12-03", "2026-12-04", "2026-12-05"],
})

def standardize_customers(df):
    return df.assign(name=lambda d: d["name"].str.strip().str.title())

def clean_transactions(df):
    return (
        df
        .drop_duplicates(subset=["txn_id"])
        .assign(
            amount=lambda d: pd.to_numeric(d["amount"], errors="coerce"),
            txn_date=lambda d: pd.to_datetime(d["txn_date"]),
        )
        .query("status == 'SUCCESS'")
        .dropna(subset=["amount"])
    )

clean_cust = raw_customers.pipe(standardize_customers)
clean_txn = raw_txns.pipe(clean_transactions)

silver_orders = pd.merge(clean_txn, clean_cust, on="customer_id", how="left", validate="many_to_one")
gold_customer_ltv = (
    silver_orders
    .groupby(["customer_id", "name", "city"], as_index=False)
    .agg(total_spend=("amount", "sum"), order_count=("txn_id", "count"))
    .assign(spend_rank=lambda d: d["total_spend"].rank(method="dense", ascending=False).astype(int))
    .sort_values("spend_rank")
)
print("Gold Customer LTV Summary:\n", gold_customer_ltv)


# ==============================================================================
# 💡 SUMMARY & INTERVIEW CHEAT SHEET
# ==============================================================================
# 1. `.loc` vs `.iloc`: `.loc` uses labels and INCLUDES stop; `.iloc` uses integer
#    positions and EXCLUDES stop.
# 2. Assignment Safety: Always mutate via `.loc[mask, col] = val` to avoid `SettingWithCopyWarning`.
# 3. Joins: Use `pd.merge(..., validate="many_to_one")` to catch unexpected join fan-outs!
# 4. Group Windowing: `.groupby(...)[col].transform(...)` keeps original row count (SQL `OVER()`).
# 5. String & Date Safety: Use `pd.to_numeric(..., errors="coerce")` and `.str` / `.dt` accessors.
# 6. Performance: Prefer vectorized `np.where` / `np.select` and `category` dtype over `.apply(axis=1)`.
