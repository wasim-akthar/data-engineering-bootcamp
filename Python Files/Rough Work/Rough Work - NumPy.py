# ==============================================================================
# ROUGH WORK: NUMPY PRACTICE DRILLS
# ==============================================================================

import numpy as np

# 1. ARRAY CREATION & RESHAPING
print("--- 1. CREATION & RESHAPING ---")
arr = np.arange(1, 13)
mat = arr.reshape(3, 4)
flatten = mat.flatten()
print("3x4 Matrix:\n", mat)
print("Shape:", mat.shape, "| Dtype:", mat.dtype, "| Total bytes:", mat.nbytes)
print("Flatten:", flatten)


# 2. VIEW VS COPY DRILL
print("\n--- 2. VIEW VS COPY ---")
original = np.array([10, 20, 30, 40, 50])
view_slice = original[1:3]
view_slice[0] = 777
print("Original modified via view:", original)

copy_slice = original[1:3].copy()
copy_slice[0] = 111
print("Original safe after .copy():", original)


# 3. BOOLEAN MASKING & np.where
print("\n--- 3. BOOLEAN MASKING & np.where ---")
txns = np.array([150, -20, 4200, 0, 890, -5, 3100])
valid_txns = txns[txns > 0]
tiers = np.where(valid_txns >= 1000, "HIGH", "REGULAR")
print("Valid positive txns:", valid_txns)
print("Assigned tiers     :", tiers)


# 4. AXIS AGGREGATIONS (2D MATRIX)
print("\n--- 4. AXIS AGGREGATIONS ---")
# 3 Days x 4 Warehouses shipment counts
shipments = np.array([
    [120, 150, 90, 200],
    [130, 140, 110, 220],
    [125, 160, 95, 210],
])
print("Total per warehouse (axis=0):", shipments.sum(axis=0))
print("Daily average       (axis=1):", np.round(shipments.mean(axis=1), 2))


# 5. BROADCASTING & TOP-K WITH argsort
print("\n--- 5. BROADCASTING & ARGSORT ---")
prices = np.array([500.0, 1200.0, 350.0, 2400.0])
tax_multiplier = 1.18
final_prices = prices * tax_multiplier
top_2_idx = np.argsort(final_prices)[-2:][::-1]
print("Final prices with 18% GST:", final_prices)
print("Top 2 highest prices     :", final_prices[top_2_idx])


# 6. NaN CLEANING DRILL
print("\n--- 6. NaN CLEANING ---")
metrics = np.array([12.0, np.nan, 18.0, 24.0, np.nan])
avg_valid = np.nanmean(metrics)
imputed = np.where(np.isnan(metrics), avg_valid, metrics)
print("Imputed metrics:", imputed)