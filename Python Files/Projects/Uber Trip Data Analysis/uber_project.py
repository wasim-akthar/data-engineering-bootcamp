"""
=====================================================================
     UBER TRIP DATA ANALYSIS - PANDAS PROJECT
=====================================================================

Name        : J. Wasim Akthar
Date        : 19/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
  3. Keep the answers inside this file so it can be submitted as is.
"""

import os

import pandas as pd


data = {
    "trip_id": [
        101, 102, 103, 104, 105, 106, 107, 108, 109, 110,
        111, 112, 113, 114, 115
    ],
    "customer_name": [
        "Arun", "Priya", "Rahul", "Divya", "Kiran",
        "Meena", "Vijay", "Anu", "Ravi", "Sneha",
        "Karthik", "Swetha", "Manoj", "Deepa", "Ajay"
    ],
    "driver_name": [
        "Ravi", "Kumar", "Suresh", "Mani", "Ravi",
        "Kumar", "Suresh", "Mani", "Ravi", "Kumar",
        "Suresh", "Mani", "Ravi", "Kumar", "Suresh"
    ],
    "pickup_location": [
        "Chennai", "Tambaram", "Velachery", "OMR", "Adyar",
        "Guindy", "Anna Nagar", "Porur", "T Nagar", "Chennai",
        "Velachery", "Tambaram", "OMR", "Adyar", "Guindy"
    ],
    "drop_location": [
        "OMR", "Guindy", "Adyar", "Velachery", "T Nagar",
        "Chennai", "Tambaram", "Guindy", "OMR", "Adyar",
        "Chennai", "Porur", "Guindy", "T Nagar", "OMR"
    ],
    "distance_km": [
        5, 12, 8, 15, 6, 10, 18, 7, 9, 14,
        11, 4, 16, 13, 20
    ],
    "fare": [
        120, 250, 180, 350, 150, 220, 400, 160, 200, 320,
        280, 100, 380, 300, 450
    ],
    "payment_mode": [
        "UPI", "Cash", "Card", "UPI", "Cash",
        "Card", "UPI", "Cash", "UPI", "Card",
        "UPI", "Cash", "Card", "UPI", "Cash"
    ],
    "trip_status": [
        "Completed", "Completed", "Completed", "Cancelled",
        "Completed", "Completed", "Completed", "Cancelled",
        "Completed", "Completed", "Completed", "Cancelled",
        "Completed", "Completed", "Completed"
    ]
}

df = pd.DataFrame(data)


######################################################################
#  SECTION A - BASIC DATA UNDERSTANDING
######################################################################


# ====================================================================
# Q1. Display the complete dataset.
# ====================================================================

# ---- Write your answer below ----
print(df)

# ---- Output ----
# Complete DataFrame with 15 rows and 9 columns.


# ====================================================================
# Q2. Display the first five records.
# ====================================================================

# ---- Write your answer below ----
print(df.head())

# ---- Output ----
# trip_id 101 to 105


# ====================================================================
# Q3. Display the last five records.
# ====================================================================

# ---- Write your answer below ----
print(df.tail())

# ---- Output ----
# trip_id 111 to 115


# ====================================================================
# Q4. Find the total number of rows and columns.
# ====================================================================

# ---- Write your answer below ----
print(df.shape)

# ---- Output ----
# (15, 9)


# ====================================================================
# Q5. Display all column names.
# ====================================================================

# ---- Write your answer below ----
print(df.columns)

# ---- Output ----
# Index(['trip_id', 'customer_name', 'driver_name', 'pickup_location',
#        'drop_location', 'distance_km', 'fare', 'payment_mode',
#        'trip_status'], dtype='str')


# ====================================================================
# Q6. Display the data types of all columns.
# ====================================================================

# ---- Write your answer below ----
print(df.dtypes)

# ---- Output ----
# trip_id: int64
# distance_km: int64
# fare: int64
# Other columns: str

# ====================================================================
# Q7. Display the dataset information using info().
# ====================================================================

# ---- Write your answer below ----
df.info()

# ---- Output ----
# RangeIndex: 15 entries
# Data columns: 9
# 6 str columns and 3 numeric columns (trip_id, distance_km, fare)
# Memory usage: 1.2 KB

# ====================================================================
# Q8. Display statistical information using describe().
# ====================================================================

# ---- Write your answer below ----
print(df.describe())

# ---- Output ----
# trip_id count=15, mean=108.0
# distance_km mean=11.2, min=4, max=20
# fare mean=257.333333, min=100, max=450

# ====================================================================
# Q9. Find the total number of elements in the dataset.
# ====================================================================

