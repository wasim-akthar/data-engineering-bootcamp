# ==============================================================================
# ROUGH WORK: PANDAS PRACTICE DRILLS
# ==============================================================================

import numpy as np
import pandas as pd

# 1. SERIES & DATAFRAME CREATION + INSPECTION
print("--- 1. CREATION & INSPECTION ---")
df = pd.DataFrame({
    "order_id": [101, 102, 103, 104, 105],
    "customer": ["  wasim ", "arun", "PRIYA", "wasim", "kiran  "],
    "category": ["Electronics", "Books", "Electronics", "Books", "Electronics"],
    "amount": ["2500", "450", "bad", "700", "1800"],
    "status": ["COMPLETED", "COMPLETED", "COMPLETED", "CANCELLED", "COMPLETED"],
})
print("Shape:", df.shape)
print(df.head(3))


# 2. CLEANING: .str, to_numeric, dropna & fillna
print("\n--- 2. DATA CLEANING ---")
df["customer"] = df["customer"].str.strip().str.title()
df["amount"] = pd.to_numeric(df["amount"], errors="coerce")
df["amount"] = df["amount"].fillna(df["amount"].median())
print(df)


# 3. FILTERING WITH .loc & .query
print("\n--- 3. FILTERING (.loc & .query) ---")
completed_elec = df.loc[(df["status"] == "COMPLETED") & (df["category"] == "Electronics"), ["order_id", "customer", "amount"]]
print("Completed Electronics:\n", completed_elec)
print("Same via .query():\n", df.query("status == 'COMPLETED' and amount >= 1000")[["order_id", "amount"]])


# 4. GROUPBY AGGREGATION & TRANSFORM
print("\n--- 4. GROUPBY & TRANSFORM ---")
cat_summary = df.groupby("category", as_index=False).agg(
    orders=("order_id", "count"),
    total_rev=("amount", "sum"),
    avg_rev=("amount", "mean"),
)
print("Category Summary:\n", cat_summary)

df["cat_total"] = df.groupby("category")["amount"].transform("sum")
df["share_pct"] = (df["amount"] / df["cat_total"] * 100).round(1)
print("\nWith Category Share %:\n", df[["order_id", "category", "amount", "cat_total", "share_pct"]])


# 5. MERGE (LEFT JOIN) & ORPHAN CHECK
print("\n--- 5. MERGE & ORPHAN CHECK ---")
customers_dim = pd.DataFrame({
    "customer": ["Wasim", "Arun", "Priya"],
    "tier": ["Gold", "Silver", "Platinum"],
})
enriched = pd.merge(df, customers_dim, on="customer", how="left", indicator=True)
print(enriched[["order_id", "customer", "tier", "_merge"]])


# 6. TIME SERIES & ROLLING WINDOW
print("\n--- 6. TIME SERIES & ROLLING ---")
ts = pd.DataFrame({
    "date": pd.date_range("2026-12-10", periods=5, freq="D"),
    "sales": [100, 150, 120, 200, 250],
})
ts["prev_sales"] = ts["sales"].shift(1)
ts["rolling_3d"] = ts["sales"].rolling(3).mean().round(2)
print(ts)
