"""
=====================================================================
     PROJECT 6 - MOVIE TICKET BOOKING SYSTEM
=====================================================================

Name        : J. Wasim Akthar
Date        : 19/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
"""

import os

seats = [
    ["A", "A", "B"],
    ["A", "B", "A"],
    ["B", "A", "A"],
]


# ====================================================================
# Q1. Create a seat arrangement using a 2D list.
# ====================================================================

# ---- Write your answer below ----
print(seats)

# ---- Output ----
# [['A', 'A', 'B'], ['A', 'B', 'A'], ['B', 'A', 'A']]


# ====================================================================
# Q2. Allow customers to book available seats.
# Q3. Prevent booking an already occupied seat.
# ====================================================================

# ---- Write your answer below ----
def book_seat(seat_list, row, seat):
    if seat_list[row][seat] == "A":
        seat_list[row][seat] = "B"
        return True
    return False


print("Booking Seat: Row 1, Seat 2")
print("Booking Status:",
      "Successful" if book_seat(seats, 0, 1) else "Seat Already Booked")

# ---- Output ----
# Booking Seat: Row 1, Seat 2
# Booking Status: Successful


# ====================================================================
# Q4. Cancel a booking using booking ID.
# ====================================================================

# ---- Write your answer below ----
cancelled_bookings = []


def cancel_booking(seat_list, row, seat, booking_id):
    if seat_list[row][seat] == "B":
        seat_list[row][seat] = "A"
        cancelled_bookings.append(booking_id)
        return True
    return False


print(cancel_booking(seats, 0, 1, "B101"))
print(cancelled_bookings)

# ---- Output ----
# True
# ['B101']


# ====================================================================
# Q5. Count available and occupied seats.
# ====================================================================

# ---- Write your answer below ----
available = 0
occupied = 0
for row in seats:
    for seat in row:
        if seat == "A":
            available += 1
        else:
            occupied += 1
print("Available Seats:", available)
print("Booked Seats:", occupied)

# ---- Output ----
# Available Seats: 6
# Booked Seats: 3


# ====================================================================
# Q6. Find consecutive available seats.
# ====================================================================

# ---- Write your answer below ----
consecutive_seats = []
for row_index, row in enumerate(seats):
    start = None
    for seat_index, seat in enumerate(row):
        if seat == "A" and start is None:
            start = seat_index
        elif seat == "B" and start is not None:
            if seat_index - start >= 2:
                consecutive_seats.append((row_index + 1, start + 1))
            start = None
    if start is not None and len(row) - start >= 2:
        consecutive_seats.append((row_index + 1, start + 1))
print("Consecutive Available Seats:", consecutive_seats)

# ---- Output ----
# Consecutive Available Seats: [(1, 1), (3, 2)]


# ====================================================================
# Q7. Implement a stack to maintain recently cancelled bookings.
# ====================================================================

# ---- Write your answer below ----
cancellation_stack = []


def cancel_and_store(booking_id):
    cancellation_stack.append(booking_id)


def restore_last_cancellation():
    if cancellation_stack:
        return cancellation_stack.pop()
    return None


cancel_and_store("B101")
cancel_and_store("B102")
print(restore_last_cancellation())

# ---- Output ----
# B102


# ====================================================================
# Q8. Store booking details using file handling.
# ====================================================================

# ---- Write your answer below ----
booking_path = os.path.join(os.path.dirname(__file__), "booking_details.txt")
with open(booking_path, "w") as file:
    file.write("Booking ID: B101\n")
    file.write("Seat: Row 1, Seat 2\n")
    file.write("Status: Successful\n")

with open(booking_path, "r") as file:
    print(file.read())

# ---- Output ----
# Booking ID: B101
# Seat: Row 1, Seat 2
# Status: Successful