# ---- Write your answer below ----
print(df.size)

# ---- Output ----
# 135


# ====================================================================
# Q10. Display the first three records.
# ====================================================================

# ---- Write your answer below ----
print(df.head(3))

# ---- Output ----
# trip_id 101 to 103


######################################################################
#  SECTION B - SELECTING DATA
######################################################################


# ====================================================================
# Q11. Display only customer names.
# ====================================================================

# ---- Write your answer below ----
print(df["customer_name"])

# ---- Output ----
# Arun, Priya, Rahul, Divya, Kiran, Meena, Vijay, Anu, Ravi,
# Sneha, Karthik, Swetha, Manoj, Deepa, Ajay


# ====================================================================
# Q12. Display only driver names.
# ====================================================================

# ---- Write your answer below ----
print(df["driver_name"])

# ---- Output ----
# Ravi, Kumar, Suresh, Mani, Ravi, Kumar, Suresh, Mani, Ravi,
# Kumar, Suresh, Mani, Ravi, Kumar, Suresh


# ====================================================================
# Q13. Display customer names and fare.
# ====================================================================

# ---- Write your answer below ----
print(df[["customer_name", "fare"]])

# ---- Output ----
# Arun 120, Priya 250, Rahul 180, Divya 350, Kiran 150, and so on.


# ====================================================================
# Q14. Display trip ID and distance.
# ====================================================================

# ---- Write your answer below ----
print(df[["trip_id", "distance_km"]])

# ---- Output ----
# Trip IDs 101-115 with distances 5, 12, 8, 15, 6, 10, 18, 7,
# 9, 14, 11, 4, 16, 13, 20


# ====================================================================
# Q15. Display pickup and drop locations.
# ====================================================================

# ---- Write your answer below ----
print(df[["pickup_location", "drop_location"]])

# ---- Output ----
# Pickup locations and corresponding drop locations for 15 trips.


# ====================================================================
# Q16. Display the first five rows using iloc.
# ====================================================================

# ---- Write your answer below ----
print(df.iloc[:5])

# ---- Output ----
# trip_id 101, 102, 103, 104, 105


# ====================================================================
# Q17. Display the third row using iloc.
# ====================================================================

# ---- Write your answer below ----
print(df.iloc[2])

# ---- Output ----
# trip_id 103, customer Rahul, driver Suresh, 8 km, fare 180,
# payment Card, status Completed


# ====================================================================
# Q18. Display customer name and payment mode.
# ====================================================================

# ---- Write your answer below ----
print(df[["customer_name", "payment_mode"]])

# ---- Output ----
# Customer name and payment mode for all 15 trips.


######################################################################
#  SECTION C - FILTERING DATA
######################################################################


# ====================================================================
# Q19. Find trips where fare is greater than 250.
# ====================================================================

# ---- Write your answer below ----
print(df[df["fare"] > 250])

# ---- Output ----
# Trip IDs: 104, 107, 110, 111, 113, 114, 115


# ====================================================================
# Q20. Find trips where distance is greater than 10 km.
# ====================================================================

# ---- Write your answer below ----
print(df[df["distance_km"] > 10])

# ---- Output ----
# Trip IDs: 102, 104, 107, 110, 111, 113, 114, 115


# ====================================================================
# Q21. Display only completed trips.
# ====================================================================

# ---- Write your answer below ----
print(df[df["trip_status"] == "Completed"])

# ---- Output ----
# Trip IDs: 101, 102, 103, 105, 106, 107, 109, 110, 111, 113, 114, 115


# ====================================================================
# Q22. Display only cancelled trips.
# ====================================================================

# ---- Write your answer below ----
print(df[df["trip_status"] == "Cancelled"])

# ---- Output ----
# Trip IDs: 104, 108, 112


# ====================================================================
# Q23. Find trips where payment mode is UPI.
# ====================================================================

# ---- Write your answer below ----
print(df[df["payment_mode"] == "UPI"])

# ---- Output ----
# Trip IDs: 101, 104, 107, 109, 111, 114


# ====================================================================
# Q24. Find trips where payment mode is Cash.
# ====================================================================

# ---- Write your answer below ----
print(df[df["payment_mode"] == "Cash"])

# ---- Output ----
# Trip IDs: 102, 105, 108, 112, 115


# ====================================================================
# Q25. Find trips where fare is between 150 and 300.
# ====================================================================

# ---- Write your answer below ----
print(df[df["fare"].between(150, 300)])

# ---- Output ----
# Trip IDs: 102, 103, 105, 106, 108, 109, 111, 114


# ====================================================================
# Q26. Find trips where distance is less than 10 km.
# ====================================================================

# ---- Write your answer below ----
print(df[df["distance_km"] < 10])

# ---- Output ----
# Trip IDs: 101, 103, 105, 108, 109, 112


# ====================================================================
# Q27. Find completed trips where fare is greater than 200.
# ====================================================================

# ---- Write your answer below ----
print(df[(df["trip_status"] == "Completed") & (df["fare"] > 200)])

# ---- Output ----
# Trip IDs: 102, 106, 107, 110, 111, 113, 114, 115


# ====================================================================
# Q28. Find trips starting from Chennai.
# ====================================================================

# ---- Write your answer below ----
print(df[df["pickup_location"] == "Chennai"])

# ---- Output ----
# Trip IDs 101 and 110


# ====================================================================
# Q29. Find trips ending at OMR.
# ====================================================================

# ---- Write your answer below ----
print(df[df["drop_location"] == "OMR"])

# ---- Output ----
# Trip IDs 101, 109 and 115


# ====================================================================
# Q30. Find trips where distance is greater than 10 km and fare is
# greater than 300.
# ====================================================================

# ---- Write your answer below ----
print(df[(df["distance_km"] > 10) & (df["fare"] > 300)])

# ---- Output ----
# Trip IDs: 104, 107, 110, 113, 115


######################################################################
#  SECTION D - DATA ANALYSIS
######################################################################


# ====================================================================
# Q31. Calculate the total fare.
# ====================================================================

# ---- Write your answer below ----
print(df["fare"].sum())

# ---- Output ----
# 3860


# ====================================================================
# Q32. Calculate the average fare.
# ====================================================================

# ---- Write your answer below ----
print(df["fare"].mean())

# ---- Output ----
# 257.3333333333333


# ====================================================================
# Q33. Find the maximum fare.
# ====================================================================

# ---- Write your answer below ----
print(df["fare"].max())

# ---- Output ----
# 450


# ====================================================================
# Q34. Find the minimum fare.
# ====================================================================

# ---- Write your answer below ----
print(df["fare"].min())

# ---- Output ----
# 100


# ====================================================================
# Q35. Calculate the total trip distance.
# ====================================================================

# ---- Write your answer below ----
print(df["distance_km"].sum())

# ---- Output ----
# 168


# ====================================================================
# Q36. Find the average trip distance.
# ====================================================================

# ---- Write your answer below ----
print(df["distance_km"].mean())

# ---- Output ----
# 11.2


# ====================================================================
# Q37. Count the total completed trips.
# ====================================================================

# ---- Write your answer below ----
print(df[df["trip_status"] == "Completed"].shape[0])

# ---- Output ----
# 12


# ====================================================================
# Q38. Count the total cancelled trips.
# ====================================================================

# ---- Write your answer below ----
print(df[df["trip_status"] == "Cancelled"].shape[0])

# ---- Output ----
# 3


# ====================================================================
# Q39. Find the highest-distance trip.
# ====================================================================

# ---- Write your answer below ----
print(df.loc[df["distance_km"].idxmax()])

# ---- Output ----
# Trip ID 115 with distance 20 km


# ====================================================================
# Q40. Find the lowest-distance trip.
# ====================================================================

# ---- Write your answer below ----
print(df.loc[df["distance_km"].idxmin()])

# ---- Output ----
# Trip ID 112 with distance 4 km


######################################################################
#  SECTION E - SORTING AND GROUPING
######################################################################


# ====================================================================
# Q41. Sort trips by fare in ascending order.
# ====================================================================

# ---- Write your answer below ----
print(df.sort_values("fare", ascending=True))

# ---- Output ----
# Lowest fare: trip ID 112 (100)
# Highest fare: trip ID 115 (450)


# ====================================================================
# Q42. Sort trips by fare in descending order.
# ====================================================================

# ---- Write your answer below ----
print(df.sort_values("fare", ascending=False))

# ---- Output ----
# Highest fare: trip ID 115 (450)
# Lowest fare: trip ID 112 (100)


# ====================================================================
# Q43. Sort trips by distance in descending order.
# ====================================================================

# ---- Write your answer below ----
print(df.sort_values("distance_km", ascending=False))

# ---- Output ----
# Longest: trip ID 115 (20 km)
# Shortest: trip ID 112 (4 km)


# ====================================================================
# Q44. Group trips based on payment mode.
# ====================================================================

# ---- Write your answer below ----
payment_groups = df.groupby("payment_mode")
for payment_mode, group in payment_groups:
    print(payment_mode)
    print(group)

# ---- Output ----
# Card: 4 trips
# Cash: 5 trips
# UPI: 6 trips


# ====================================================================
# Q45. Calculate the average fare for each payment mode.
# ====================================================================

# ---- Write your answer below ----
print(df.groupby("payment_mode")["fare"].mean())

# ---- Output ----
# Card: 275.0; Cash: 222.0; UPI: 275.0


# ====================================================================
# Q46. Calculate total fare for each payment mode.
# ====================================================================

# ---- Write your answer below ----
print(df.groupby("payment_mode")["fare"].sum())

# ---- Output ----
# Card: 1100; Cash: 1110; UPI: 1650


# ====================================================================
# Q47. Count the trips based on trip status.
# ====================================================================

# ---- Write your answer below ----
print(df["trip_status"].value_counts())

# ---- Output ----
# Completed: 12; Cancelled: 3


# ====================================================================
# Q48. Find the total trips handled by each driver.
# ====================================================================

# ---- Write your answer below ----
print(df["driver_name"].value_counts())

# ---- Output ----
# Ravi: 4; Kumar: 4; Suresh: 4; Mani: 3


# ====================================================================
# Q49. Find the average distance travelled for each driver.
# ====================================================================

# ---- Write your answer below ----
print(df.groupby("driver_name")["distance_km"].mean())

# ---- Output ----
# Kumar: 12.25; Mani: 8.6667; Ravi: 9.0; Suresh: 14.25


# ====================================================================
# Q50. Find the most frequently used payment mode.
# ====================================================================

# ---- Write your answer below ----
print(df["payment_mode"].mode().tolist())

# ---- Output ----
# ['UPI']


######################################################################
#  SECTION F - DATA MODIFICATION
######################################################################


# ====================================================================
# Q51. Add a new column named fare_per_km.
# ====================================================================

# ---- Write your answer below ----
df["fare_per_km"] = df["fare"] / df["distance_km"]
print(df[["fare", "distance_km", "fare_per_km"]])

# ---- Output ----
# Column added; first value 24.0 and trip 115 value 22.5


# ====================================================================
# Q52. Calculate fare per kilometre.
# ====================================================================

# ---- Write your answer below ----
df["fare_per_km"] = (df["fare"] / df["distance_km"]).round(2)
print(df["fare_per_km"])

# ---- Output ----
# 24.0, 20.83, 22.5, 23.33, 25.0, 22.0, 22.22, 22.86,
# 22.22, 22.86, 25.45, 25.0, 23.75, 23.08, 22.5


# ====================================================================
# Q53. Add a new column named trip_category.
# ====================================================================

# ---- Write your answer below ----
df["trip_category"] = pd.cut(
    df["distance_km"],
    bins=[0, 8, 15, float("inf")],
    labels=["Short", "Medium", "Long"]
)
print(df[["trip_id", "distance_km", "trip_category"]])

# ---- Output ----
# trip_category: Short, Medium, Short, Medium, Short, Medium,
# Long, Short, Medium, Medium, Medium, Short, Long, Medium, Long


# ====================================================================
# Q54. Rename the column fare to trip_fare.
# ====================================================================

# ---- Write your answer below ----
df = df.rename(columns={"fare": "trip_fare"})
print(df[["trip_id", "trip_fare"]].head())

# ---- Output ----
# trip_id 101-105 values: 120, 250, 180, 350, 150


# ====================================================================
# Q55. Remove the column customer_name.
# ====================================================================

# ---- Write your answer below ----
df = df.drop(columns=["customer_name"])
print(df.columns)

# ---- Output ----
# Index(['trip_id', 'driver_name', 'pickup_location', 'drop_location',
#        'distance_km', 'trip_fare', 'payment_mode', 'trip_status',
#        'fare_per_km', 'trip_category'], dtype='str')


# ====================================================================
# Q56. Remove duplicate records.
# ====================================================================

# ---- Write your answer below ----
df = df.drop_duplicates()
print(df)

# ---- Output ----
# 15 unique records


# ====================================================================
# Q57. Find missing values in the dataset.
# ====================================================================

# ---- Write your answer below ----
print(df.isna().sum())

# ---- Output ----
# All columns have 0 missing values


# ====================================================================
# Q58. Export the DataFrame into a CSV file named uber_cleaned.csv.
# ====================================================================

# ---- Write your answer below ----
csv_path = os.path.join(os.path.dirname(__file__), "uber_cleaned.csv")
df.to_csv(csv_path, index=False)
print(csv_path)

# ---- Output ----
# C:\Data Engineering Course\data-engineering-bootcamp\Python Files\
# Projects\Uber Trip Data Analysis\uber_cleaned.csv
