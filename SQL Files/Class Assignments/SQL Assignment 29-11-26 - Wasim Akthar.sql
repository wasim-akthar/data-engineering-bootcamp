
/*
============================================================
RIDE BOOKING & FLEET ANALYTICS
End-to-End SQL Scenario-Based Mini Project â€” 200 QUESTIONS
============================================================

Project contents:
- 7 related tables with primary keys, foreign keys and
  validation constraints
- Sample dataset: 120 customers, 40 drivers, 40 vehicles,
  25 locations, 1,200 trips, plus linked payments and ratings
- 200 scenario-based practice questions

BEFORE YOU START:
1. Run your original ride_booking_project.sql in MySQL
   Workbench (MySQL 8.0 or later). It creates ride_booking_db
   and loads all the data. It starts with DROP DATABASE IF
   EXISTS, so it also works as a reset.
2. Run the validation query at the end of that script and
   confirm that trips contains 1,200 rows.
3. Then use this file for your answers. The sample data is
   not repeated here.

HOW THIS FILE IS ORGANISED:
- PART 1 (Q1 - Q88)   : the original question bank.
- PART 2 (Q89 - Q200) : 112 extra questions, module by module,
                        getting harder as you go.
- Write your answer directly under each question.
- No solutions are included in this file.

DATABASE RELATIONSHIPS:
- customers : one customer can have many trips.
- drivers   : one driver can have many trips.
- vehicles  : one vehicle per driver (training model).
- locations : referenced twice by each trip (pickup and drop).
- trips     : central table; references customer, driver and
              the two locations.
- payments  : zero or one payment record per trip.
- ratings   : zero or one rating record per trip.

COLUMN REFERENCE:
- customers (customer_id, customer_name, age, gender, city,
             join_date)
- drivers   (driver_id, driver_name, experience, city,
             driver_status)
- vehicles  (vehicle_id, driver_id, vehicle_type,
             vehicle_number)
- locations (location_id, city, area)
- trips     (trip_id, customer_id, driver_id,
             pickup_location_id, drop_location_id,
             booking_date, distance, fare, status)
- payments  (payment_id, trip_id, payment_mode,
             payment_status, amount)
- ratings   (rating_id, trip_id, customer_id, driver_id,
             rating, review_date)

VALUES YOU WILL SEE IN THE DATA:
- trips.status           : Completed, Cancelled, Pending
- payments.payment_status: Successful, Failed, Refunded
- payments.payment_mode  : UPI, Card, Cash, Wallet
- vehicles.vehicle_type  : Auto, Bike, Sedan, SUV
- drivers.driver_status  : Active, Inactive

IMPORTANT NOTES:
- Revenue questions distinguish trip fare totals from
  successful payment collections.
- The sample data is synthetic and generated for training.
- Questions that run UPDATE, ALTER, DELETE, TRUNCATE or DROP
  change your data. Practise them on a copy of the database,
  or re-run the original script afterwards to restore it.
- MySQL Workbench safe update mode (error 1175) can block an
  UPDATE or DELETE that does not use a key column in WHERE.
*/

DROP DATABASE IF EXISTS ride_booking_db;
CREATE DATABASE ride_booking_db;
USE ride_booking_db;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_name VARCHAR(80) NOT NULL,
  age INT NOT NULL CHECK (age >= 18),
  gender VARCHAR(10),
  city VARCHAR(50) NOT NULL,
  join_date DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE drivers (
  driver_id INT PRIMARY KEY AUTO_INCREMENT,
  driver_name VARCHAR(80) NOT NULL,
  experience INT NOT NULL CHECK (experience >= 0),
  city VARCHAR(50) NOT NULL,
  driver_status VARCHAR(20) NOT NULL DEFAULT 'Active'
);

CREATE TABLE vehicles (
  vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
  driver_id INT NOT NULL UNIQUE,
  vehicle_type VARCHAR(30) NOT NULL,
  vehicle_number VARCHAR(20) NOT NULL UNIQUE,
  CONSTRAINT fk_vehicle_driver FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);

CREATE TABLE locations (
  location_id INT PRIMARY KEY AUTO_INCREMENT,
  city VARCHAR(50) NOT NULL,
  area VARCHAR(50) NOT NULL,
  UNIQUE KEY uq_city_area (city, area)
);

CREATE TABLE trips (
  trip_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  driver_id INT NOT NULL,
  pickup_location_id INT NOT NULL,
  drop_location_id INT NOT NULL,
  booking_date DATETIME NOT NULL,
  distance DECIMAL(8,2) NOT NULL CHECK (distance > 0),
  fare DECIMAL(10,2) NOT NULL CHECK (fare >= 0),
  status VARCHAR(20) NOT NULL,
  CONSTRAINT fk_trip_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  CONSTRAINT fk_trip_driver FOREIGN KEY (driver_id) REFERENCES drivers(driver_id),
  CONSTRAINT fk_trip_pickup FOREIGN KEY (pickup_location_id) REFERENCES locations(location_id),
  CONSTRAINT fk_trip_drop FOREIGN KEY (drop_location_id) REFERENCES locations(location_id)
);

CREATE TABLE payments (
  payment_id INT PRIMARY KEY AUTO_INCREMENT,
  trip_id INT NOT NULL UNIQUE,
  payment_mode VARCHAR(20) NOT NULL,
  payment_status VARCHAR(20) NOT NULL,
  amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
  CONSTRAINT fk_payment_trip FOREIGN KEY (trip_id) REFERENCES trips(trip_id)
);

CREATE TABLE ratings (
  rating_id INT PRIMARY KEY AUTO_INCREMENT,
  trip_id INT NOT NULL UNIQUE,
  customer_id INT NOT NULL,
  driver_id INT NOT NULL,
  rating DECIMAL(2,1) NOT NULL CHECK (rating BETWEEN 1 AND 5),
  review_date DATE NOT NULL,
  CONSTRAINT fk_rating_trip FOREIGN KEY (trip_id) REFERENCES trips(trip_id),
  CONSTRAINT fk_rating_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  CONSTRAINT fk_rating_driver FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);

INSERT INTO customers (customer_id, customer_name, age, gender, city, join_date) VALUES
(1, 'Nila Menon', 19, 'Other', 'Chennai', '2024-10-08'),
(2, 'Hari Sharma', 32, 'Female', 'Bengaluru', '2026-01-24'),
(3, 'Diya Rao', 61, 'Other', 'Chennai', '2026-07-02'),
(4, 'Arjun Gupta', 23, 'Other', 'Pune', '2025-03-08'),
(5, 'Priya Nair', 19, 'Female', 'Chennai', '2024-08-11'),
(6, 'Manoj Singh', 50, 'Other', 'Bengaluru', '2024-01-28'),
(7, 'Keerthi Reddy', 30, 'Other', 'Pune', '2025-10-27'),
(8, 'Vikram Das', 44, 'Female', 'Pune', '2025-04-04'),
(9, 'Divya Kumar', 35, 'Female', 'Pune', '2026-02-16'),
(10, 'Vijay Patel', 62, 'Male', 'Bengaluru', '2024-12-14'),
(11, 'Lavanya Pillai', 27, 'Female', 'Hyderabad', '2026-02-20'),
(12, 'Kavin Iyer', 24, 'Female', 'Hyderabad', '2025-01-24'),
(13, 'Isha Menon', 40, 'Male', 'Chennai', '2025-09-10'),
(14, 'Akash Sharma', 20, 'Other', 'Hyderabad', '2025-04-15'),
(15, 'Aadhya Rao', 25, 'Male', 'Pune', '2024-03-21'),
(16, 'Rahul Gupta', 36, 'Other', 'Pune', '2025-09-25'),
(17, 'Kavya Nair', 54, 'Female', 'Hyderabad', '2025-12-22'),
(18, 'Pranav Singh', 20, 'Other', 'Chennai', '2024-08-21'),
(19, 'Ananya Reddy', 23, 'Female', 'Hyderabad', '2026-06-06'),
(20, 'Sanjay Das', 42, 'Male', 'Chennai', '2025-04-09'),
(21, 'Sneha Kumar', 28, 'Male', 'Hyderabad', '2024-12-29'),
(22, 'Varun Patel', 60, 'Male', 'Bengaluru', '2025-12-19'),
(23, 'Meera Pillai', 56, 'Other', 'Chennai', '2024-06-24'),
(24, 'Rohan Iyer', 64, 'Female', 'Pune', '2024-06-16'),
(25, 'Sowmya Menon', 42, 'Male', 'Coimbatore', '2026-08-05'),
(26, 'Aarav Sharma', 32, 'Other', 'Pune', '2024-11-28'),
(27, 'Nila Rao', 32, 'Female', 'Chennai', '2026-04-04'),
(28, 'Hari Gupta', 43, 'Male', 'Hyderabad', '2024-03-08'),
(29, 'Diya Nair', 54, 'Other', 'Bengaluru', '2024-11-18'),
(30, 'Arjun Singh', 59, 'Male', 'Bengaluru', '2025-02-09'),
(31, 'Priya Reddy', 27, 'Male', 'Coimbatore', '2024-05-22'),
(32, 'Manoj Das', 65, 'Other', 'Bengaluru', '2025-07-05'),
(33, 'Keerthi Kumar', 65, 'Other', 'Hyderabad', '2025-03-14'),
(34, 'Vikram Patel', 43, 'Male', 'Pune', '2024-08-12'),
(35, 'Divya Pillai', 50, 'Male', 'Bengaluru', '2024-04-03'),
(36, 'Vijay Iyer', 25, 'Female', 'Chennai', '2025-10-04'),
(37, 'Lavanya Menon', 61, 'Male', 'Bengaluru', '2025-09-02'),
(38, 'Kavin Sharma', 42, 'Male', 'Chennai', '2025-09-02'),
(39, 'Isha Rao', 51, 'Male', 'Coimbatore', '2025-07-20'),
(40, 'Akash Gupta', 61, 'Other', 'Chennai', '2024-04-27'),
(41, 'Aadhya Nair', 35, 'Other', 'Pune', '2024-12-14'),
(42, 'Rahul Singh', 36, 'Male', 'Chennai', '2024-06-10'),
(43, 'Kavya Reddy', 18, 'Other', 'Coimbatore', '2026-06-15'),
(44, 'Pranav Das', 50, 'Female', 'Hyderabad', '2025-06-03'),
(45, 'Ananya Kumar', 58, 'Male', 'Chennai', '2026-05-11'),
(46, 'Sanjay Patel', 56, 'Female', 'Pune', '2024-06-05'),
(47, 'Sneha Pillai', 28, 'Other', 'Hyderabad', '2026-03-08'),
(48, 'Varun Iyer', 18, 'Other', 'Pune', '2024-11-27'),
(49, 'Meera Menon', 19, 'Female', 'Coimbatore', '2025-01-06'),
(50, 'Rohan Sharma', 33, 'Female', 'Hyderabad', '2024-09-03'),
(51, 'Sowmya Rao', 23, 'Female', 'Pune', '2026-01-19'),
(52, 'Aarav Gupta', 22, 'Other', 'Coimbatore', '2026-02-23'),
(53, 'Nila Nair', 26, 'Other', 'Bengaluru', '2025-05-01'),
(54, 'Hari Singh', 28, 'Male', 'Pune', '2025-06-24'),
(55, 'Diya Reddy', 45, 'Female', 'Pune', '2025-07-06'),
(56, 'Arjun Das', 63, 'Male', 'Bengaluru', '2025-02-12'),
(57, 'Priya Kumar', 46, 'Other', 'Hyderabad', '2025-04-07'),
(58, 'Manoj Patel', 33, 'Female', 'Chennai', '2024-03-06'),
(59, 'Keerthi Pillai', 19, 'Other', 'Hyderabad', '2025-07-21'),
(60, 'Vikram Iyer', 55, 'Female', 'Bengaluru', '2024-01-08'),
(61, 'Divya Menon', 63, 'Other', 'Chennai', '2024-03-01'),
(62, 'Vijay Sharma', 22, 'Female', 'Bengaluru', '2026-05-30'),
(63, 'Lavanya Rao', 22, 'Other', 'Hyderabad', '2024-08-31'),
(64, 'Kavin Gupta', 60, 'Male', 'Hyderabad', '2024-08-07'),
(65, 'Isha Nair', 26, 'Other', 'Pune', '2026-06-22'),
(66, 'Akash Singh', 54, 'Male', 'Pune', '2024-09-05'),
(67, 'Aadhya Reddy', 44, 'Female', 'Coimbatore', '2024-04-06'),
(68, 'Rahul Das', 60, 'Male', 'Chennai', '2024-12-28'),
(69, 'Kavya Kumar', 44, 'Male', 'Coimbatore', '2026-06-03'),
(70, 'Pranav Patel', 61, 'Other', 'Chennai', '2025-10-23'),
(71, 'Ananya Pillai', 21, 'Male', 'Chennai', '2026-01-15'),
(72, 'Sanjay Iyer', 24, 'Female', 'Hyderabad', '2024-07-15'),
(73, 'Sneha Menon', 52, 'Male', 'Bengaluru', '2024-05-23'),
(74, 'Varun Sharma', 29, 'Male', 'Coimbatore', '2025-04-18'),
(75, 'Meera Rao', 22, 'Male', 'Bengaluru', '2026-04-07'),
(76, 'Rohan Gupta', 24, 'Female', 'Pune', '2025-10-29'),
(77, 'Sowmya Nair', 18, 'Female', 'Pune', '2026-08-06'),
(78, 'Aarav Singh', 28, 'Male', 'Bengaluru', '2025-05-12'),
(79, 'Nila Reddy', 31, 'Male', 'Coimbatore', '2026-07-13'),
(80, 'Hari Das', 28, 'Male', 'Chennai', '2024-01-03'),
(81, 'Diya Kumar', 34, 'Male', 'Coimbatore', '2024-10-19'),
(82, 'Arjun Patel', 62, 'Other', 'Coimbatore', '2026-03-13'),
(83, 'Priya Pillai', 60, 'Other', 'Pune', '2025-05-13'),
(84, 'Manoj Iyer', 30, 'Male', 'Bengaluru', '2024-08-10'),
(85, 'Keerthi Menon', 55, 'Other', 'Chennai', '2025-07-09'),
(86, 'Vikram Sharma', 65, 'Male', 'Chennai', '2024-02-28'),
(87, 'Divya Rao', 55, 'Male', 'Chennai', '2025-05-29'),
(88, 'Vijay Gupta', 28, 'Female', 'Pune', '2025-06-04'),
(89, 'Lavanya Nair', 29, 'Female', 'Chennai', '2025-09-01'),
(90, 'Kavin Singh', 61, 'Female', 'Chennai', '2025-02-17'),
(91, 'Isha Reddy', 54, 'Female', 'Chennai', '2025-08-15'),
(92, 'Akash Das', 20, 'Other', 'Pune', '2024-03-24'),
(93, 'Aadhya Kumar', 60, 'Other', 'Coimbatore', '2025-08-01'),
(94, 'Rahul Patel', 38, 'Male', 'Pune', '2024-07-28'),
(95, 'Kavya Pillai', 33, 'Male', 'Hyderabad', '2025-02-09'),
(96, 'Pranav Iyer', 60, 'Other', 'Bengaluru', '2024-11-03'),
(97, 'Ananya Menon', 38, 'Female', 'Coimbatore', '2024-01-10'),
(98, 'Sanjay Sharma', 57, 'Other', 'Coimbatore', '2024-04-12'),
(99, 'Sneha Rao', 52, 'Female', 'Chennai', '2025-06-02'),
(100, 'Varun Gupta', 26, 'Male', 'Hyderabad', '2026-06-21'),
(101, 'Meera Nair', 33, 'Male', 'Chennai', '2024-10-18'),
(102, 'Rohan Singh', 46, 'Other', 'Bengaluru', '2025-12-21'),
(103, 'Sowmya Reddy', 57, 'Other', 'Hyderabad', '2025-06-25'),
(104, 'Aarav Das', 60, 'Other', 'Chennai', '2024-11-02'),
(105, 'Nila Kumar', 26, 'Male', 'Chennai', '2024-04-28'),
(106, 'Hari Patel', 65, 'Other', 'Chennai', '2024-06-08'),
(107, 'Diya Pillai', 36, 'Other', 'Hyderabad', '2024-08-03'),
(108, 'Arjun Iyer', 31, 'Other', 'Hyderabad', '2025-10-11'),
(109, 'Priya Menon', 50, 'Male', 'Hyderabad', '2024-09-14'),
(110, 'Manoj Sharma', 23, 'Other', 'Chennai', '2025-03-09'),
(111, 'Keerthi Rao', 20, 'Female', 'Hyderabad', '2024-12-07'),
(112, 'Vikram Gupta', 58, 'Male', 'Bengaluru', '2024-06-14'),
(113, 'Divya Nair', 53, 'Other', 'Coimbatore', '2025-03-13'),
(114, 'Vijay Singh', 18, 'Female', 'Pune', '2024-03-18'),
(115, 'Lavanya Reddy', 52, 'Female', 'Bengaluru', '2026-05-04'),
(116, 'Kavin Das', 55, 'Other', 'Hyderabad', '2024-05-31'),
(117, 'Isha Kumar', 26, 'Female', 'Coimbatore', '2024-11-11'),
(118, 'Akash Patel', 20, 'Male', 'Hyderabad', '2024-08-03'),
(119, 'Aadhya Pillai', 60, 'Female', 'Bengaluru', '2024-12-28'),
(120, 'Rahul Iyer', 44, 'Other', 'Pune', '2026-02-06');

INSERT INTO drivers (driver_id, driver_name, experience, city, driver_status) VALUES
(1, 'Ananya Kumar', 8, 'Bengaluru', 'Inactive'),
(2, 'Sanjay Patel', 14, 'Bengaluru', 'Active'),
(3, 'Sneha Pillai', 14, 'Hyderabad', 'Active'),
(4, 'Varun Iyer', 9, 'Bengaluru', 'Active'),
(5, 'Meera Menon', 13, 'Chennai', 'Inactive'),
(6, 'Rohan Sharma', 8, 'Coimbatore', 'Active'),
(7, 'Sowmya Rao', 12, 'Coimbatore', 'Active'),
(8, 'Aarav Gupta', 8, 'Bengaluru', 'Active'),
(9, 'Nila Nair', 13, 'Bengaluru', 'Active'),
(10, 'Hari Singh', 9, 'Chennai', 'Active'),
(11, 'Diya Reddy', 13, 'Pune', 'Active'),
(12, 'Arjun Das', 11, 'Pune', 'Inactive'),
(13, 'Priya Kumar', 9, 'Chennai', 'Active'),
(14, 'Manoj Patel', 2, 'Hyderabad', 'Active'),
(15, 'Keerthi Pillai', 12, 'Coimbatore', 'Active'),
(16, 'Vikram Iyer', 14, 'Hyderabad', 'Active'),
(17, 'Divya Menon', 4, 'Pune', 'Active'),
(18, 'Vijay Sharma', 7, 'Pune', 'Active'),
(19, 'Lavanya Rao', 1, 'Coimbatore', 'Active'),
(20, 'Kavin Gupta', 7, 'Pune', 'Active'),
(21, 'Isha Nair', 11, 'Chennai', 'Active'),
(22, 'Akash Singh', 10, 'Chennai', 'Active'),
(23, 'Aadhya Reddy', 11, 'Coimbatore', 'Active'),
(24, 'Rahul Das', 18, 'Hyderabad', 'Active'),
(25, 'Kavya Kumar', 13, 'Coimbatore', 'Active'),
(26, 'Pranav Patel', 10, 'Bengaluru', 'Active'),
(27, 'Ananya Pillai', 10, 'Chennai', 'Active'),
(28, 'Sanjay Iyer', 11, 'Coimbatore', 'Active'),
(29, 'Sneha Menon', 7, 'Coimbatore', 'Active'),
(30, 'Varun Sharma', 3, 'Bengaluru', 'Active'),
(31, 'Meera Rao', 11, 'Pune', 'Active'),
(32, 'Rohan Gupta', 10, 'Bengaluru', 'Active'),
(33, 'Sowmya Nair', 5, 'Bengaluru', 'Active'),
(34, 'Aarav Singh', 16, 'Bengaluru', 'Active'),
(35, 'Nila Reddy', 15, 'Chennai', 'Active'),
(36, 'Hari Das', 7, 'Pune', 'Active'),
(37, 'Diya Kumar', 16, 'Coimbatore', 'Active'),
(38, 'Arjun Patel', 1, 'Bengaluru', 'Inactive'),
(39, 'Priya Pillai', 14, 'Chennai', 'Active'),
(40, 'Manoj Iyer', 15, 'Pune', 'Active');

INSERT INTO vehicles (vehicle_id, driver_id, vehicle_type, vehicle_number) VALUES
(1, 1, 'Auto', 'TN16BI8478'),
(2, 2, 'Auto', 'TN60CJ9702'),
(3, 3, 'Sedan', 'TN97DK8251'),
(4, 4, 'SUV', 'TN71EL8305'),
(5, 5, 'Auto', 'TN96FM8777'),
(6, 6, 'SUV', 'TN34GN5050'),
(7, 7, 'Sedan', 'TN99HO9540'),
(8, 8, 'SUV', 'TN81IP4919'),
(9, 9, 'Sedan', 'TN57JQ2269'),
(10, 10, 'Sedan', 'TN31KR5451'),
(11, 11, 'Sedan', 'TN41LS9849'),
(12, 12, 'Bike', 'TN18MT3471'),
(13, 13, 'Auto', 'TN50NU3503'),
(14, 14, 'Auto', 'TN09OV7797'),
(15, 15, 'SUV', 'TN43PW9890'),
(16, 16, 'SUV', 'TN54QX2020'),
(17, 17, 'Auto', 'TN54RY7381'),
(18, 18, 'Bike', 'TN98SZ7232'),
(19, 19, 'SUV', 'TN01TA6763'),
(20, 20, 'Sedan', 'TN97UB7389'),
(21, 21, 'SUV', 'TN69VC9947'),
(22, 22, 'Auto', 'TN63WD4595'),
(23, 23, 'Sedan', 'TN56XE8956'),
(24, 24, 'Bike', 'TN50YF6507'),
(25, 25, 'SUV', 'TN93ZG3704'),
(26, 26, 'SUV', 'TN17AH9751'),
(27, 27, 'Bike', 'TN51BI1444'),
(28, 28, 'Bike', 'TN83CJ8022'),
(29, 29, 'Auto', 'TN60DK3977'),
(30, 30, 'Bike', 'TN34EL7211'),
(31, 31, 'Sedan', 'TN28FM8449'),
(32, 32, 'Sedan', 'TN44GN7211'),
(33, 33, 'Sedan', 'TN97HO7906'),
(34, 34, 'Sedan', 'TN11IP8705'),
(35, 35, 'Bike', 'TN96JQ9837'),
(36, 36, 'Bike', 'TN45KR4673'),
(37, 37, 'Bike', 'TN84LS1659'),
(38, 38, 'Bike', 'TN32MT4266'),
(39, 39, 'Bike', 'TN80NU3496'),
(40, 40, 'Auto', 'TN17OV8758');

INSERT INTO locations (location_id, city, area) VALUES
(1, 'Chennai', 'T Nagar'),
(2, 'Chennai', 'Anna Nagar'),
(3, 'Chennai', 'Velachery'),
(4, 'Chennai', 'Adyar'),
(5, 'Chennai', 'Guindy'),
(6, 'Chennai', 'Tambaram'),
(7, 'Bengaluru', 'Whitefield'),
(8, 'Bengaluru', 'Indiranagar'),
(9, 'Bengaluru', 'Jayanagar'),
(10, 'Bengaluru', 'Koramangala'),
(11, 'Bengaluru', 'Electronic City'),
(12, 'Hyderabad', 'Madhapur'),
(13, 'Hyderabad', 'Gachibowli'),
(14, 'Hyderabad', 'Kukatpally'),
(15, 'Hyderabad', 'Banjara Hills'),
(16, 'Hyderabad', 'Miyapur'),
(17, 'Coimbatore', 'Gandhipuram'),
(18, 'Coimbatore', 'RS Puram'),
(19, 'Coimbatore', 'Peelamedu'),
(20, 'Coimbatore', 'Saibaba Colony'),
(21, 'Pune', 'Hinjewadi'),
(22, 'Pune', 'Kothrud'),
(23, 'Pune', 'Viman Nagar'),
(24, 'Pune', 'Hadapsar');

INSERT INTO trips (trip_id, customer_id, driver_id, pickup_location_id, drop_location_id, booking_date, distance, fare, status) VALUES
(1, 86, 8, 22, 24, '2026-05-25 14:02:00', 13.67, 313.43, 'Completed'),
(2, 4, 20, 24, 22, '2026-06-05 21:47:00', 21.21, 515.92, 'Completed'),
(3, 104, 8, 21, 22, '2026-01-24 04:23:00', 13.73, 298.12, 'Completed'),
(4, 47, 30, 10, 8, '2026-06-19 14:00:00', 23.19, 499.68, 'Completed'),
(5, 110, 16, 3, 4, '2025-06-27 19:49:00', 20.46, 459.57, 'Completed'),
(6, 46, 17, 14, 16, '2026-02-09 23:09:00', 33.24, 483.03, 'Completed'),
(7, 58, 2, 3, 2, '2025-10-22 17:25:00', 11.55, 269.2, 'Completed'),
(8, 43, 23, 19, 18, '2025-07-03 07:35:00', 25.58, 453.82, 'Completed'),
(9, 98, 34, 23, 21, '2026-08-30 13:14:00', 8.89, 175.82, 'Completed'),
(10, 71, 19, 10, 7, '2026-09-28 17:52:00', 10.81, 241.82, 'Completed'),
(11, 15, 5, 20, 17, '2026-02-25 10:10:00', 3.01, 91.51, 'Completed'),
(12, 78, 39, 22, 23, '2025-10-05 05:35:00', 16.16, 410.72, 'Completed'),
(13, 98, 14, 9, 7, '2025-04-25 14:46:00', 19.86, 325.62, 'Completed'),
(14, 37, 19, 17, 19, '2025-06-20 05:22:00', 27.83, 592.7, 'Cancelled'),
(15, 120, 13, 17, 19, '2025-06-13 22:49:00', 31.9, 749.23, 'Completed'),
(16, 118, 19, 17, 18, '2026-05-17 17:31:00', 14.8, 275.95, 'Completed'),
(17, 78, 17, 1, 2, '2026-05-07 06:13:00', 20.64, 533.17, 'Cancelled'),
(18, 87, 18, 21, 24, '2025-12-09 20:35:00', 16.15, 297.71, 'Completed'),
(19, 53, 22, 12, 13, '2025-08-29 09:44:00', 17.95, 408.12, 'Completed'),
(20, 33, 21, 4, 5, '2026-08-24 22:38:00', 23.43, 483.72, 'Pending'),
(21, 53, 4, 11, 9, '2026-03-30 15:18:00', 22.34, 521.82, 'Completed'),
(22, 16, 2, 22, 23, '2025-04-26 13:51:00', 1.66, 78.05, 'Completed'),
(23, 60, 8, 10, 9, '2026-01-06 19:10:00', 15.24, 321.12, 'Completed'),
(24, 66, 9, 3, 4, '2025-09-05 17:45:00', 18.36, 451.1, 'Cancelled'),
(25, 39, 38, 24, 21, '2025-11-22 09:58:00', 12.87, 289.68, 'Completed'),
(26, 74, 25, 10, 7, '2025-08-20 22:32:00', 25.04, 594.29, 'Completed'),
(27, 64, 3, 11, 9, '2026-09-26 13:06:00', 29.76, 442.73, 'Completed'),
(28, 10, 31, 14, 15, '2026-04-19 10:43:00', 12.31, 297.34, 'Completed'),
(29, 112, 35, 5, 1, '2025-06-21 04:54:00', 32.33, 824.92, 'Completed'),
(30, 57, 11, 12, 16, '2025-08-25 10:51:00', 11.12, 233.46, 'Cancelled'),
(31, 73, 12, 8, 7, '2026-03-21 01:38:00', 22.15, 379.81, 'Cancelled'),
(32, 19, 15, 19, 18, '2025-07-06 04:09:00', 31.58, 605.27, 'Completed'),
(33, 76, 20, 19, 18, '2026-09-08 18:45:00', 34.98, 827.96, 'Completed'),
(34, 3, 26, 12, 16, '2026-03-18 19:43:00', 29.35, 720.21, 'Completed'),
(35, 33, 9, 6, 1, '2025-08-14 04:59:00', 2.33, 88.16, 'Cancelled'),
(36, 42, 27, 8, 11, '2026-07-27 23:18:00', 34.04, 675.32, 'Completed'),
(37, 104, 19, 12, 15, '2025-02-25 01:57:00', 33.87, 806.04, 'Completed'),
(38, 2, 17, 21, 22, '2025-09-26 15:30:00', 23.93, 505.02, 'Completed'),
(39, 42, 40, 7, 10, '2026-05-26 18:12:00', 15.0, 255.16, 'Completed'),
(40, 18, 25, 19, 20, '2026-06-26 09:18:00', 19.46, 420.68, 'Completed'),
(41, 53, 18, 6, 3, '2025-06-08 11:03:00', 33.33, 792.11, 'Completed'),
(42, 8, 26, 13, 12, '2026-09-10 18:27:00', 4.3, 112.54, 'Cancelled'),
(43, 3, 4, 13, 16, '2026-07-28 07:26:00', 3.52, 124.56, 'Completed'),
(44, 101, 39, 3, 2, '2025-04-05 21:46:00', 28.19, 425.47, 'Completed'),
(45, 42, 2, 9, 7, '2025-04-03 13:15:00', 18.98, 447.59, 'Completed'),
(46, 65, 15, 21, 23, '2026-07-25 13:53:00', 23.47, 416.59, 'Cancelled'),
(47, 4, 4, 20, 18, '2026-05-15 20:25:00', 25.28, 487.92, 'Completed'),
(48, 82, 38, 23, 22, '2026-03-12 06:10:00', 16.54, 368.65, 'Completed'),
(49, 93, 14, 20, 17, '2025-10-29 13:54:00', 16.53, 330.88, 'Completed'),
(50, 88, 31, 1, 6, '2025-03-10 03:18:00', 26.37, 484.36, 'Completed'),
(51, 86, 8, 19, 20, '2026-07-01 14:10:00', 32.16, 455.77, 'Completed'),
(52, 20, 31, 7, 9, '2026-09-08 19:58:00', 5.08, 127.94, 'Completed'),
(53, 79, 36, 5, 3, '2025-01-22 07:59:00', 24.95, 441.91, 'Completed'),
(54, 9, 10, 1, 5, '2025-06-06 21:43:00', 16.53, 279.58, 'Completed'),
(55, 114, 4, 8, 7, '2026-05-07 00:27:00', 16.18, 326.49, 'Completed'),
(56, 56, 8, 16, 15, '2026-01-19 22:50:00', 2.74, 95.88, 'Completed'),
(57, 98, 17, 14, 12, '2025-01-06 21:05:00', 15.76, 263.55, 'Completed'),
(58, 51, 3, 17, 18, '2025-02-26 22:44:00', 20.66, 440.08, 'Cancelled'),
(59, 54, 19, 4, 1, '2025-08-25 17:44:00', 33.23, 632.23, 'Completed'),
(60, 52, 34, 4, 3, '2026-06-28 07:53:00', 12.46, 224.66, 'Completed'),
(61, 94, 10, 7, 8, '2025-07-06 15:22:00', 21.56, 505.4, 'Completed'),
(62, 98, 38, 19, 20, '2025-08-19 10:55:00', 3.51, 110.75, 'Completed'),
(63, 40, 30, 17, 20, '2025-09-26 18:09:00', 3.79, 134.79, 'Cancelled'),
(64, 79, 39, 24, 22, '2026-02-27 19:59:00', 27.96, 686.1, 'Completed'),
(65, 61, 33, 7, 10, '2025-03-17 14:49:00', 29.5, 751.76, 'Cancelled'),
(66, 6, 16, 20, 19, '2026-01-16 21:41:00', 13.5, 360.71, 'Completed'),
(67, 9, 22, 5, 4, '2025-07-27 03:49:00', 29.98, 756.72, 'Completed'),
(68, 40, 26, 11, 7, '2025-08-14 16:20:00', 22.95, 415.86, 'Completed'),
(69, 12, 28, 23, 21, '2025-09-22 06:51:00', 33.35, 586.96, 'Completed'),
(70, 20, 5, 12, 16, '2026-04-28 06:03:00', 27.1, 417.82, 'Completed'),
(71, 104, 11, 17, 18, '2025-09-23 12:35:00', 9.23, 209.96, 'Completed'),
(72, 40, 31, 9, 10, '2025-12-03 10:26:00', 27.5, 545.96, 'Completed'),
(73, 112, 17, 6, 4, '2026-09-29 18:18:00', 32.78, 723.2, 'Completed'),
(74, 19, 28, 2, 4, '2026-10-07 10:01:00', 2.1, 76.54, 'Completed'),
(75, 48, 15, 3, 1, '2026-09-04 07:40:00', 12.53, 222.32, 'Completed'),
(76, 98, 31, 17, 20, '2025-01-15 02:07:00', 29.42, 596.79, 'Completed'),
(77, 31, 27, 24, 21, '2025-03-22 23:22:00', 18.09, 383.45, 'Cancelled'),
(78, 74, 16, 9, 10, '2025-01-02 09:20:00', 9.33, 208.6, 'Completed'),
(79, 65, 33, 21, 22, '2026-09-29 04:34:00', 22.69, 589.4, 'Completed'),
(80, 94, 7, 23, 21, '2025-02-02 12:49:00', 12.64, 299.18, 'Completed'),
(81, 9, 30, 3, 2, '2025-02-02 03:34:00', 31.14, 541.61, 'Cancelled'),
(82, 51, 35, 19, 17, '2026-07-03 18:42:00', 10.87, 292.9, 'Completed'),
(83, 56, 26, 20, 18, '2025-05-17 06:52:00', 18.02, 466.11, 'Completed'),
(84, 106, 12, 23, 22, '2025-03-16 23:01:00', 23.54, 419.06, 'Completed'),
(85, 79, 28, 12, 16, '2026-05-04 23:47:00', 13.48, 341.35, 'Completed'),
(86, 5, 9, 2, 3, '2025-09-21 23:02:00', 20.37, 442.35, 'Completed'),
(87, 18, 34, 15, 14, '2026-04-19 05:53:00', 33.67, 464.51, 'Completed'),
(88, 100, 17, 18, 19, '2025-07-28 04:49:00', 34.95, 553.35, 'Completed'),
(89, 12, 21, 12, 14, '2026-10-12 07:09:00', 6.52, 183.76, 'Completed'),
(90, 102, 9, 10, 7, '2025-09-21 01:07:00', 13.67, 345.87, 'Completed'),
(91, 68, 27, 17, 20, '2025-08-20 02:27:00', 16.41, 380.85, 'Completed'),
(92, 24, 9, 17, 20, '2026-01-13 12:29:00', 6.77, 157.45, 'Completed'),
(93, 115, 19, 3, 2, '2026-04-08 16:25:00', 10.48, 254.36, 'Pending'),
(94, 79, 35, 5, 2, '2026-03-08 04:36:00', 6.41, 177.59, 'Pending'),
(95, 93, 39, 16, 12, '2026-08-25 04:02:00', 3.95, 142.36, 'Cancelled'),
(96, 34, 14, 24, 23, '2026-04-11 13:10:00', 31.25, 629.59, 'Completed'),
(97, 59, 5, 2, 4, '2025-10-30 21:30:00', 8.1, 206.17, 'Completed'),
(98, 52, 9, 16, 12, '2025-08-21 14:57:00', 5.34, 142.89, 'Completed'),
(99, 54, 16, 9, 11, '2025-05-19 11:35:00', 18.04, 377.91, 'Completed'),
(100, 65, 30, 8, 9, '2025-02-05 16:21:00', 17.93, 455.0, 'Completed'),
(101, 113, 17, 15, 14, '2025-02-03 04:40:00', 20.48, 343.6, 'Completed'),
(102, 106, 40, 21, 24, '2025-03-12 15:37:00', 28.07, 501.06, 'Completed'),
(103, 6, 3, 2, 3, '2026-08-09 16:19:00', 16.65, 370.93, 'Completed'),
(104, 95, 20, 23, 24, '2026-08-27 09:24:00', 17.76, 383.09, 'Completed'),
(105, 75, 20, 5, 4, '2025-07-13 14:28:00', 27.66, 639.54, 'Pending'),
(106, 74, 15, 5, 4, '2025-05-05 09:54:00', 25.58, 594.73, 'Completed'),
(107, 25, 2, 19, 18, '2025-04-21 12:27:00', 8.09, 195.8, 'Completed'),
(108, 67, 14, 23, 24, '2025-12-15 14:08:00', 11.8, 216.12, 'Completed'),
(109, 79, 31, 8, 9, '2026-02-11 15:16:00', 33.02, 835.45, 'Completed'),
(110, 45, 36, 14, 12, '2026-02-22 20:14:00', 14.03, 383.38, 'Completed'),
(111, 92, 6, 15, 14, '2026-06-29 10:41:00', 8.03, 198.26, 'Completed'),
(112, 7, 34, 8, 7, '2025-03-15 05:05:00', 25.45, 386.11, 'Completed'),
(113, 84, 31, 18, 20, '2025-08-23 02:48:00', 3.2, 117.92, 'Completed'),
(114, 54, 12, 4, 6, '2025-05-16 22:01:00', 33.72, 829.35, 'Cancelled'),
(115, 2, 20, 21, 22, '2025-07-27 11:04:00', 22.88, 468.52, 'Completed'),
(116, 43, 11, 19, 20, '2025-05-16 20:03:00', 12.59, 245.65, 'Completed'),
(117, 66, 21, 4, 1, '2025-05-15 19:17:00', 17.34, 452.81, 'Pending'),
(118, 1, 17, 18, 20, '2026-07-04 02:51:00', 12.34, 284.33, 'Completed'),
(119, 60, 20, 10, 9, '2026-05-18 21:41:00', 32.17, 549.94, 'Completed'),
(120, 48, 27, 24, 23, '2026-08-08 05:52:00', 8.58, 178.44, 'Completed'),
(121, 15, 4, 22, 23, '2026-01-27 00:48:00', 12.29, 274.22, 'Completed'),
(122, 58, 4, 18, 19, '2025-10-30 18:04:00', 3.15, 105.28, 'Completed'),
(123, 75, 5, 4, 3, '2026-05-26 06:06:00', 34.8, 857.88, 'Completed'),
(124, 99, 9, 19, 18, '2025-11-23 20:45:00', 31.85, 575.77, 'Cancelled'),
(125, 85, 35, 9, 7, '2025-05-11 05:03:00', 14.49, 246.02, 'Pending'),
(126, 29, 1, 3, 4, '2026-05-06 16:15:00', 15.54, 307.21, 'Completed'),
(127, 5, 27, 21, 24, '2025-05-31 07:32:00', 21.28, 419.36, 'Completed'),
(128, 28, 4, 11, 9, '2025-06-20 18:16:00', 25.93, 460.39, 'Cancelled'),
(129, 87, 21, 9, 8, '2026-04-27 00:02:00', 15.18, 282.28, 'Completed'),
(130, 83, 25, 23, 24, '2025-10-31 09:48:00', 11.34, 211.1, 'Completed'),
(131, 104, 30, 5, 4, '2025-10-31 13:00:00', 5.73, 135.46, 'Completed'),
(132, 12, 35, 7, 9, '2025-10-02 21:29:00', 21.58, 535.19, 'Completed'),
(133, 62, 14, 14, 12, '2025-06-04 11:36:00', 33.72, 502.11, 'Cancelled'),
(134, 62, 16, 22, 24, '2025-06-24 12:36:00', 27.41, 504.13, 'Completed'),
(135, 13, 31, 13, 14, '2025-08-17 02:42:00', 20.21, 346.18, 'Completed'),
(136, 38, 10, 9, 8, '2025-10-04 20:10:00', 9.51, 226.96, 'Completed'),
(137, 59, 11, 13, 16, '2026-06-09 18:23:00', 7.42, 218.23, 'Completed'),
(138, 98, 1, 18, 19, '2025-06-18 18:35:00', 6.3, 142.14, 'Completed'),
(139, 117, 31, 17, 20, '2026-01-23 19:05:00', 1.6, 79.36, 'Completed'),
(140, 104, 12, 1, 5, '2025-04-19 16:10:00', 22.15, 382.89, 'Completed'),
(141, 59, 37, 8, 9, '2026-05-14 08:29:00', 3.92, 143.69, 'Cancelled'),
(142, 5, 6, 20, 18, '2026-02-07 17:09:00', 22.72, 514.26, 'Completed'),
(143, 110, 7, 21, 24, '2025-06-04 04:46:00', 24.6, 512.51, 'Cancelled'),
(144, 119, 5, 16, 12, '2025-05-11 20:26:00', 11.83, 328.45, 'Cancelled'),
(145, 97, 26, 3, 2, '2026-02-15 21:53:00', 29.41, 540.26, 'Completed'),
(146, 65, 23, 1, 4, '2025-06-19 07:00:00', 12.71, 319.81, 'Cancelled'),
(147, 51, 21, 6, 3, '2026-07-25 19:29:00', 17.78, 339.28, 'Pending'),
(148, 49, 28, 11, 10, '2025-03-04 15:36:00', 11.18, 217.22, 'Completed'),
(149, 95, 25, 14, 12, '2025-03-08 21:26:00', 11.62, 239.63, 'Completed'),
(150, 72, 33, 17, 20, '2025-03-07 12:12:00', 4.35, 133.42, 'Completed'),
(151, 93, 36, 11, 8, '2026-05-15 06:45:00', 5.89, 141.96, 'Completed'),
(152, 62, 5, 14, 13, '2026-06-10 04:37:00', 21.27, 355.15, 'Completed'),
(153, 49, 22, 19, 18, '2026-08-18 01:28:00', 23.21, 494.07, 'Cancelled'),
(154, 78, 13, 19, 17, '2025-10-18 05:44:00', 11.05, 274.75, 'Pending'),
(155, 63, 37, 9, 10, '2025-07-24 08:36:00', 14.48, 243.55, 'Cancelled'),
(156, 76, 35, 11, 7, '2026-06-14 18:58:00', 25.14, 483.95, 'Completed'),
(157, 87, 32, 9, 8, '2025-07-04 05:55:00', 25.37, 594.67, 'Completed'),
(158, 65, 27, 21, 22, '2026-05-27 03:56:00', 19.35, 430.39, 'Cancelled'),
(159, 85, 23, 11, 7, '2026-02-15 08:59:00', 24.1, 454.77, 'Pending'),
(160, 97, 22, 17, 20, '2025-03-14 01:16:00', 18.46, 386.44, 'Completed'),
(161, 89, 33, 9, 7, '2025-12-18 19:02:00', 15.26, 409.23, 'Completed'),
(162, 59, 14, 24, 22, '2025-12-13 23:32:00', 25.6, 496.19, 'Completed'),
(163, 83, 7, 8, 11, '2026-02-07 03:19:00', 20.12, 522.85, 'Completed'),
(164, 51, 2, 22, 24, '2026-03-08 11:30:00', 1.35, 69.68, 'Completed'),
(165, 103, 35, 9, 11, '2025-05-24 18:07:00', 10.07, 275.08, 'Completed'),
(166, 46, 30, 22, 23, '2026-05-30 08:02:00', 32.25, 665.4, 'Cancelled'),
(167, 41, 8, 9, 7, '2025-05-14 12:56:00', 5.98, 149.64, 'Completed'),
(168, 89, 12, 22, 24, '2025-07-30 13:45:00', 11.83, 255.98, 'Completed'),
(169, 63, 9, 10, 11, '2025-10-26 04:08:00', 15.25, 386.7, 'Completed'),
(170, 38, 3, 13, 14, '2025-05-03 17:39:00', 20.32, 482.22, 'Cancelled'),
(171, 66, 8, 21, 22, '2026-07-19 16:04:00', 34.69, 691.92, 'Completed'),
(172, 14, 16, 12, 15, '2025-07-11 15:01:00', 28.81, 547.52, 'Completed'),
(173, 89, 23, 24, 21, '2026-03-25 22:01:00', 8.18, 168.47, 'Completed'),
(174, 42, 19, 16, 14, '2026-09-18 00:55:00', 31.63, 738.97, 'Completed'),
(175, 111, 9, 8, 11, '2026-06-03 06:31:00', 9.57, 261.71, 'Completed'),
(176, 49, 29, 6, 1, '2025-10-21 14:19:00', 10.6, 296.3, 'Completed'),
(177, 94, 30, 12, 15, '2025-06-08 20:51:00', 29.08, 571.6, 'Pending'),
(178, 42, 19, 16, 13, '2026-02-17 12:03:00', 27.84, 682.8, 'Cancelled'),
(179, 6, 7, 17, 20, '2026-09-17 18:32:00', 16.63, 447.49, 'Completed'),
(180, 21, 18, 6, 3, '2025-07-02 13:52:00', 23.66, 518.16, 'Completed'),
(181, 55, 6, 1, 2, '2025-12-14 10:48:00', 21.27, 437.82, 'Completed'),
(182, 89, 9, 17, 20, '2025-10-07 04:37:00', 28.44, 426.5, 'Completed'),
(183, 83, 10, 5, 6, '2025-01-07 10:06:00', 6.75, 159.45, 'Completed'),
(184, 111, 14, 1, 2, '2026-07-03 03:56:00', 25.87, 469.57, 'Completed'),
(185, 32, 36, 23, 24, '2025-01-20 18:47:00', 23.45, 416.28, 'Cancelled'),
(186, 66, 13, 19, 20, '2025-02-09 23:39:00', 28.03, 466.86, 'Cancelled'),
(187, 31, 32, 21, 23, '2026-10-10 09:35:00', 34.56, 852.04, 'Pending'),
(188, 17, 25, 24, 22, '2026-02-03 02:16:00', 26.98, 682.77, 'Completed'),
(189, 119, 4, 19, 20, '2026-06-04 04:05:00', 15.24, 361.23, 'Completed'),
(190, 40, 6, 22, 21, '2026-01-26 20:05:00', 21.02, 494.76, 'Completed'),
(191, 8, 16, 4, 1, '2025-11-27 09:14:00', 3.06, 111.18, 'Completed'),
(192, 64, 23, 23, 21, '2025-09-29 00:53:00', 27.6, 470.21, 'Completed'),
(193, 68, 5, 16, 12, '2025-12-28 12:48:00', 13.37, 290.6, 'Completed'),
(194, 87, 8, 11, 7, '2025-02-02 07:37:00', 1.62, 70.33, 'Cancelled'),
(195, 118, 10, 7, 10, '2025-06-13 17:41:00', 15.27, 365.23, 'Completed'),
(196, 23, 15, 21, 22, '2025-02-20 10:34:00', 30.47, 698.47, 'Cancelled'),
(197, 12, 36, 17, 18, '2025-05-27 08:58:00', 27.72, 628.65, 'Completed'),
(198, 94, 35, 8, 7, '2025-10-26 19:54:00', 19.5, 432.81, 'Completed'),
(199, 14, 14, 22, 24, '2025-12-25 12:49:00', 34.07, 517.05, 'Pending'),
(200, 36, 6, 2, 5, '2025-10-29 00:41:00', 13.79, 376.75, 'Completed'),
(201, 10, 38, 21, 22, '2026-04-28 15:02:00', 9.2, 189.21, 'Pending'),
(202, 41, 26, 14, 15, '2025-07-18 06:46:00', 33.09, 501.13, 'Completed'),
(203, 16, 35, 13, 15, '2025-08-13 18:04:00', 30.01, 442.68, 'Completed'),
(204, 19, 6, 9, 10, '2026-01-10 03:21:00', 11.3, 296.8, 'Completed'),
(205, 32, 7, 17, 20, '2025-03-30 16:32:00', 29.27, 746.36, 'Completed'),
(206, 75, 38, 12, 16, '2025-02-17 04:43:00', 23.03, 550.02, 'Completed'),
(207, 60, 4, 11, 10, '2026-08-22 13:59:00', 17.97, 348.17, 'Completed'),
(208, 58, 10, 5, 6, '2026-03-26 12:27:00', 11.17, 239.26, 'Completed'),
(209, 83, 34, 11, 7, '2025-10-06 18:38:00', 13.34, 297.25, 'Cancelled'),
(210, 117, 37, 23, 22, '2025-07-17 04:12:00', 11.98, 225.25, 'Completed'),
(211, 68, 23, 22, 21, '2025-03-15 03:58:00', 9.35, 222.08, 'Completed'),
(212, 74, 25, 13, 16, '2025-06-22 12:01:00', 28.45, 629.57, 'Completed'),
(213, 73, 13, 19, 17, '2025-12-24 08:59:00', 3.1, 109.58, 'Completed'),
(214, 104, 9, 13, 14, '2025-02-13 14:48:00', 21.03, 533.83, 'Completed'),
(215, 91, 26, 21, 22, '2025-08-08 23:43:00', 34.18, 760.54, 'Completed'),
(216, 84, 21, 11, 9, '2025-06-12 19:21:00', 28.73, 525.21, 'Completed'),
(217, 51, 37, 2, 5, '2025-08-20 23:14:00', 33.9, 546.66, 'Cancelled'),
(218, 120, 32, 9, 7, '2025-06-23 13:16:00', 12.0, 285.61, 'Completed'),
(219, 58, 1, 13, 16, '2026-05-21 00:07:00', 9.88, 181.37, 'Completed'),
(220, 114, 27, 20, 18, '2026-02-02 20:27:00', 29.21, 676.99, 'Completed'),
(221, 3, 21, 12, 16, '2025-09-07 03:31:00', 13.89, 338.69, 'Completed'),
(222, 115, 31, 4, 2, '2026-03-19 11:38:00', 6.51, 136.03, 'Cancelled'),
(223, 53, 36, 23, 24, '2025-07-25 05:58:00', 4.44, 124.21, 'Completed'),
(224, 106, 39, 18, 17, '2025-01-19 23:45:00', 22.77, 590.21, 'Completed'),
(225, 115, 17, 6, 5, '2025-10-10 10:31:00', 31.13, 561.55, 'Completed'),
(226, 73, 4, 7, 11, '2026-05-02 18:36:00', 19.5, 511.15, 'Completed'),
(227, 69, 31, 22, 24, '2025-08-06 20:49:00', 31.71, 702.33, 'Completed'),
(228, 28, 13, 7, 10, '2025-02-27 07:35:00', 15.92, 431.56, 'Pending'),
(229, 81, 10, 23, 22, '2026-06-14 17:02:00', 3.47, 107.8, 'Cancelled'),
(230, 42, 18, 24, 21, '2026-07-27 23:58:00', 21.06, 500.27, 'Completed'),
(231, 119, 7, 21, 22, '2026-09-24 22:13:00', 12.82, 267.05, 'Completed'),
(232, 36, 26, 11, 10, '2025-01-29 11:46:00', 30.91, 677.05, 'Completed'),
(233, 115, 24, 3, 6, '2025-08-15 16:13:00', 17.82, 412.71, 'Completed'),
(234, 100, 21, 15, 12, '2025-05-18 02:24:00', 32.07, 591.54, 'Completed'),
(235, 102, 11, 3, 5, '2025-10-21 23:39:00', 29.97, 725.88, 'Completed'),
(236, 32, 3, 17, 18, '2026-05-29 08:22:00', 13.65, 289.84, 'Completed'),
(237, 63, 39, 18, 20, '2026-03-04 14:28:00', 12.84, 333.15, 'Completed'),
(238, 7, 11, 22, 21, '2026-04-17 15:47:00', 8.19, 212.32, 'Completed'),
(239, 88, 1, 18, 19, '2025-05-07 08:54:00', 1.49, 72.39, 'Completed'),
(240, 110, 23, 19, 17, '2025-12-07 02:08:00', 18.8, 416.29, 'Completed'),
(241, 108, 24, 23, 22, '2026-05-14 14:59:00', 3.36, 130.17, 'Completed'),
(242, 25, 10, 22, 21, '2026-08-10 17:54:00', 28.58, 531.55, 'Cancelled'),
(243, 18, 2, 19, 18, '2025-11-02 00:57:00', 26.1, 545.8, 'Completed'),
(244, 117, 23, 23, 21, '2026-09-05 09:13:00', 20.07, 361.59, 'Completed'),
(245, 88, 22, 2, 3, '2025-06-12 20:56:00', 11.58, 298.47, 'Completed'),
(246, 61, 4, 21, 22, '2026-10-10 21:50:00', 5.25, 155.88, 'Completed'),
(247, 44, 27, 24, 21, '2025-08-19 15:12:00', 7.3, 144.68, 'Cancelled'),
(248, 23, 21, 1, 4, '2025-07-19 10:14:00', 27.35, 567.33, 'Completed'),
(249, 56, 28, 20, 18, '2025-10-07 08:56:00', 19.24, 449.57, 'Completed'),
(250, 87, 1, 8, 9, '2025-08-16 12:12:00', 14.16, 319.95, 'Completed'),
(251, 94, 34, 23, 22, '2026-10-09 20:28:00', 5.72, 187.01, 'Completed'),
(252, 3, 15, 8, 11, '2026-06-19 18:55:00', 18.26, 296.11, 'Completed'),
(253, 7, 39, 6, 1, '2026-04-22 03:55:00', 2.83, 87.89, 'Cancelled'),
(254, 16, 36, 15, 13, '2025-05-30 21:17:00', 22.5, 401.3, 'Completed'),
(255, 54, 7, 21, 22, '2025-03-25 06:30:00', 18.02, 397.93, 'Cancelled'),
(256, 107, 34, 9, 10, '2025-08-04 07:38:00', 19.73, 502.3, 'Completed'),
(257, 107, 37, 18, 17, '2026-07-22 21:12:00', 25.66, 389.11, 'Completed'),
(258, 60, 4, 2, 1, '2026-09-13 20:07:00', 28.29, 495.64, 'Completed'),
(259, 85, 11, 14, 15, '2026-03-30 00:51:00', 25.98, 477.93, 'Completed'),
(260, 107, 25, 20, 19, '2026-10-08 12:08:00', 5.02, 152.18, 'Cancelled'),
(261, 14, 27, 24, 23, '2026-05-10 05:46:00', 21.86, 516.71, 'Completed'),
(262, 62, 32, 4, 6, '2025-02-03 17:25:00', 23.34, 333.54, 'Completed'),
(263, 89, 40, 4, 2, '2025-12-18 04:19:00', 24.06, 449.84, 'Completed'),
(264, 65, 31, 18, 17, '2026-07-02 10:11:00', 9.34, 270.81, 'Completed'),
(265, 11, 30, 20, 17, '2026-09-16 23:58:00', 11.88, 332.36, 'Completed'),
(266, 106, 6, 23, 24, '2026-02-14 17:28:00', 23.9, 609.36, 'Completed'),
(267, 72, 40, 24, 23, '2026-04-24 18:49:00', 16.5, 267.29, 'Completed'),
(268, 71, 34, 12, 16, '2025-04-30 18:49:00', 28.98, 655.98, 'Completed'),
(269, 28, 30, 9, 7, '2026-07-06 14:08:00', 32.52, 767.05, 'Completed'),
(270, 18, 32, 5, 1, '2026-02-08 02:19:00', 29.55, 575.85, 'Cancelled'),
(271, 118, 12, 22, 23, '2026-08-17 21:25:00', 14.29, 324.46, 'Completed'),
(272, 36, 26, 14, 15, '2026-08-10 06:50:00', 15.15, 359.06, 'Completed'),
(273, 81, 14, 8, 9, '2026-05-16 05:24:00', 23.93, 618.96, 'Completed'),
(274, 98, 23, 24, 23, '2026-02-20 18:37:00', 25.2, 556.29, 'Pending'),
(275, 115, 35, 15, 12, '2026-01-16 21:22:00', 14.07, 227.8, 'Completed'),
(276, 88, 17, 7, 9, '2025-05-29 19:10:00', 2.29, 99.85, 'Completed'),
(277, 96, 36, 18, 19, '2026-07-26 08:45:00', 24.73, 552.4, 'Cancelled'),
(278, 50, 27, 16, 12, '2025-01-10 16:35:00', 8.06, 230.76, 'Completed'),
(279, 91, 24, 22, 23, '2025-05-22 03:37:00', 7.2, 195.38, 'Completed'),
(280, 55, 18, 23, 21, '2025-04-28 10:26:00', 9.82, 206.79, 'Completed'),
(281, 77, 4, 23, 22, '2026-07-30 10:38:00', 13.3, 334.73, 'Completed'),
(282, 67, 5, 22, 24, '2026-01-31 17:00:00', 4.31, 113.16, 'Completed'),
(283, 68, 31, 21, 24, '2026-05-03 08:32:00', 9.32, 233.67, 'Completed'),
(284, 50, 17, 23, 21, '2026-01-12 14:55:00', 13.87, 350.06, 'Cancelled'),
(285, 6, 19, 9, 7, '2025-03-12 02:57:00', 33.52, 668.63, 'Completed'),
(286, 111, 28, 2, 5, '2026-08-27 17:25:00', 34.2, 778.54, 'Completed'),
(287, 5, 6, 1, 2, '2026-08-02 13:54:00', 3.58, 128.26, 'Completed'),
(288, 3, 25, 5, 1, '2026-04-13 07:40:00', 3.34, 119.98, 'Completed'),
(289, 38, 20, 21, 22, '2026-07-12 12:08:00', 14.09, 358.08, 'Cancelled'),
(290, 69, 15, 10, 9, '2026-04-07 22:45:00', 24.09, 603.35, 'Completed'),
(291, 16, 3, 5, 6, '2025-10-15 05:04:00', 33.21, 569.95, 'Completed'),
(292, 109, 33, 8, 11, '2025-06-11 00:32:00', 9.74, 180.28, 'Completed'),
(293, 71, 30, 21, 22, '2026-05-05 08:33:00', 4.52, 143.6, 'Completed'),
(294, 13, 19, 21, 24, '2025-08-20 15:42:00', 12.3, 294.93, 'Completed'),
(295, 22, 1, 13, 16, '2026-06-03 20:34:00', 15.94, 401.98, 'Completed'),
(296, 46, 20, 17, 20, '2026-04-16 07:49:00', 29.65, 711.33, 'Completed'),
(297, 94, 5, 5, 1, '2026-08-15 23:57:00', 14.89, 334.11, 'Completed'),
(298, 84, 10, 15, 13, '2026-10-12 09:00:00', 25.98, 452.48, 'Completed'),
(299, 85, 16, 22, 23, '2025-04-13 11:09:00', 7.26, 219.77, 'Completed'),
(300, 98, 32, 7, 9, '2025-09-27 06:20:00', 23.8, 483.51, 'Completed'),
(301, 113, 3, 6, 3, '2025-03-17 09:59:00', 18.82, 463.21, 'Completed'),
(302, 47, 38, 5, 3, '2025-10-02 06:49:00', 8.73, 197.28, 'Pending'),
(303, 105, 23, 20, 19, '2025-01-06 01:18:00', 5.9, 132.52, 'Completed'),
(304, 47, 39, 6, 2, '2025-10-30 03:53:00', 25.54, 504.06, 'Cancelled'),
(305, 27, 38, 10, 7, '2025-06-27 16:26:00', 20.58, 336.75, 'Completed'),
(306, 67, 26, 21, 23, '2026-06-15 08:16:00', 10.78, 190.45, 'Completed'),
(307, 107, 27, 22, 23, '2026-08-21 16:27:00', 22.26, 453.57, 'Completed'),
(308, 9, 15, 20, 17, '2025-03-21 07:24:00', 18.87, 482.35, 'Completed'),
(309, 77, 3, 21, 24, '2025-12-18 09:46:00', 31.69, 635.36, 'Completed'),
(310, 54, 24, 6, 5, '2025-11-09 14:33:00', 28.32, 658.16, 'Completed'),
(311, 13, 28, 9, 10, '2026-07-12 22:21:00', 30.24, 515.67, 'Completed'),
(312, 74, 34, 5, 1, '2025-10-01 08:07:00', 24.45, 436.09, 'Completed'),
(313, 110, 35, 19, 20, '2025-07-20 21:46:00', 14.63, 261.32, 'Pending'),
(314, 71, 36, 18, 20, '2026-02-12 08:52:00', 9.78, 203.35, 'Completed'),
(315, 96, 15, 18, 17, '2025-06-06 09:55:00', 27.77, 650.12, 'Completed'),
(316, 1, 6, 10, 11, '2025-03-06 10:22:00', 8.7, 162.76, 'Completed'),
(317, 52, 40, 23, 24, '2026-03-12 07:35:00', 27.35, 435.72, 'Completed'),
(318, 37, 13, 5, 6, '2026-01-11 20:29:00', 21.99, 491.74, 'Completed'),
(319, 100, 26, 15, 16, '2026-03-04 00:29:00', 1.72, 85.16, 'Completed'),
(320, 45, 23, 13, 16, '2025-11-28 09:29:00', 20.63, 362.2, 'Cancelled'),
(321, 14, 36, 5, 3, '2025-09-05 19:20:00', 28.34, 715.44, 'Pending'),
(322, 113, 35, 23, 24, '2025-11-19 15:56:00', 20.24, 479.89, 'Pending'),
(323, 97, 22, 20, 19, '2026-09-20 22:56:00', 5.13, 115.72, 'Completed'),
(324, 67, 35, 6, 3, '2025-07-01 00:36:00', 14.68, 358.07, 'Completed'),
(325, 61, 21, 13, 14, '2025-05-14 08:23:00', 24.29, 606.71, 'Pending'),
(326, 64, 13, 8, 9, '2025-05-31 19:43:00', 29.42, 698.3, 'Completed'),
(327, 79, 1, 21, 22, '2025-09-28 13:07:00', 17.84, 475.03, 'Completed'),
(328, 118, 33, 15, 13, '2026-07-01 12:09:00', 3.03, 115.42, 'Completed'),
(329, 59, 8, 24, 22, '2026-05-18 02:49:00', 23.98, 446.94, 'Completed'),
(330, 34, 16, 15, 14, '2025-09-24 16:59:00', 15.53, 314.46, 'Completed'),
(331, 17, 37, 7, 9, '2026-08-09 18:26:00', 15.81, 311.98, 'Completed'),
(332, 23, 27, 18, 19, '2026-01-12 17:21:00', 11.87, 261.75, 'Completed'),
(333, 8, 14, 15, 12, '2025-11-24 19:46:00', 9.98, 212.91, 'Completed'),
(334, 26, 37, 22, 24, '2025-09-16 19:58:00', 18.45, 442.93, 'Completed'),
(335, 112, 11, 15, 16, '2026-09-11 09:36:00', 3.87, 112.4, 'Cancelled'),
(336, 84, 19, 16, 15, '2025-07-17 18:24:00', 27.6, 692.12, 'Cancelled'),
(337, 67, 29, 18, 17, '2026-09-15 06:26:00', 25.8, 564.56, 'Completed'),
(338, 71, 4, 4, 5, '2026-07-12 07:16:00', 4.71, 141.46, 'Pending'),
(339, 11, 25, 13, 16, '2026-06-22 08:22:00', 22.38, 353.82, 'Completed'),
(340, 111, 31, 19, 20, '2025-11-21 04:13:00', 33.26, 664.36, 'Completed'),
(341, 82, 35, 14, 15, '2026-01-29 05:23:00', 4.23, 116.39, 'Completed'),
(342, 45, 19, 17, 19, '2025-12-25 11:07:00', 17.32, 259.74, 'Pending'),
(343, 56, 19, 22, 21, '2026-02-04 10:42:00', 15.12, 333.15, 'Completed'),
(344, 29, 17, 4, 2, '2026-01-12 10:24:00', 31.96, 743.24, 'Completed'),
(345, 25, 5, 8, 9, '2025-03-22 14:37:00', 22.08, 387.06, 'Completed'),
(346, 3, 12, 3, 6, '2025-04-02 07:13:00', 25.78, 431.38, 'Completed'),
(347, 48, 30, 3, 1, '2026-09-07 12:02:00', 6.14, 143.32, 'Completed'),
(348, 105, 25, 1, 2, '2025-10-08 10:49:00', 16.17, 387.17, 'Completed'),
(349, 61, 25, 14, 13, '2026-04-04 09:26:00', 26.37, 540.35, 'Completed'),
(350, 111, 14, 2, 4, '2025-08-25 13:17:00', 28.05, 583.41, 'Completed'),
(351, 89, 39, 9, 7, '2025-07-01 08:44:00', 4.29, 133.33, 'Completed'),
(352, 17, 32, 9, 11, '2026-08-10 19:34:00', 25.98, 368.42, 'Cancelled'),
(353, 93, 9, 12, 15, '2026-05-30 19:11:00', 11.16, 277.27, 'Completed'),
(354, 36, 39, 22, 21, '2026-01-23 00:17:00', 11.19, 219.64, 'Completed'),
(355, 114, 2, 23, 24, '2025-06-24 03:05:00', 3.34, 128.84, 'Completed'),
(356, 79, 19, 15, 14, '2025-03-22 16:30:00', 23.47, 343.97, 'Completed'),
(357, 13, 3, 24, 23, '2025-12-23 23:47:00', 24.9, 425.27, 'Completed'),
(358, 84, 32, 4, 1, '2025-09-21 01:38:00', 32.91, 609.19, 'Completed'),
(359, 6, 5, 12, 13, '2026-01-14 12:39:00', 25.71, 522.55, 'Completed'),
(360, 72, 36, 17, 19, '2026-02-25 02:10:00', 16.7, 383.71, 'Completed'),
(361, 85, 11, 24, 22, '2025-08-18 17:43:00', 34.89, 822.4, 'Completed'),
(362, 31, 37, 22, 24, '2026-07-12 19:43:00', 26.37, 480.36, 'Completed'),
(363, 77, 2, 22, 24, '2025-01-06 00:47:00', 8.7, 243.74, 'Completed'),
(364, 106, 18, 22, 21, '2025-01-28 17:29:00', 6.48, 148.37, 'Completed'),
(365, 73, 14, 6, 3, '2026-08-01 15:00:00', 17.7, 453.35, 'Completed'),
(366, 49, 6, 3, 6, '2026-10-03 21:29:00', 15.28, 392.49, 'Cancelled'),
(367, 30, 39, 6, 4, '2025-02-09 15:57:00', 2.59, 97.86, 'Completed'),
(368, 58, 39, 21, 24, '2025-11-11 18:37:00', 14.53, 247.41, 'Completed'),
(369, 11, 26, 24, 23, '2025-04-06 04:28:00', 17.46, 301.03, 'Completed'),
(370, 32, 16, 3, 4, '2025-08-24 18:01:00', 20.67, 325.95, 'Completed'),
(371, 84, 2, 13, 14, '2026-03-25 23:14:00', 28.33, 601.82, 'Cancelled'),
(372, 119, 15, 9, 8, '2026-07-07 00:21:00', 4.1, 135.59, 'Completed'),
(373, 112, 19, 3, 1, '2025-08-11 10:19:00', 1.97, 78.58, 'Completed'),
(374, 80, 10, 4, 5, '2026-04-29 09:59:00', 9.83, 175.05, 'Completed'),
(375, 9, 25, 14, 12, '2025-01-15 03:25:00', 31.06, 566.78, 'Completed'),
(376, 111, 39, 21, 24, '2025-05-26 01:35:00', 16.68, 435.58, 'Completed'),
(377, 40, 22, 20, 19, '2025-04-25 13:51:00', 24.33, 445.72, 'Completed'),
(378, 65, 18, 6, 3, '2026-10-03 01:59:00', 35.0, 885.95, 'Completed'),
(379, 12, 25, 22, 24, '2025-06-25 06:36:00', 15.61, 295.84, 'Completed'),
(380, 70, 13, 9, 8, '2025-11-10 09:55:00', 34.18, 519.7, 'Pending'),
(381, 120, 37, 9, 7, '2026-02-11 02:13:00', 25.52, 412.63, 'Completed'),
(382, 53, 20, 19, 17, '2026-07-22 13:53:00', 5.65, 119.58, 'Completed'),
(383, 88, 2, 12, 15, '2025-04-08 21:20:00', 21.64, 494.58, 'Completed'),
(384, 25, 15, 4, 1, '2025-07-16 18:07:00', 8.72, 224.89, 'Pending'),
(385, 26, 14, 2, 4, '2026-09-24 16:10:00', 24.45, 597.71, 'Completed'),
(386, 93, 21, 17, 19, '2025-03-21 20:26:00', 29.15, 414.64, 'Completed'),
(387, 50, 34, 2, 3, '2025-11-17 07:45:00', 11.49, 301.99, 'Completed'),
(388, 116, 10, 20, 17, '2026-06-11 11:10:00', 7.28, 188.5, 'Completed'),
(389, 76, 13, 17, 18, '2025-08-25 05:37:00', 31.86, 736.83, 'Completed'),
(390, 68, 25, 22, 24, '2026-02-05 23:59:00', 27.17, 673.47, 'Completed'),
(391, 54, 20, 15, 14, '2026-04-02 10:03:00', 31.57, 792.69, 'Completed'),
(392, 70, 1, 24, 21, '2025-06-08 04:08:00', 17.28, 342.41, 'Completed'),
(393, 80, 36, 7, 8, '2025-04-19 04:57:00', 13.0, 228.68, 'Completed'),
(394, 7, 7, 18, 17, '2026-05-05 15:37:00', 23.54, 530.17, 'Completed'),
(395, 12, 20, 14, 15, '2026-08-21 13:09:00', 15.64, 340.99, 'Completed'),
(396, 68, 27, 22, 23, '2025-06-02 11:25:00', 4.89, 151.5, 'Completed'),
(397, 55, 39, 14, 16, '2025-04-05 16:54:00', 17.98, 423.09, 'Completed'),
(398, 25, 1, 1, 4, '2026-04-01 16:43:00', 26.13, 428.57, 'Cancelled'),
(399, 54, 27, 3, 6, '2026-02-13 07:58:00', 8.38, 214.98, 'Cancelled'),
(400, 33, 5, 14, 16, '2026-07-13 18:51:00', 24.38, 442.43, 'Completed'),
(401, 118, 31, 6, 2, '2025-12-17 20:44:00', 16.77, 425.36, 'Completed'),
(402, 107, 34, 16, 14, '2026-02-09 12:25:00', 8.24, 216.66, 'Completed'),
(403, 49, 35, 11, 10, '2025-05-17 16:41:00', 30.42, 689.38, 'Completed'),
(404, 48, 29, 13, 14, '2025-05-08 16:34:00', 27.73, 641.58, 'Completed'),
(405, 20, 13, 15, 14, '2026-07-19 23:25:00', 27.21, 408.6, 'Completed'),
(406, 15, 1, 12, 16, '2025-08-31 22:39:00', 2.76, 100.36, 'Completed'),
(407, 42, 13, 9, 11, '2026-01-23 20:11:00', 16.11, 266.06, 'Completed'),
(408, 66, 7, 11, 9, '2026-02-05 06:51:00', 5.98, 172.3, 'Completed'),
(409, 70, 29, 2, 1, '2025-12-10 00:42:00', 2.91, 98.32, 'Cancelled'),
(410, 23, 39, 24, 23, '2025-09-17 04:59:00', 28.83, 642.59, 'Completed'),
(411, 12, 30, 4, 3, '2026-05-14 16:07:00', 27.11, 528.4, 'Completed'),
(412, 34, 24, 18, 19, '2026-04-30 14:52:00', 30.29, 531.52, 'Completed'),
(413, 109, 11, 14, 13, '2026-01-06 03:03:00', 28.83, 671.61, 'Completed'),
(414, 52, 38, 18, 19, '2025-06-27 16:48:00', 34.12, 616.59, 'Completed'),
(415, 73, 22, 22, 21, '2026-04-28 17:59:00', 26.19, 588.02, 'Completed'),
(416, 106, 29, 9, 10, '2025-02-20 22:28:00', 24.37, 516.85, 'Completed'),
(417, 105, 9, 21, 24, '2026-04-27 11:44:00', 19.16, 369.58, 'Completed'),
(418, 102, 20, 19, 17, '2026-03-01 13:53:00', 34.54, 632.01, 'Completed'),
(419, 1, 36, 12, 14, '2026-09-23 14:50:00', 15.79, 351.3, 'Completed'),
(420, 85, 12, 18, 17, '2026-02-09 16:41:00', 32.45, 766.48, 'Completed'),
(421, 10, 2, 10, 11, '2025-04-10 02:51:00', 22.91, 439.25, 'Completed'),
(422, 24, 30, 24, 23, '2026-08-21 09:47:00', 13.21, 237.97, 'Completed'),
(423, 35, 27, 23, 21, '2025-01-28 19:44:00', 25.03, 384.35, 'Completed'),
(424, 110, 18, 17, 19, '2026-10-11 06:24:00', 9.49, 235.7, 'Completed'),
(425, 7, 22, 21, 22, '2025-11-27 20:49:00', 17.06, 404.95, 'Completed'),
(426, 38, 19, 7, 9, '2026-06-14 14:45:00', 10.0, 245.52, 'Cancelled'),
(427, 74, 4, 16, 12, '2025-07-29 02:28:00', 5.49, 120.94, 'Completed'),
(428, 2, 8, 22, 23, '2026-06-23 08:23:00', 16.3, 403.61, 'Completed'),
(429, 111, 3, 12, 13, '2026-03-10 21:53:00', 6.41, 165.07, 'Cancelled'),
(430, 99, 25, 10, 8, '2025-06-03 18:59:00', 29.65, 425.13, 'Completed'),
(431, 61, 20, 18, 20, '2026-05-13 23:12:00', 17.24, 286.91, 'Completed'),
(432, 58, 25, 16, 12, '2025-03-13 03:33:00', 22.74, 583.8, 'Cancelled'),
(433, 118, 18, 14, 16, '2026-08-08 11:29:00', 23.32, 439.3, 'Completed'),
(434, 87, 12, 16, 12, '2026-05-06 04:03:00', 3.5, 109.27, 'Completed'),
(435, 25, 3, 5, 1, '2025-02-11 16:05:00', 23.39, 565.18, 'Cancelled'),
(436, 82, 8, 1, 5, '2025-04-05 20:17:00', 27.02, 584.32, 'Completed'),
(437, 85, 5, 19, 18, '2026-05-20 07:26:00', 27.22, 482.28, 'Cancelled'),
(438, 36, 4, 20, 18, '2025-02-13 23:36:00', 28.67, 455.25, 'Completed'),
(439, 79, 26, 10, 7, '2025-04-16 00:21:00', 15.78, 355.62, 'Completed'),
(440, 10, 37, 15, 12, '2025-12-29 15:57:00', 22.84, 579.77, 'Completed'),
(441, 1, 33, 20, 18, '2025-10-22 08:53:00', 27.6, 641.32, 'Cancelled'),
(442, 1, 25, 17, 19, '2026-01-26 01:07:00', 13.33, 319.03, 'Cancelled'),
(443, 81, 6, 16, 14, '2025-02-28 20:05:00', 26.9, 466.4, 'Cancelled'),
(444, 50, 13, 15, 12, '2026-04-05 10:49:00', 17.64, 449.06, 'Completed'),
(445, 31, 32, 17, 19, '2026-04-14 18:21:00', 19.25, 473.71, 'Completed'),
(446, 101, 3, 17, 20, '2026-08-11 23:09:00', 18.88, 489.55, 'Completed'),
(447, 63, 2, 17, 20, '2026-05-26 22:03:00', 1.69, 83.11, 'Completed'),
(448, 9, 7, 4, 5, '2026-08-06 04:35:00', 3.33, 98.06, 'Completed'),
(449, 87, 26, 12, 13, '2025-08-23 10:11:00', 28.01, 642.99, 'Cancelled'),
(450, 43, 5, 3, 2, '2026-07-06 21:08:00', 24.73, 510.99, 'Completed'),
(451, 49, 11, 4, 1, '2025-01-05 20:58:00', 32.5, 715.63, 'Completed'),
(452, 27, 10, 16, 15, '2025-10-28 06:46:00', 7.1, 194.13, 'Completed'),
(453, 45, 27, 5, 2, '2025-05-20 23:44:00', 19.12, 301.39, 'Completed'),
(454, 65, 15, 18, 20, '2025-02-08 21:26:00', 28.13, 618.87, 'Completed'),
(455, 83, 24, 13, 15, '2025-07-03 07:12:00', 28.41, 649.48, 'Completed'),
(456, 101, 2, 17, 20, '2025-06-21 14:09:00', 21.23, 387.8, 'Completed'),
(457, 30, 8, 13, 12, '2025-06-22 21:56:00', 30.6, 555.1, 'Completed'),
(458, 19, 14, 24, 21, '2025-10-10 07:05:00', 16.67, 288.88, 'Completed'),
(459, 8, 18, 7, 10, '2025-12-01 04:14:00', 26.9, 443.77, 'Completed'),
(460, 116, 11, 22, 21, '2025-10-28 00:54:00', 17.74, 474.84, 'Cancelled'),
(461, 108, 30, 12, 15, '2026-06-21 07:39:00', 9.58, 214.88, 'Cancelled'),
(462, 117, 37, 4, 1, '2025-01-30 10:04:00', 25.99, 519.13, 'Pending'),
(463, 55, 34, 20, 19, '2026-08-22 07:06:00', 17.94, 283.17, 'Completed'),
(464, 38, 16, 1, 4, '2026-05-03 10:14:00', 24.97, 606.71, 'Completed'),
(465, 24, 24, 17, 19, '2025-02-21 17:32:00', 24.55, 501.01, 'Completed'),
(466, 74, 14, 5, 3, '2026-06-21 00:21:00', 18.6, 476.31, 'Cancelled'),
(467, 7, 8, 19, 18, '2026-03-28 02:08:00', 13.59, 318.78, 'Completed'),
(468, 31, 35, 6, 4, '2026-06-22 04:39:00', 20.81, 539.23, 'Cancelled'),
(469, 42, 23, 16, 15, '2025-07-22 01:27:00', 13.8, 290.52, 'Completed'),
(470, 58, 40, 12, 13, '2026-10-12 17:08:00', 4.15, 119.26, 'Cancelled'),
(471, 14, 11, 12, 13, '2025-12-28 15:58:00', 8.1, 239.74, 'Completed'),
(472, 70, 9, 19, 18, '2025-11-20 11:00:00', 1.93, 77.54, 'Completed'),
(473, 53, 38, 14, 15, '2026-03-09 07:40:00', 19.12, 405.28, 'Completed'),
(474, 102, 17, 10, 9, '2025-07-30 01:43:00', 2.8, 95.46, 'Completed'),
(475, 37, 12, 8, 11, '2025-06-23 11:41:00', 34.79, 707.33, 'Completed'),
(476, 86, 21, 13, 14, '2025-11-23 18:51:00', 6.7, 154.65, 'Completed'),
(477, 119, 21, 7, 9, '2026-04-17 13:24:00', 17.22, 316.53, 'Completed'),
(478, 89, 8, 17, 20, '2026-05-09 23:03:00', 11.61, 245.28, 'Completed'),
(479, 75, 34, 9, 8, '2025-01-17 16:03:00', 29.91, 651.93, 'Completed'),
(480, 78, 33, 6, 3, '2025-10-17 17:49:00', 30.06, 544.05, 'Completed'),
(481, 112, 36, 2, 4, '2026-06-25 05:08:00', 28.36, 488.55, 'Pending'),
(482, 104, 28, 18, 19, '2026-03-12 15:41:00', 8.22, 195.46, 'Completed'),
(483, 97, 25, 1, 4, '2026-04-11 09:56:00', 15.21, 333.97, 'Cancelled'),
(484, 97, 9, 8, 10, '2025-07-31 00:44:00', 2.63, 107.64, 'Completed'),
(485, 20, 17, 15, 12, '2026-04-22 08:12:00', 10.92, 204.54, 'Completed'),
(486, 77, 24, 24, 23, '2025-11-14 18:50:00', 22.43, 447.29, 'Cancelled'),
(487, 16, 24, 21, 22, '2025-04-29 19:57:00', 6.14, 157.65, 'Completed'),
(488, 7, 19, 16, 12, '2026-01-10 10:28:00', 22.43, 524.98, 'Completed'),
(489, 35, 24, 5, 6, '2025-09-14 07:10:00', 1.64, 79.88, 'Cancelled'),
(490, 63, 27, 13, 12, '2025-06-08 21:39:00', 8.67, 173.64, 'Completed'),
(491, 15, 9, 4, 3, '2025-08-16 03:08:00', 5.9, 152.09, 'Completed'),
(492, 29, 9, 8, 9, '2025-04-02 12:32:00', 34.36, 637.48, 'Completed'),
(493, 26, 7, 6, 5, '2026-03-09 04:30:00', 5.22, 128.49, 'Completed'),
(494, 118, 39, 11, 8, '2025-05-15 19:17:00', 2.19, 80.11, 'Completed'),
(495, 100, 40, 11, 7, '2025-03-14 09:59:00', 27.0, 545.34, 'Cancelled'),
(496, 37, 11, 21, 23, '2025-03-14 02:39:00', 32.31, 767.78, 'Cancelled'),
(497, 90, 38, 10, 7, '2025-05-12 22:33:00', 34.37, 637.35, 'Cancelled'),
(498, 53, 8, 12, 15, '2025-03-22 13:54:00', 17.96, 343.38, 'Completed'),
(499, 50, 19, 19, 20, '2026-09-05 17:06:00', 19.92, 358.5, 'Completed'),
(500, 87, 24, 7, 10, '2026-05-05 15:43:00', 16.01, 368.64, 'Completed'),
(501, 95, 11, 3, 2, '2025-09-04 20:01:00', 29.73, 550.99, 'Completed'),
(502, 76, 18, 19, 18, '2026-05-01 17:01:00', 14.87, 314.9, 'Completed'),
(503, 64, 15, 7, 11, '2026-06-22 11:57:00', 3.51, 120.68, 'Completed'),
(504, 80, 7, 6, 5, '2026-07-14 04:17:00', 16.95, 313.11, 'Completed'),
(505, 70, 2, 4, 1, '2025-10-07 14:25:00', 30.03, 569.84, 'Completed'),
(506, 114, 11, 20, 17, '2025-08-16 18:37:00', 17.68, 285.37, 'Completed'),
(507, 72, 11, 21, 22, '2025-07-12 01:05:00', 34.02, 710.1, 'Completed'),
(508, 6, 9, 14, 12, '2026-07-12 10:44:00', 12.73, 217.63, 'Cancelled'),
(509, 46, 27, 12, 13, '2025-06-30 13:22:00', 11.75, 202.98, 'Completed'),
(510, 42, 3, 20, 19, '2026-01-11 02:04:00', 10.21, 257.79, 'Cancelled'),
(511, 41, 25, 24, 22, '2026-02-22 03:50:00', 17.71, 409.34, 'Completed'),
(512, 22, 40, 14, 15, '2025-05-28 03:59:00', 29.84, 689.94, 'Completed'),
(513, 103, 15, 21, 23, '2026-09-07 23:14:00', 21.21, 374.1, 'Completed'),
(514, 65, 20, 19, 17, '2025-10-29 22:39:00', 22.32, 439.23, 'Completed'),
(515, 74, 32, 10, 9, '2026-04-10 18:34:00', 21.97, 516.41, 'Completed'),
(516, 47, 30, 8, 11, '2026-06-28 18:52:00', 11.35, 245.5, 'Completed'),
(517, 82, 14, 19, 18, '2026-04-16 16:24:00', 24.42, 412.24, 'Completed'),
(518, 60, 32, 24, 22, '2026-04-17 07:46:00', 8.03, 172.64, 'Cancelled'),
(519, 85, 36, 7, 10, '2026-07-24 20:31:00', 30.25, 443.47, 'Completed'),
(520, 53, 24, 4, 2, '2025-06-22 03:07:00', 26.03, 653.77, 'Completed'),
(521, 43, 38, 18, 20, '2025-06-08 23:58:00', 7.12, 218.31, 'Completed'),
(522, 48, 8, 16, 15, '2025-12-13 00:40:00', 33.76, 811.4, 'Completed'),
(523, 83, 39, 6, 1, '2026-05-19 04:33:00', 23.9, 409.36, 'Cancelled'),
(524, 82, 24, 5, 2, '2026-09-17 18:28:00', 1.47, 84.59, 'Completed'),
(525, 97, 16, 13, 16, '2025-11-16 19:23:00', 30.93, 705.74, 'Completed'),
(526, 61, 27, 15, 12, '2026-08-24 13:26:00', 10.02, 178.22, 'Completed'),
(527, 89, 2, 6, 2, '2026-04-05 02:46:00', 22.87, 325.28, 'Completed'),
(528, 32, 34, 11, 10, '2026-08-01 10:25:00', 16.46, 420.05, 'Cancelled'),
(529, 88, 38, 14, 13, '2025-03-03 16:58:00', 7.35, 215.5, 'Completed'),
(530, 81, 15, 4, 2, '2025-07-10 20:59:00', 6.9, 166.01, 'Completed'),
(531, 73, 8, 6, 5, '2025-11-14 02:57:00', 32.58, 764.38, 'Completed'),
(532, 37, 32, 18, 20, '2026-09-16 19:35:00', 8.49, 235.84, 'Completed'),
(533, 34, 16, 24, 21, '2025-09-27 09:53:00', 23.08, 350.71, 'Completed'),
(534, 92, 25, 19, 17, '2025-03-11 15:07:00', 2.96, 118.59, 'Completed'),
(535, 86, 39, 1, 3, '2026-01-03 15:30:00', 11.42, 241.13, 'Completed'),
(536, 6, 38, 9, 8, '2026-01-03 01:36:00', 12.66, 273.03, 'Completed'),
(537, 41, 3, 10, 9, '2026-06-29 19:09:00', 15.74, 409.4, 'Completed'),
(538, 56, 11, 15, 13, '2026-02-09 21:07:00', 23.42, 555.37, 'Cancelled'),
(539, 7, 15, 7, 10, '2025-07-09 17:44:00', 16.99, 277.53, 'Completed'),
(540, 59, 32, 6, 2, '2025-04-01 07:00:00', 8.09, 174.66, 'Completed'),
(541, 28, 38, 5, 6, '2025-05-12 17:40:00', 3.8, 130.63, 'Completed'),
(542, 51, 24, 21, 22, '2025-04-23 05:25:00', 16.76, 393.45, 'Completed'),
(543, 77, 1, 12, 15, '2025-08-25 20:18:00', 34.99, 850.66, 'Pending'),
(544, 103, 37, 8, 7, '2026-08-07 22:14:00', 12.12, 203.52, 'Completed'),
(545, 23, 16, 17, 20, '2026-09-13 21:49:00', 14.33, 291.16, 'Completed'),
(546, 116, 39, 9, 7, '2026-08-30 03:10:00', 7.96, 188.07, 'Completed'),
(547, 104, 24, 22, 24, '2026-04-05 12:02:00', 2.57, 91.38, 'Completed'),
(548, 68, 34, 3, 4, '2025-11-15 17:20:00', 28.29, 491.46, 'Completed'),
(549, 38, 37, 5, 1, '2025-02-03 02:05:00', 18.46, 363.01, 'Completed'),
(550, 75, 6, 21, 24, '2026-06-24 11:27:00', 7.27, 153.14, 'Completed'),
(551, 76, 30, 19, 18, '2026-09-27 17:51:00', 8.33, 157.78, 'Cancelled'),
(552, 34, 7, 17, 20, '2025-10-15 19:58:00', 7.0, 174.08, 'Completed'),
(553, 78, 32, 16, 14, '2026-05-19 04:11:00', 24.53, 460.63, 'Completed'),
(554, 90, 13, 2, 4, '2026-04-18 13:30:00', 9.37, 257.12, 'Completed'),
(555, 3, 8, 8, 10, '2025-12-20 10:48:00', 30.26, 625.63, 'Completed'),
(556, 2, 7, 20, 18, '2026-06-21 23:22:00', 25.91, 671.54, 'Completed'),
(557, 120, 32, 7, 11, '2025-11-04 13:03:00', 19.9, 352.76, 'Completed'),
(558, 58, 28, 2, 3, '2026-06-14 01:25:00', 12.82, 239.55, 'Completed'),
(559, 17, 19, 20, 19, '2026-04-21 09:16:00', 28.1, 656.88, 'Completed'),
(560, 17, 12, 8, 10, '2025-03-15 17:25:00', 33.08, 642.95, 'Cancelled'),
(561, 3, 23, 14, 13, '2025-05-08 11:21:00', 31.43, 439.22, 'Cancelled'),
(562, 15, 40, 7, 8, '2025-12-21 09:50:00', 12.7, 256.54, 'Completed'),
(563, 78, 7, 4, 6, '2026-09-06 01:58:00', 34.14, 779.91, 'Completed'),
(564, 112, 14, 13, 14, '2026-05-31 22:03:00', 18.3, 430.47, 'Completed'),
(565, 109, 13, 20, 17, '2025-06-28 21:12:00', 17.21, 315.74, 'Cancelled'),
(566, 48, 27, 13, 16, '2026-07-03 17:14:00', 15.45, 277.7, 'Completed'),
(567, 102, 24, 4, 2, '2026-07-16 01:22:00', 28.45, 713.56, 'Completed'),
(568, 8, 26, 6, 2, '2026-02-23 15:06:00', 22.55, 513.64, 'Completed'),
(569, 90, 36, 14, 16, '2025-01-07 00:06:00', 31.63, 661.24, 'Cancelled'),
(570, 58, 14, 24, 23, '2025-09-09 15:41:00', 27.62, 515.51, 'Cancelled'),
(571, 11, 3, 23, 22, '2026-06-13 06:01:00', 30.94, 614.52, 'Completed'),
(572, 97, 11, 1, 5, '2026-03-08 16:45:00', 29.33, 508.94, 'Completed'),
(573, 34, 33, 12, 16, '2026-07-06 03:50:00', 5.42, 134.42, 'Completed'),
(574, 104, 38, 22, 24, '2025-08-07 02:55:00', 27.73, 620.63, 'Completed'),
(575, 67, 38, 9, 10, '2025-03-13 14:27:00', 15.59, 314.17, 'Completed'),
(576, 61, 14, 17, 18, '2026-05-09 02:19:00', 21.08, 434.23, 'Completed'),
(577, 89, 32, 18, 17, '2026-01-04 13:14:00', 25.24, 392.07, 'Completed'),
(578, 72, 24, 5, 4, '2025-03-22 14:15:00', 20.53, 306.28, 'Completed'),
(579, 63, 2, 8, 10, '2025-02-05 16:14:00', 11.51, 227.27, 'Cancelled'),
(580, 1, 8, 23, 21, '2026-09-27 01:48:00', 17.46, 324.41, 'Completed'),
(581, 17, 9, 24, 22, '2026-05-02 02:31:00', 30.48, 534.71, 'Completed'),
(582, 44, 35, 6, 4, '2026-06-21 03:00:00', 4.19, 108.61, 'Completed'),
(583, 83, 8, 21, 24, '2026-03-27 18:38:00', 26.81, 679.7, 'Completed'),
(584, 24, 2, 13, 16, '2026-08-28 09:53:00', 31.2, 590.72, 'Completed'),
(585, 44, 28, 10, 7, '2026-09-19 05:26:00', 14.11, 234.73, 'Completed'),
(586, 20, 20, 18, 17, '2026-03-24 16:44:00', 7.33, 200.7, 'Pending'),
(587, 39, 25, 3, 2, '2025-10-28 20:36:00', 9.92, 281.13, 'Cancelled'),
(588, 7, 13, 11, 8, '2025-12-26 05:26:00', 18.25, 476.91, 'Completed'),
(589, 4, 27, 7, 9, '2026-02-08 17:10:00', 24.02, 409.24, 'Pending'),
(590, 72, 9, 16, 15, '2025-11-22 00:06:00', 22.69, 377.68, 'Completed'),
(591, 101, 16, 24, 23, '2025-11-26 04:45:00', 28.67, 724.7, 'Completed'),
(592, 35, 39, 15, 14, '2026-09-06 16:40:00', 20.98, 430.24, 'Completed'),
(593, 51, 8, 11, 9, '2026-10-02 19:02:00', 21.83, 562.77, 'Completed'),
(594, 82, 17, 19, 17, '2026-04-28 12:07:00', 12.75, 273.35, 'Pending'),
(595, 77, 22, 6, 2, '2026-04-16 23:24:00', 21.78, 312.48, 'Cancelled'),
(596, 53, 36, 20, 19, '2025-03-01 08:10:00', 23.14, 349.21, 'Cancelled'),
(597, 87, 8, 15, 14, '2025-10-09 20:57:00', 27.16, 603.1, 'Completed'),
(598, 29, 2, 14, 13, '2025-03-07 18:16:00', 22.33, 534.58, 'Cancelled'),
(599, 47, 3, 15, 13, '2025-01-06 10:42:00', 28.95, 535.0, 'Completed'),
(600, 87, 39, 22, 21, '2026-03-05 12:55:00', 3.4, 101.39, 'Completed'),
(601, 89, 35, 23, 24, '2026-02-13 02:44:00', 1.27, 71.75, 'Cancelled'),
(602, 84, 4, 15, 16, '2025-07-19 19:07:00', 18.72, 385.97, 'Completed'),
(603, 69, 29, 12, 15, '2025-05-22 23:01:00', 30.95, 721.37, 'Completed'),
(604, 26, 11, 14, 12, '2026-04-02 02:03:00', 2.14, 86.77, 'Completed'),
(605, 32, 7, 18, 20, '2026-08-30 11:17:00', 12.48, 318.69, 'Completed'),
(606, 75, 8, 1, 6, '2025-10-03 01:27:00', 29.85, 431.49, 'Completed'),
(607, 81, 28, 1, 6, '2026-02-12 11:44:00', 29.93, 553.43, 'Completed'),
(608, 59, 25, 20, 19, '2026-03-28 03:50:00', 23.2, 516.54, 'Completed'),
(609, 2, 39, 5, 2, '2026-02-22 15:36:00', 18.4, 349.27, 'Completed'),
(610, 8, 9, 16, 15, '2026-01-09 21:31:00', 26.7, 470.1, 'Pending'),
(611, 114, 35, 8, 10, '2025-08-14 00:28:00', 11.04, 311.02, 'Completed'),
(612, 55, 23, 8, 11, '2026-07-27 01:28:00', 7.6, 184.59, 'Completed'),
(613, 79, 20, 19, 17, '2025-03-18 14:20:00', 27.87, 398.55, 'Completed'),
(614, 80, 14, 10, 9, '2026-08-12 02:05:00', 8.14, 165.68, 'Completed'),
(615, 19, 19, 18, 19, '2026-03-03 17:36:00', 13.36, 366.68, 'Cancelled'),
(616, 23, 15, 13, 14, '2026-09-10 09:44:00', 7.23, 138.62, 'Completed'),
(617, 84, 8, 13, 14, '2025-11-29 10:44:00', 28.56, 619.23, 'Completed'),
(618, 102, 13, 11, 10, '2026-05-21 20:42:00', 21.46, 559.11, 'Completed'),
(619, 38, 10, 13, 12, '2026-04-04 14:35:00', 30.7, 732.09, 'Cancelled'),
(620, 114, 32, 7, 10, '2026-07-31 05:40:00', 3.39, 111.37, 'Completed'),
(621, 68, 31, 20, 18, '2026-02-28 10:58:00', 32.34, 664.71, 'Completed'),
(622, 58, 16, 18, 20, '2025-11-06 17:48:00', 20.51, 526.36, 'Cancelled'),
(623, 71, 6, 7, 9, '2025-11-20 22:17:00', 8.98, 162.19, 'Completed'),
(624, 41, 18, 17, 20, '2025-11-18 21:03:00', 23.01, 425.27, 'Completed'),
(625, 101, 18, 7, 11, '2025-02-22 04:54:00', 19.66, 364.66, 'Completed'),
(626, 25, 39, 11, 9, '2025-01-07 11:08:00', 10.73, 223.39, 'Completed'),
(627, 61, 33, 10, 8, '2025-06-15 11:49:00', 8.29, 172.73, 'Completed'),
(628, 109, 13, 20, 17, '2025-11-16 16:30:00', 20.08, 381.25, 'Completed'),
(629, 44, 15, 20, 19, '2026-07-03 07:05:00', 27.52, 557.78, 'Completed'),
(630, 20, 22, 24, 22, '2025-05-29 22:44:00', 3.35, 105.73, 'Pending'),
(631, 61, 7, 16, 15, '2026-04-11 13:23:00', 4.35, 107.65, 'Cancelled'),
(632, 5, 39, 17, 20, '2025-05-26 03:45:00', 33.75, 569.95, 'Completed'),
(633, 67, 1, 9, 10, '2025-10-13 01:03:00', 4.94, 141.08, 'Completed'),
(634, 17, 14, 15, 16, '2025-04-26 20:54:00', 32.94, 677.5, 'Completed'),
(635, 106, 26, 22, 23, '2025-08-28 17:47:00', 30.92, 591.79, 'Cancelled'),
(636, 95, 6, 15, 14, '2026-05-26 04:55:00', 27.98, 517.07, 'Cancelled'),
(637, 109, 12, 18, 17, '2026-03-27 01:43:00', 16.67, 432.24, 'Completed'),
(638, 31, 11, 16, 14, '2026-05-01 16:40:00', 24.79, 562.38, 'Cancelled'),
(639, 53, 36, 3, 1, '2026-07-05 07:31:00', 27.11, 481.38, 'Completed'),
(640, 10, 30, 19, 20, '2025-10-19 01:00:00', 14.61, 227.2, 'Cancelled'),
(641, 42, 30, 20, 17, '2025-03-02 08:38:00', 9.39, 269.73, 'Completed'),
(642, 78, 7, 9, 7, '2026-01-25 13:45:00', 6.89, 188.19, 'Completed'),
(643, 92, 3, 22, 24, '2026-05-23 14:27:00', 22.66, 464.1, 'Completed'),
(644, 7, 25, 8, 9, '2025-06-23 22:47:00', 1.74, 71.46, 'Completed'),
(645, 113, 7, 8, 7, '2025-10-30 22:32:00', 28.77, 506.64, 'Completed'),
(646, 51, 28, 2, 6, '2025-03-19 08:28:00', 7.07, 168.96, 'Completed'),
(647, 84, 40, 12, 16, '2026-10-08 00:32:00', 11.39, 268.53, 'Completed'),
(648, 22, 17, 5, 3, '2026-04-05 15:19:00', 24.11, 620.65, 'Completed'),
(649, 109, 31, 3, 1, '2026-03-20 08:53:00', 16.37, 346.83, 'Cancelled'),
(650, 65, 38, 2, 1, '2026-03-26 01:28:00', 5.39, 129.97, 'Completed'),
(651, 64, 19, 8, 10, '2025-05-30 01:53:00', 9.25, 241.51, 'Completed'),
(652, 67, 27, 12, 13, '2026-09-09 23:15:00', 12.78, 234.92, 'Completed'),
(653, 78, 25, 23, 21, '2025-11-19 08:49:00', 3.38, 110.5, 'Completed'),
(654, 27, 9, 2, 5, '2026-02-04 21:47:00', 32.7, 535.13, 'Cancelled'),
(655, 40, 11, 8, 10, '2025-05-09 17:26:00', 11.44, 266.41, 'Completed'),
(656, 51, 25, 10, 11, '2025-11-05 01:10:00', 26.04, 600.07, 'Completed'),
(657, 77, 35, 11, 8, '2025-07-07 14:29:00', 11.54, 227.7, 'Completed'),
(658, 118, 13, 1, 5, '2026-06-17 02:07:00', 17.81, 461.56, 'Completed'),
(659, 10, 27, 1, 4, '2026-02-17 02:43:00', 26.99, 683.86, 'Completed'),
(660, 84, 25, 18, 17, '2025-12-15 02:51:00', 28.68, 611.31, 'Completed'),
(661, 88, 10, 13, 16, '2025-01-10 05:36:00', 4.32, 138.73, 'Completed'),
(662, 117, 13, 18, 20, '2025-07-04 09:14:00', 18.12, 383.38, 'Completed'),
(663, 14, 37, 13, 14, '2026-06-30 11:00:00', 26.49, 590.08, 'Completed'),
(664, 100, 27, 24, 23, '2025-07-30 05:06:00', 6.97, 164.98, 'Completed'),
(665, 73, 14, 8, 7, '2026-07-01 07:43:00', 26.86, 455.91, 'Completed'),
(666, 14, 11, 3, 1, '2025-10-03 07:17:00', 3.37, 91.64, 'Completed'),
(667, 35, 1, 21, 24, '2025-06-03 22:41:00', 1.45, 77.89, 'Completed'),
(668, 44, 24, 14, 13, '2025-09-21 06:36:00', 13.99, 227.49, 'Completed'),
(669, 93, 9, 5, 1, '2026-09-26 00:58:00', 33.35, 750.93, 'Completed'),
(670, 66, 27, 7, 9, '2025-01-13 08:38:00', 30.72, 776.07, 'Completed'),
(671, 102, 6, 15, 16, '2026-04-25 15:18:00', 31.8, 711.8, 'Cancelled'),
(672, 25, 10, 21, 24, '2025-12-29 19:52:00', 11.39, 278.67, 'Cancelled'),
(673, 112, 30, 10, 7, '2025-12-18 08:30:00', 9.34, 185.8, 'Completed'),
(674, 4, 11, 15, 14, '2025-06-10 17:21:00', 23.71, 605.24, 'Completed'),
(675, 82, 32, 6, 3, '2026-09-28 04:15:00', 20.67, 527.19, 'Completed'),
(676, 84, 36, 18, 17, '2025-07-08 21:59:00', 4.16, 104.37, 'Completed'),
(677, 49, 37, 3, 1, '2026-03-06 22:02:00', 29.83, 758.71, 'Completed'),
(678, 67, 39, 22, 21, '2025-10-16 02:35:00', 30.01, 523.89, 'Completed'),
(679, 37, 10, 5, 3, '2025-08-14 04:16:00', 24.47, 423.94, 'Completed'),
(680, 8, 22, 8, 11, '2026-05-26 06:30:00', 32.4, 740.52, 'Completed'),
(681, 3, 36, 19, 18, '2026-05-09 21:08:00', 12.97, 266.55, 'Completed'),
(682, 90, 36, 17, 20, '2025-08-24 18:08:00', 20.82, 500.98, 'Completed'),
(683, 38, 10, 8, 11, '2026-06-20 16:37:00', 13.44, 349.36, 'Completed'),
(684, 19, 25, 18, 17, '2025-03-12 04:33:00', 17.22, 451.93, 'Completed'),
(685, 81, 26, 7, 11, '2025-06-25 15:15:00', 11.43, 268.93, 'Completed'),
(686, 100, 30, 19, 20, '2026-04-21 21:25:00', 1.59, 71.31, 'Completed'),
(687, 76, 37, 24, 22, '2026-05-21 09:44:00', 28.05, 447.56, 'Completed'),
(688, 13, 21, 6, 5, '2025-05-15 21:11:00', 24.89, 466.3, 'Completed'),
(689, 97, 14, 2, 5, '2026-05-22 11:46:00', 19.95, 481.04, 'Completed'),
(690, 72, 17, 1, 6, '2026-01-04 19:34:00', 33.86, 526.05, 'Completed'),
(691, 85, 35, 18, 19, '2025-12-24 09:06:00', 18.87, 499.71, 'Completed'),
(692, 31, 3, 8, 9, '2026-09-16 15:10:00', 33.56, 695.22, 'Cancelled'),
(693, 36, 9, 24, 21, '2026-02-05 15:18:00', 14.1, 372.1, 'Completed'),
(694, 87, 28, 11, 8, '2025-02-21 15:05:00', 10.31, 252.05, 'Completed'),
(695, 78, 11, 18, 20, '2026-07-28 21:31:00', 2.08, 90.03, 'Completed'),
(696, 9, 22, 3, 6, '2026-07-21 19:46:00', 30.57, 499.66, 'Completed'),
(697, 29, 25, 1, 2, '2026-01-19 14:49:00', 11.56, 302.66, 'Completed'),
(698, 71, 18, 21, 24, '2025-05-05 14:01:00', 26.61, 427.01, 'Completed'),
(699, 92, 10, 8, 10, '2026-02-18 12:50:00', 2.99, 111.91, 'Completed'),
(700, 24, 29, 15, 14, '2025-07-21 02:21:00', 18.8, 437.69, 'Pending'),
(701, 119, 15, 12, 14, '2025-10-24 06:21:00', 29.77, 633.97, 'Completed'),
(702, 22, 37, 1, 3, '2026-02-08 18:38:00', 28.52, 395.9, 'Cancelled'),
(703, 87, 33, 10, 11, '2026-01-11 06:28:00', 24.07, 492.62, 'Completed'),
(704, 92, 28, 23, 21, '2026-06-23 08:39:00', 32.31, 825.12, 'Completed'),
(705, 87, 34, 8, 7, '2025-09-25 12:40:00', 18.56, 484.86, 'Cancelled'),
(706, 49, 11, 12, 14, '2026-05-10 17:29:00', 19.42, 461.65, 'Completed'),
(707, 95, 37, 18, 20, '2026-04-14 10:46:00', 31.4, 779.26, 'Completed'),
(708, 46, 7, 3, 2, '2025-10-21 00:38:00', 4.63, 132.9, 'Completed'),
(709, 53, 8, 17, 20, '2026-07-15 13:04:00', 8.84, 198.02, 'Completed'),
(710, 69, 18, 4, 6, '2025-04-29 02:15:00', 26.45, 369.24, 'Completed'),
(711, 96, 22, 2, 6, '2025-12-16 06:17:00', 34.42, 512.11, 'Pending'),
(712, 63, 36, 18, 20, '2026-07-02 04:14:00', 31.0, 608.69, 'Completed'),
(713, 102, 2, 8, 9, '2025-12-31 08:08:00', 24.33, 357.15, 'Completed'),
(714, 38, 19, 17, 18, '2025-06-30 15:41:00', 25.85, 418.16, 'Completed'),
(715, 86, 28, 10, 7, '2026-05-26 19:23:00', 21.86, 361.81, 'Completed'),
(716, 119, 10, 17, 19, '2025-05-26 15:01:00', 2.92, 99.31, 'Completed'),
(717, 29, 22, 20, 17, '2026-01-07 12:30:00', 2.95, 89.3, 'Completed'),
(718, 115, 4, 7, 11, '2025-02-08 05:02:00', 12.07, 236.17, 'Completed'),
(719, 47, 22, 12, 16, '2026-05-03 08:42:00', 19.85, 493.52, 'Completed'),
(720, 68, 39, 13, 14, '2025-06-03 04:35:00', 4.15, 105.1, 'Completed'),
(721, 114, 13, 10, 7, '2025-02-24 18:36:00', 22.12, 395.46, 'Pending'),
(722, 61, 13, 22, 21, '2025-04-04 08:01:00', 19.81, 347.75, 'Completed'),
(723, 9, 31, 17, 20, '2026-03-13 12:58:00', 33.9, 574.63, 'Completed'),
(724, 64, 35, 21, 24, '2025-11-16 00:08:00', 14.18, 352.78, 'Completed'),
(725, 28, 38, 5, 4, '2026-01-03 02:51:00', 18.95, 346.4, 'Completed'),
(726, 6, 35, 9, 7, '2026-04-12 00:05:00', 31.07, 768.56, 'Completed'),
(727, 69, 8, 6, 3, '2026-04-06 22:56:00', 13.68, 227.83, 'Completed'),
(728, 8, 1, 13, 14, '2025-05-09 22:40:00', 1.73, 84.41, 'Completed'),
(729, 112, 39, 22, 24, '2025-06-10 21:56:00', 8.09, 208.22, 'Completed'),
(730, 19, 31, 4, 2, '2025-12-01 18:25:00', 30.35, 482.98, 'Completed'),
(731, 21, 12, 18, 17, '2025-04-15 18:14:00', 9.49, 267.41, 'Completed'),
(732, 78, 7, 20, 17, '2025-03-22 09:00:00', 27.0, 582.81, 'Cancelled'),
(733, 99, 6, 13, 12, '2026-08-01 06:12:00', 33.57, 495.68, 'Pending'),
(734, 95, 22, 2, 6, '2025-12-17 02:02:00', 31.36, 733.2, 'Completed'),
(735, 81, 35, 1, 6, '2025-03-17 02:49:00', 4.67, 155.72, 'Completed'),
(736, 4, 15, 20, 17, '2025-09-15 12:32:00', 8.83, 249.1, 'Completed'),
(737, 22, 8, 7, 9, '2025-09-18 10:24:00', 12.48, 253.75, 'Completed'),
(738, 43, 39, 10, 8, '2026-05-02 03:26:00', 22.32, 394.71, 'Completed'),
(739, 104, 5, 2, 6, '2025-08-22 10:52:00', 16.3, 401.46, 'Completed'),
(740, 19, 6, 13, 16, '2026-07-14 03:39:00', 11.99, 254.86, 'Completed'),
(741, 50, 27, 24, 23, '2026-01-24 22:19:00', 19.32, 335.19, 'Completed'),
(742, 90, 6, 9, 7, '2025-05-29 06:34:00', 1.78, 83.29, 'Pending'),
(743, 18, 8, 3, 6, '2026-09-11 07:00:00', 27.52, 426.26, 'Cancelled'),
(744, 107, 36, 18, 17, '2026-08-27 01:14:00', 26.45, 404.61, 'Completed'),
(745, 7, 7, 21, 22, '2026-09-03 01:16:00', 6.55, 140.15, 'Completed'),
(746, 20, 12, 18, 19, '2026-01-20 07:51:00', 11.32, 241.74, 'Completed'),
(747, 20, 4, 5, 2, '2026-01-02 17:43:00', 14.6, 299.42, 'Completed'),
(748, 40, 15, 18, 20, '2025-03-09 04:42:00', 34.25, 512.43, 'Completed'),
(749, 78, 5, 20, 18, '2026-04-21 12:45:00', 29.16, 457.6, 'Completed'),
(750, 47, 39, 12, 13, '2025-07-25 17:55:00', 4.8, 119.81, 'Completed'),
(751, 31, 18, 5, 6, '2025-02-02 22:14:00', 27.91, 400.22, 'Completed'),
(752, 51, 33, 9, 10, '2026-06-13 16:19:00', 5.58, 162.14, 'Completed'),
(753, 4, 38, 20, 19, '2026-09-25 21:35:00', 11.01, 202.14, 'Cancelled'),
(754, 114, 6, 8, 11, '2026-07-15 02:12:00', 34.78, 676.72, 'Completed'),
(755, 110, 28, 6, 4, '2025-06-24 08:45:00', 21.83, 331.61, 'Completed'),
(756, 13, 1, 9, 7, '2025-12-30 13:07:00', 11.8, 323.86, 'Completed'),
(757, 23, 30, 15, 14, '2026-07-10 22:56:00', 23.18, 367.23, 'Cancelled'),
(758, 6, 24, 15, 16, '2026-09-17 07:10:00', 24.2, 468.42, 'Completed'),
(759, 113, 3, 21, 23, '2026-07-30 22:34:00', 28.96, 400.28, 'Completed'),
(760, 29, 25, 17, 18, '2025-12-06 11:48:00', 19.29, 470.9, 'Completed'),
(761, 99, 28, 10, 9, '2025-02-17 04:43:00', 34.88, 672.1, 'Completed'),
(762, 19, 14, 16, 12, '2026-03-14 22:35:00', 3.31, 121.83, 'Completed'),
(763, 98, 28, 14, 13, '2025-03-03 02:51:00', 10.46, 185.78, 'Completed'),
(764, 24, 4, 4, 3, '2026-07-03 16:42:00', 7.91, 234.33, 'Completed'),
(765, 46, 37, 17, 19, '2026-07-25 11:10:00', 7.91, 213.52, 'Cancelled'),
(766, 19, 21, 12, 13, '2025-12-01 05:38:00', 18.08, 335.61, 'Cancelled'),
(767, 87, 27, 16, 12, '2025-11-25 08:05:00', 30.18, 641.88, 'Pending'),
(768, 82, 38, 1, 2, '2026-06-28 06:11:00', 15.4, 335.72, 'Pending'),
(769, 22, 39, 18, 20, '2025-06-02 23:52:00', 34.04, 694.11, 'Pending'),
(770, 2, 24, 12, 14, '2025-08-12 18:36:00', 30.53, 672.56, 'Completed'),
(771, 67, 22, 2, 4, '2025-11-09 04:32:00', 19.88, 327.36, 'Completed'),
(772, 82, 19, 21, 24, '2026-08-11 02:49:00', 4.23, 101.59, 'Cancelled'),
(773, 14, 32, 21, 23, '2025-11-20 15:16:00', 28.44, 619.16, 'Completed'),
(774, 26, 31, 3, 4, '2025-10-28 22:33:00', 23.0, 542.56, 'Cancelled'),
(775, 48, 15, 23, 22, '2026-10-03 18:14:00', 11.59, 314.62, 'Completed'),
(776, 2, 2, 9, 11, '2025-09-02 06:07:00', 20.54, 402.47, 'Completed'),
(777, 55, 9, 18, 20, '2025-08-20 21:38:00', 15.98, 260.86, 'Completed'),
(778, 108, 36, 9, 8, '2025-03-10 03:44:00', 15.98, 362.36, 'Completed'),
(779, 74, 25, 6, 2, '2025-11-27 15:05:00', 27.48, 441.28, 'Completed'),
(780, 99, 17, 3, 1, '2025-04-15 22:33:00', 22.78, 481.73, 'Completed'),
(781, 16, 7, 9, 11, '2025-05-12 18:41:00', 17.91, 342.59, 'Completed'),
(782, 63, 5, 10, 11, '2026-10-11 02:52:00', 31.9, 742.31, 'Completed'),
(783, 85, 37, 21, 24, '2025-09-07 21:02:00', 17.56, 390.1, 'Pending'),
(784, 70, 1, 11, 9, '2025-03-30 19:00:00', 2.2, 77.01, 'Completed'),
(785, 42, 9, 7, 8, '2025-07-15 02:29:00', 7.93, 153.91, 'Completed'),
(786, 119, 13, 13, 16, '2026-05-16 13:11:00', 25.45, 649.16, 'Cancelled'),
(787, 22, 14, 20, 18, '2025-11-05 19:20:00', 10.38, 214.26, 'Completed'),
(788, 115, 5, 18, 17, '2026-01-08 14:36:00', 15.05, 339.66, 'Completed'),
(789, 102, 12, 13, 12, '2025-06-06 22:36:00', 13.77, 344.05, 'Completed'),
(790, 60, 37, 13, 12, '2025-10-09 00:41:00', 8.37, 172.28, 'Completed'),
(791, 104, 5, 24, 23, '2026-07-05 21:34:00', 28.69, 462.5, 'Completed'),
(792, 16, 8, 18, 19, '2025-08-27 06:33:00', 9.19, 162.63, 'Completed'),
(793, 37, 9, 17, 19, '2026-01-20 08:58:00', 22.99, 345.04, 'Completed'),
(794, 97, 23, 17, 19, '2026-07-19 07:21:00', 21.9, 416.17, 'Completed'),
(795, 80, 7, 2, 1, '2026-08-25 07:53:00', 4.75, 125.4, 'Completed'),
(796, 105, 35, 6, 1, '2025-07-09 08:22:00', 2.66, 83.45, 'Cancelled'),
(797, 34, 22, 24, 22, '2026-05-25 00:03:00', 5.86, 152.72, 'Completed'),
(798, 82, 29, 5, 6, '2025-06-25 09:27:00', 23.55, 608.52, 'Completed'),
(799, 92, 6, 16, 13, '2026-04-26 11:15:00', 30.13, 662.83, 'Completed'),
(800, 60, 25, 10, 7, '2025-09-06 03:47:00', 21.16, 437.9, 'Completed'),
(801, 109, 33, 2, 6, '2025-09-23 01:08:00', 16.49, 370.66, 'Completed'),
(802, 88, 20, 21, 24, '2025-12-02 21:45:00', 26.38, 442.71, 'Cancelled'),
(803, 24, 18, 4, 5, '2025-11-26 20:28:00', 5.2, 146.74, 'Completed'),
(804, 43, 4, 19, 18, '2025-03-13 11:24:00', 14.13, 376.92, 'Completed'),
(805, 78, 32, 24, 21, '2026-05-12 06:08:00', 9.61, 178.13, 'Completed'),
(806, 69, 7, 13, 15, '2025-10-13 15:05:00', 8.63, 238.9, 'Completed'),
(807, 91, 39, 12, 16, '2025-05-16 00:29:00', 24.88, 490.9, 'Completed'),
(808, 22, 12, 15, 13, '2025-01-10 12:33:00', 15.66, 241.83, 'Completed'),
(809, 77, 23, 17, 18, '2026-09-29 02:36:00', 4.9, 156.95, 'Completed'),
(810, 100, 7, 3, 6, '2025-11-26 20:02:00', 13.06, 292.24, 'Completed'),
(811, 91, 22, 24, 21, '2025-07-16 19:29:00', 25.81, 366.14, 'Completed'),
(812, 4, 16, 24, 22, '2025-05-31 11:29:00', 7.75, 231.8, 'Completed'),
(813, 113, 34, 9, 11, '2026-10-09 20:50:00', 21.11, 542.77, 'Completed'),
(814, 107, 40, 4, 6, '2026-02-17 21:08:00', 27.98, 482.6, 'Pending'),
(815, 2, 32, 10, 8, '2026-01-17 05:20:00', 22.28, 494.97, 'Pending'),
(816, 39, 32, 12, 14, '2025-01-12 14:29:00', 8.55, 237.29, 'Completed'),
(817, 7, 17, 9, 11, '2026-07-27 01:28:00', 23.69, 552.86, 'Cancelled'),
(818, 92, 18, 8, 10, '2026-03-03 09:32:00', 11.03, 186.61, 'Cancelled'),
(819, 32, 25, 20, 17, '2025-07-10 11:51:00', 21.38, 351.02, 'Cancelled'),
(820, 113, 21, 22, 23, '2026-07-14 05:50:00', 5.79, 157.99, 'Completed'),
(821, 70, 12, 20, 17, '2025-04-12 04:22:00', 24.66, 495.01, 'Completed'),
(822, 60, 2, 21, 22, '2025-03-06 15:24:00', 21.99, 393.67, 'Completed'),
(823, 113, 19, 4, 2, '2025-10-21 15:55:00', 16.84, 406.27, 'Completed'),
(824, 43, 39, 3, 5, '2025-12-17 20:15:00', 30.41, 459.24, 'Completed'),
(825, 18, 15, 9, 11, '2026-06-08 21:55:00', 1.42, 75.3, 'Pending'),
(826, 89, 13, 1, 6, '2025-04-22 16:15:00', 5.29, 119.63, 'Completed'),
(827, 8, 8, 15, 16, '2025-05-15 06:24:00', 29.65, 600.32, 'Cancelled'),
(828, 88, 29, 21, 22, '2025-04-17 17:50:00', 7.45, 212.58, 'Completed'),
(829, 62, 19, 12, 15, '2025-09-25 17:43:00', 14.42, 343.76, 'Completed'),
(830, 59, 8, 24, 21, '2026-02-27 23:38:00', 23.0, 572.53, 'Completed'),
(831, 18, 30, 19, 17, '2025-04-26 12:44:00', 30.13, 593.5, 'Completed'),
(832, 84, 10, 16, 14, '2025-12-01 20:01:00', 27.79, 476.3, 'Completed'),
(833, 49, 31, 22, 23, '2026-06-01 03:56:00', 27.41, 551.75, 'Cancelled'),
(834, 76, 38, 16, 15, '2025-02-19 10:52:00', 30.0, 467.3, 'Completed'),
(835, 98, 15, 7, 8, '2026-06-15 11:34:00', 26.75, 505.84, 'Cancelled'),
(836, 15, 3, 4, 3, '2026-03-18 21:56:00', 2.2, 81.0, 'Completed'),
(837, 72, 13, 9, 10, '2025-11-15 20:07:00', 8.82, 234.39, 'Completed'),
(838, 4, 7, 7, 8, '2025-01-05 01:30:00', 14.99, 328.2, 'Completed'),
(839, 64, 13, 11, 10, '2025-12-31 22:59:00', 22.1, 463.37, 'Completed'),
(840, 73, 6, 11, 9, '2025-03-15 17:34:00', 8.99, 222.77, 'Completed'),
(841, 50, 23, 2, 3, '2025-02-24 16:49:00', 9.36, 220.47, 'Completed'),
(842, 75, 31, 12, 16, '2025-09-04 09:46:00', 7.98, 230.8, 'Completed'),
(843, 31, 32, 5, 6, '2026-05-28 05:24:00', 28.49, 510.12, 'Cancelled'),
(844, 77, 40, 5, 4, '2025-04-05 12:33:00', 2.61, 82.43, 'Completed'),
(845, 3, 4, 2, 5, '2026-03-20 01:59:00', 24.25, 555.74, 'Cancelled'),
(846, 7, 25, 18, 20, '2026-05-26 22:45:00', 5.86, 151.12, 'Completed'),
(847, 30, 6, 21, 24, '2025-10-29 00:50:00', 31.23, 722.01, 'Completed'),
(848, 10, 4, 10, 8, '2025-07-26 00:43:00', 13.02, 308.61, 'Completed'),
(849, 85, 5, 3, 5, '2025-05-31 03:40:00', 26.05, 474.19, 'Completed'),
(850, 38, 16, 23, 22, '2026-05-24 08:26:00', 4.73, 126.44, 'Completed'),
(851, 117, 9, 22, 24, '2026-06-25 11:47:00', 5.35, 160.74, 'Completed'),
(852, 15, 2, 17, 18, '2025-07-22 15:49:00', 11.35, 317.65, 'Completed'),
(853, 50, 29, 2, 6, '2025-10-04 11:13:00', 15.77, 249.13, 'Completed'),
(854, 97, 22, 16, 13, '2026-07-06 15:56:00', 25.73, 550.66, 'Completed'),
(855, 97, 4, 5, 4, '2026-06-10 11:34:00', 10.91, 310.65, 'Cancelled'),
(856, 55, 37, 23, 21, '2025-10-05 21:32:00', 34.75, 566.34, 'Completed'),
(857, 99, 35, 14, 15, '2025-01-29 08:41:00', 13.43, 317.4, 'Completed'),
(858, 109, 12, 20, 17, '2025-11-17 13:58:00', 2.45, 89.95, 'Completed'),
(859, 71, 21, 4, 2, '2025-07-08 02:59:00', 10.53, 286.17, 'Completed'),
(860, 30, 8, 2, 5, '2026-09-19 21:33:00', 11.93, 272.39, 'Completed'),
(861, 3, 23, 21, 23, '2025-06-21 03:37:00', 3.82, 116.18, 'Completed'),
(862, 10, 28, 13, 12, '2025-08-27 00:42:00', 13.38, 367.12, 'Completed'),
(863, 80, 2, 9, 7, '2025-08-01 01:22:00', 32.02, 444.05, 'Cancelled'),
(864, 104, 21, 23, 21, '2025-10-04 02:42:00', 2.3, 97.64, 'Cancelled'),
(865, 84, 6, 2, 5, '2026-01-02 21:13:00', 22.5, 518.17, 'Pending'),
(866, 69, 8, 21, 23, '2025-12-11 04:33:00', 18.79, 346.94, 'Completed'),
(867, 103, 24, 10, 9, '2026-06-30 01:32:00', 24.63, 477.09, 'Pending'),
(868, 113, 27, 12, 14, '2026-02-13 08:41:00', 32.11, 687.06, 'Completed'),
(869, 119, 35, 10, 8, '2026-03-18 04:40:00', 10.9, 221.85, 'Completed'),
(870, 81, 13, 10, 7, '2025-05-02 16:32:00', 10.1, 238.41, 'Completed'),
(871, 4, 11, 2, 5, '2026-09-24 11:49:00', 14.32, 294.42, 'Completed'),
(872, 44, 22, 21, 23, '2025-02-03 04:35:00', 32.32, 806.26, 'Completed'),
(873, 90, 9, 11, 7, '2025-04-22 02:52:00', 21.26, 399.48, 'Cancelled'),
(874, 49, 21, 18, 19, '2026-06-11 09:10:00', 33.13, 486.08, 'Completed'),
(875, 75, 33, 19, 18, '2025-10-07 22:04:00', 7.23, 149.18, 'Completed'),
(876, 13, 23, 13, 12, '2025-07-29 20:25:00', 16.04, 412.89, 'Completed'),
(877, 119, 15, 13, 12, '2025-05-31 20:50:00', 18.39, 307.94, 'Completed'),
(878, 63, 2, 13, 14, '2026-02-21 03:50:00', 16.24, 269.47, 'Completed'),
(879, 57, 28, 19, 17, '2026-09-22 18:16:00', 10.61, 262.46, 'Completed'),
(880, 42, 11, 23, 22, '2025-11-27 10:51:00', 18.53, 445.14, 'Completed'),
(881, 41, 13, 21, 23, '2026-04-03 00:36:00', 5.83, 146.28, 'Completed'),
(882, 94, 32, 13, 16, '2026-04-08 11:27:00', 33.34, 793.01, 'Cancelled'),
(883, 1, 28, 4, 5, '2026-03-22 07:47:00', 7.22, 172.87, 'Completed'),
(884, 62, 34, 9, 8, '2026-09-30 10:24:00', 17.6, 429.47, 'Completed'),
(885, 15, 19, 20, 18, '2025-06-30 09:33:00', 5.11, 139.82, 'Completed'),
(886, 100, 31, 20, 19, '2025-06-21 06:28:00', 10.26, 199.6, 'Completed'),
(887, 53, 26, 20, 18, '2025-07-10 02:03:00', 10.27, 262.98, 'Cancelled'),
(888, 105, 3, 15, 16, '2025-06-11 09:40:00', 6.83, 148.86, 'Completed'),
(889, 70, 2, 4, 1, '2026-07-23 13:03:00', 32.03, 729.1, 'Completed'),
(890, 21, 35, 18, 20, '2026-08-07 17:28:00', 13.84, 284.74, 'Completed'),
(891, 14, 33, 20, 17, '2025-04-25 12:49:00', 2.02, 89.55, 'Completed'),
(892, 84, 26, 9, 7, '2025-02-25 23:24:00', 25.61, 591.62, 'Completed'),
(893, 13, 38, 18, 19, '2026-09-18 23:24:00', 12.14, 270.32, 'Completed'),
(894, 61, 25, 15, 12, '2025-06-12 02:09:00', 20.16, 408.85, 'Pending'),
(895, 117, 35, 22, 24, '2025-01-13 18:48:00', 25.79, 653.94, 'Pending'),
(896, 98, 35, 4, 2, '2026-02-26 01:10:00', 14.63, 266.31, 'Pending'),
(897, 48, 31, 21, 23, '2025-08-15 10:18:00', 28.57, 727.39, 'Completed'),
(898, 32, 6, 10, 11, '2026-01-17 09:10:00', 20.35, 350.96, 'Completed'),
(899, 5, 21, 24, 21, '2025-07-15 12:10:00', 26.72, 625.45, 'Completed'),
(900, 66, 36, 1, 4, '2026-05-25 10:22:00', 5.5, 116.9, 'Completed'),
(901, 114, 28, 18, 19, '2026-08-09 02:07:00', 5.93, 183.37, 'Completed'),
(902, 93, 18, 23, 24, '2026-10-10 23:55:00', 23.18, 367.52, 'Completed'),
(903, 48, 34, 23, 22, '2025-12-04 07:25:00', 12.36, 309.08, 'Completed'),
(904, 54, 12, 10, 7, '2025-01-05 07:54:00', 7.54, 203.28, 'Completed'),
(905, 9, 23, 22, 24, '2026-04-04 03:27:00', 7.71, 168.81, 'Completed'),
(906, 120, 17, 22, 21, '2026-03-08 19:07:00', 25.9, 447.82, 'Completed'),
(907, 43, 37, 23, 24, '2026-09-27 17:42:00', 31.93, 513.36, 'Completed'),
(908, 12, 40, 8, 11, '2025-12-13 11:20:00', 12.13, 325.97, 'Cancelled'),
(909, 55, 31, 14, 12, '2025-06-25 13:48:00', 13.95, 281.94, 'Completed'),
(910, 114, 39, 8, 9, '2026-06-03 05:42:00', 15.98, 326.45, 'Completed'),
(911, 23, 2, 15, 14, '2026-06-15 17:18:00', 22.05, 546.47, 'Completed'),
(912, 26, 29, 16, 13, '2025-01-05 08:07:00', 12.3, 332.07, 'Completed'),
(913, 83, 31, 17, 19, '2026-05-29 01:54:00', 22.33, 578.19, 'Completed'),
(914, 78, 30, 18, 20, '2026-07-01 08:04:00', 26.57, 626.28, 'Cancelled'),
(915, 79, 10, 8, 7, '2025-11-02 18:33:00', 5.24, 140.76, 'Cancelled'),
(916, 41, 7, 23, 21, '2026-04-23 06:47:00', 1.76, 88.8, 'Completed'),
(917, 67, 1, 20, 19, '2026-05-03 20:49:00', 7.72, 213.17, 'Completed'),
(918, 78, 13, 24, 21, '2026-04-08 20:40:00', 29.52, 405.38, 'Completed'),
(919, 73, 30, 1, 6, '2025-05-14 03:26:00', 7.48, 192.82, 'Completed'),
(920, 59, 6, 9, 8, '2026-06-29 11:54:00', 5.69, 121.92, 'Completed'),
(921, 107, 13, 13, 16, '2025-08-04 00:18:00', 16.06, 260.53, 'Completed'),
(922, 107, 11, 5, 4, '2025-04-24 15:07:00', 8.32, 219.95, 'Completed'),
(923, 90, 33, 23, 21, '2026-01-10 00:05:00', 9.93, 224.89, 'Completed'),
(924, 18, 30, 23, 22, '2026-02-15 18:35:00', 21.09, 311.65, 'Completed'),
(925, 61, 22, 12, 13, '2025-09-18 22:34:00', 16.98, 291.69, 'Completed'),
(926, 94, 26, 18, 20, '2026-06-11 23:50:00', 12.62, 304.2, 'Completed'),
(927, 30, 33, 4, 6, '2026-07-18 21:53:00', 20.72, 446.1, 'Completed'),
(928, 114, 39, 22, 23, '2026-07-02 17:31:00', 23.62, 556.95, 'Completed'),
(929, 59, 26, 10, 7, '2026-04-25 20:01:00', 31.04, 534.7, 'Completed'),
(930, 20, 36, 12, 15, '2025-04-27 06:29:00', 17.11, 396.33, 'Completed'),
(931, 98, 7, 18, 20, '2026-07-10 21:09:00', 14.72, 284.42, 'Cancelled'),
(932, 87, 28, 24, 23, '2025-02-22 10:17:00', 23.84, 613.64, 'Completed'),
(933, 47, 22, 21, 23, '2026-03-13 13:15:00', 32.11, 684.07, 'Completed'),
(934, 44, 25, 10, 8, '2025-07-27 18:06:00', 24.02, 476.78, 'Completed'),
(935, 107, 7, 17, 18, '2026-05-15 19:51:00', 23.37, 443.87, 'Completed'),
(936, 2, 32, 20, 17, '2025-08-09 20:30:00', 26.28, 401.93, 'Completed'),
(937, 47, 8, 10, 11, '2026-09-26 23:50:00', 6.28, 150.77, 'Completed'),
(938, 56, 4, 19, 17, '2025-03-30 18:15:00', 16.76, 261.19, 'Cancelled'),
(939, 48, 17, 19, 20, '2025-08-04 21:29:00', 2.0, 80.41, 'Completed'),
(940, 77, 8, 12, 15, '2025-07-01 07:04:00', 19.28, 310.52, 'Completed'),
(941, 89, 40, 11, 10, '2025-01-30 20:15:00', 13.8, 239.9, 'Completed'),
(942, 11, 22, 15, 16, '2025-01-17 13:10:00', 26.44, 596.23, 'Completed'),
(943, 74, 17, 16, 13, '2026-05-21 19:01:00', 13.85, 294.8, 'Cancelled'),
(944, 56, 18, 9, 7, '2026-03-17 12:32:00', 7.33, 163.02, 'Completed'),
(945, 36, 18, 19, 17, '2025-06-11 09:54:00', 25.16, 418.66, 'Completed'),
(946, 82, 39, 16, 15, '2025-12-13 13:45:00', 1.62, 76.06, 'Cancelled'),
(947, 57, 10, 20, 17, '2026-01-23 19:34:00', 23.95, 410.89, 'Completed'),
(948, 72, 23, 2, 5, '2025-09-27 02:05:00', 26.58, 512.97, 'Completed'),
(949, 73, 28, 17, 18, '2026-02-10 10:29:00', 34.65, 621.84, 'Completed'),
(950, 16, 7, 18, 17, '2025-03-22 19:26:00', 7.24, 150.7, 'Completed'),
(951, 36, 21, 12, 14, '2026-01-02 00:24:00', 14.46, 372.58, 'Completed'),
(952, 119, 12, 19, 17, '2026-01-24 03:00:00', 26.99, 586.41, 'Cancelled'),
(953, 13, 25, 24, 22, '2025-10-27 00:24:00', 2.18, 82.02, 'Completed'),
(954, 79, 16, 11, 10, '2026-05-14 14:06:00', 13.72, 336.96, 'Completed'),
(955, 59, 24, 8, 10, '2026-06-04 06:57:00', 12.11, 237.9, 'Cancelled'),
(956, 27, 37, 20, 17, '2026-05-14 02:01:00', 34.65, 797.09, 'Completed'),
(957, 112, 11, 10, 7, '2025-01-06 06:17:00', 24.25, 459.25, 'Completed'),
(958, 114, 35, 6, 5, '2026-04-17 10:42:00', 25.36, 487.77, 'Pending'),
(959, 106, 4, 15, 12, '2025-09-22 20:24:00', 32.55, 686.39, 'Completed'),
(960, 98, 38, 6, 2, '2025-09-25 02:25:00', 12.69, 341.31, 'Completed'),
(961, 59, 32, 9, 11, '2025-08-04 06:36:00', 12.38, 265.47, 'Completed'),
(962, 67, 19, 2, 3, '2026-02-15 14:33:00', 11.04, 307.65, 'Completed'),
(963, 20, 9, 11, 9, '2026-09-18 20:41:00', 22.72, 330.28, 'Completed'),
(964, 93, 33, 24, 22, '2026-03-27 14:22:00', 34.07, 722.07, 'Cancelled'),
(965, 65, 21, 23, 22, '2026-09-23 10:06:00', 23.12, 569.03, 'Cancelled'),
(966, 62, 25, 6, 1, '2025-09-07 13:17:00', 8.18, 162.89, 'Completed'),
(967, 108, 34, 8, 9, '2026-04-29 22:30:00', 22.37, 574.0, 'Completed'),
(968, 109, 35, 1, 4, '2026-02-17 21:50:00', 9.47, 254.24, 'Completed'),
(969, 23, 3, 23, 24, '2025-07-22 07:15:00', 7.62, 217.4, 'Completed'),
(970, 30, 16, 24, 22, '2025-03-13 19:23:00', 27.61, 486.96, 'Completed'),
(971, 13, 35, 22, 23, '2025-12-22 00:58:00', 1.52, 76.08, 'Completed'),
(972, 104, 40, 17, 18, '2026-07-04 16:53:00', 10.35, 252.59, 'Completed'),
(973, 34, 35, 9, 11, '2026-05-09 20:09:00', 11.64, 251.15, 'Completed'),
(974, 64, 11, 7, 10, '2026-05-06 07:06:00', 32.47, 612.33, 'Completed'),
(975, 65, 20, 16, 15, '2025-03-17 04:36:00', 32.55, 522.74, 'Completed'),
(976, 110, 11, 22, 24, '2026-01-12 07:54:00', 23.29, 549.92, 'Pending'),
(977, 100, 18, 9, 10, '2026-09-16 17:50:00', 13.73, 265.21, 'Cancelled'),
(978, 107, 21, 19, 18, '2026-02-15 10:08:00', 15.3, 373.54, 'Completed'),
(979, 59, 18, 6, 2, '2025-06-02 03:42:00', 9.85, 266.61, 'Completed'),
(980, 95, 13, 11, 10, '2026-09-16 20:44:00', 3.72, 101.8, 'Completed'),
(981, 100, 25, 18, 20, '2026-03-19 00:56:00', 3.2, 90.55, 'Completed'),
(982, 61, 9, 3, 4, '2026-08-24 11:52:00', 6.28, 147.88, 'Completed'),
(983, 98, 17, 23, 24, '2025-01-17 03:53:00', 27.22, 661.05, 'Completed'),
(984, 24, 21, 18, 20, '2025-09-21 23:58:00', 24.11, 543.02, 'Completed'),
(985, 18, 8, 20, 18, '2026-08-11 05:00:00', 2.82, 101.72, 'Completed'),
(986, 112, 21, 24, 22, '2026-02-23 19:37:00', 3.47, 94.79, 'Completed'),
(987, 109, 6, 24, 23, '2026-04-19 16:36:00', 26.61, 614.28, 'Pending'),
(988, 56, 18, 20, 19, '2025-04-22 01:58:00', 3.67, 122.57, 'Completed'),
(989, 114, 2, 19, 17, '2026-03-31 09:46:00', 1.84, 77.05, 'Cancelled'),
(990, 34, 15, 23, 24, '2025-11-30 13:49:00', 7.97, 224.21, 'Completed'),
(991, 99, 10, 9, 8, '2025-03-15 17:17:00', 21.54, 526.82, 'Completed'),
(992, 42, 21, 8, 11, '2025-08-09 20:04:00', 34.7, 563.41, 'Completed'),
(993, 16, 25, 4, 2, '2025-10-05 06:15:00', 16.02, 280.43, 'Completed'),
(994, 117, 38, 21, 24, '2026-07-06 04:39:00', 33.0, 739.29, 'Completed'),
(995, 103, 33, 15, 14, '2026-01-06 16:47:00', 16.65, 251.25, 'Completed'),
(996, 108, 5, 19, 17, '2026-05-26 20:36:00', 22.95, 432.72, 'Completed'),
(997, 94, 21, 2, 6, '2025-05-10 09:33:00', 5.52, 126.56, 'Completed'),
(998, 48, 40, 18, 20, '2025-05-06 19:15:00', 18.73, 308.78, 'Completed'),
(999, 101, 11, 4, 2, '2025-08-12 02:52:00', 13.81, 355.16, 'Completed'),
(1000, 5, 10, 17, 19, '2025-10-02 19:11:00', 25.62, 409.62, 'Completed'),
(1001, 12, 27, 1, 4, '2025-12-05 10:33:00', 30.14, 605.8, 'Pending'),
(1002, 18, 39, 3, 4, '2025-12-09 02:52:00', 9.88, 206.84, 'Cancelled'),
(1003, 79, 7, 20, 19, '2026-08-29 10:20:00', 7.83, 164.57, 'Cancelled'),
(1004, 29, 6, 6, 4, '2025-07-25 19:32:00', 4.76, 120.04, 'Cancelled'),
(1005, 43, 30, 23, 21, '2025-08-28 01:14:00', 23.55, 496.33, 'Completed'),
(1006, 24, 1, 7, 8, '2025-04-29 03:08:00', 1.6, 78.43, 'Completed'),
(1007, 58, 14, 19, 20, '2025-11-17 13:09:00', 10.64, 275.8, 'Completed'),
(1008, 33, 22, 20, 19, '2025-03-12 12:31:00', 12.77, 282.78, 'Completed'),
(1009, 17, 7, 10, 7, '2025-03-29 20:00:00', 11.2, 301.77, 'Completed'),
(1010, 24, 26, 22, 21, '2026-09-04 22:17:00', 27.43, 444.56, 'Completed'),
(1011, 68, 4, 23, 24, '2025-06-18 00:56:00', 34.9, 538.64, 'Completed'),
(1012, 29, 10, 24, 21, '2025-07-22 23:45:00', 33.96, 620.88, 'Completed'),
(1013, 115, 31, 19, 17, '2026-06-10 15:57:00', 1.21, 68.17, 'Cancelled'),
(1014, 40, 14, 21, 24, '2026-07-05 03:32:00', 6.06, 182.53, 'Completed'),
(1015, 25, 16, 12, 13, '2025-07-21 09:15:00', 14.77, 355.91, 'Completed'),
(1016, 2, 8, 23, 24, '2025-03-16 23:16:00', 21.43, 366.87, 'Completed'),
(1017, 20, 5, 14, 12, '2025-10-06 01:13:00', 9.83, 241.91, 'Cancelled'),
(1018, 22, 32, 13, 12, '2025-03-06 17:55:00', 21.59, 464.28, 'Pending'),
(1019, 47, 16, 20, 18, '2025-02-11 12:04:00', 30.44, 517.63, 'Completed'),
(1020, 46, 6, 1, 4, '2025-06-27 00:15:00', 8.68, 199.34, 'Completed'),
(1021, 78, 37, 20, 17, '2026-03-15 08:48:00', 29.53, 632.1, 'Completed'),
(1022, 75, 39, 20, 19, '2026-06-27 05:45:00', 23.07, 448.72, 'Completed'),
(1023, 86, 2, 11, 8, '2025-01-18 19:57:00', 12.32, 241.05, 'Completed'),
(1024, 46, 23, 13, 14, '2025-11-22 00:32:00', 12.17, 298.14, 'Cancelled'),
(1025, 99, 11, 11, 9, '2026-06-24 14:45:00', 12.98, 332.78, 'Completed'),
(1026, 41, 20, 6, 1, '2026-04-11 21:13:00', 22.22, 487.15, 'Completed'),
(1027, 104, 29, 13, 16, '2025-08-24 06:38:00', 7.61, 169.68, 'Completed'),
(1028, 26, 6, 6, 5, '2026-10-01 19:30:00', 30.0, 462.48, 'Completed'),
(1029, 109, 19, 21, 22, '2025-06-13 23:05:00', 2.58, 97.93, 'Completed'),
(1030, 32, 15, 18, 17, '2025-01-10 07:01:00', 33.8, 803.41, 'Completed'),
(1031, 25, 27, 11, 10, '2026-04-03 00:04:00', 31.7, 577.65, 'Completed'),
(1032, 103, 17, 19, 18, '2025-06-21 03:46:00', 13.27, 361.81, 'Completed'),
(1033, 75, 9, 5, 4, '2026-01-26 02:05:00', 28.49, 598.41, 'Completed'),
(1034, 60, 18, 21, 22, '2026-03-27 20:25:00', 21.18, 320.59, 'Completed'),
(1035, 62, 10, 6, 3, '2025-02-17 21:10:00', 10.53, 208.2, 'Pending'),
(1036, 115, 2, 24, 22, '2026-05-29 01:05:00', 5.71, 145.67, 'Completed'),
(1037, 73, 33, 18, 19, '2026-05-12 08:57:00', 30.36, 768.03, 'Completed'),
(1038, 79, 5, 24, 23, '2025-04-28 15:18:00', 9.61, 234.69, 'Completed'),
(1039, 43, 6, 4, 5, '2026-05-26 15:36:00', 14.3, 291.54, 'Pending'),
(1040, 90, 31, 9, 8, '2025-03-12 01:19:00', 7.2, 173.58, 'Completed'),
(1041, 45, 6, 15, 12, '2026-01-17 17:14:00', 30.92, 443.64, 'Completed'),
(1042, 2, 1, 15, 14, '2025-01-21 09:16:00', 20.4, 386.56, 'Cancelled'),
(1043, 25, 40, 18, 19, '2025-06-09 06:21:00', 4.48, 140.49, 'Pending'),
(1044, 20, 39, 16, 13, '2026-10-12 08:59:00', 29.79, 683.45, 'Completed'),
(1045, 114, 8, 14, 12, '2025-09-12 10:09:00', 21.15, 346.28, 'Completed'),
(1046, 59, 36, 20, 17, '2026-05-03 04:28:00', 12.64, 257.15, 'Completed'),
(1047, 46, 4, 17, 19, '2025-03-08 11:31:00', 12.03, 270.49, 'Completed'),
(1048, 58, 13, 15, 16, '2025-11-14 02:36:00', 17.78, 368.17, 'Completed'),
(1049, 99, 4, 21, 24, '2025-03-07 04:39:00', 21.06, 530.24, 'Completed'),
(1050, 39, 25, 9, 7, '2026-08-24 02:00:00', 30.73, 691.1, 'Cancelled'),
(1051, 23, 33, 12, 13, '2025-03-14 02:02:00', 7.48, 159.65, 'Completed'),
(1052, 2, 3, 18, 19, '2025-03-26 23:01:00', 1.36, 70.24, 'Cancelled'),
(1053, 107, 22, 10, 8, '2025-09-28 23:23:00', 14.79, 255.15, 'Cancelled'),
(1054, 80, 17, 19, 17, '2026-10-03 02:03:00', 32.08, 592.49, 'Completed'),
(1055, 105, 32, 16, 12, '2026-04-02 11:31:00', 2.61, 105.35, 'Completed'),
(1056, 21, 32, 2, 5, '2025-08-27 15:21:00', 26.22, 665.22, 'Completed'),
(1057, 14, 8, 18, 17, '2026-02-09 04:57:00', 7.99, 195.57, 'Cancelled'),
(1058, 14, 8, 7, 10, '2025-05-15 13:59:00', 24.64, 365.61, 'Completed'),
(1059, 99, 3, 22, 21, '2026-06-13 02:43:00', 20.43, 527.72, 'Completed'),
(1060, 26, 4, 20, 17, '2025-08-01 17:40:00', 8.81, 222.03, 'Completed'),
(1061, 108, 16, 23, 24, '2025-04-28 13:23:00', 33.79, 478.48, 'Completed'),
(1062, 93, 21, 12, 13, '2025-03-17 19:54:00', 1.4, 66.86, 'Completed'),
(1063, 98, 3, 21, 24, '2026-04-18 17:41:00', 17.3, 376.24, 'Cancelled'),
(1064, 88, 40, 20, 19, '2025-06-23 07:34:00', 21.91, 403.67, 'Completed'),
(1065, 59, 35, 13, 16, '2025-07-29 03:18:00', 7.09, 217.38, 'Completed'),
(1066, 19, 3, 20, 19, '2026-10-03 21:42:00', 8.87, 199.25, 'Completed'),
(1067, 94, 29, 20, 18, '2025-09-22 23:40:00', 23.69, 372.12, 'Completed'),
(1068, 47, 30, 24, 22, '2026-04-15 04:42:00', 14.48, 305.47, 'Completed'),
(1069, 53, 4, 8, 9, '2026-02-06 23:32:00', 23.5, 596.27, 'Cancelled'),
(1070, 57, 2, 10, 8, '2025-07-19 06:36:00', 24.21, 564.0, 'Pending'),
(1071, 83, 26, 22, 21, '2025-10-27 17:48:00', 9.5, 248.19, 'Completed'),
(1072, 79, 34, 6, 1, '2026-07-28 07:09:00', 1.93, 94.47, 'Completed'),
(1073, 26, 10, 9, 7, '2025-09-22 12:50:00', 11.86, 321.05, 'Completed'),
(1074, 103, 36, 8, 11, '2025-10-30 13:53:00', 31.97, 590.81, 'Completed'),
(1075, 15, 10, 17, 20, '2025-04-09 23:45:00', 17.18, 354.47, 'Cancelled'),
(1076, 76, 24, 18, 20, '2025-01-15 17:01:00', 33.2, 674.21, 'Pending'),
(1077, 114, 22, 3, 1, '2025-05-10 07:24:00', 11.34, 239.64, 'Completed'),
(1078, 86, 13, 14, 12, '2025-09-16 13:02:00', 28.22, 394.04, 'Completed'),
(1079, 36, 34, 4, 3, '2025-05-02 18:28:00', 9.27, 195.35, 'Completed'),
(1080, 85, 6, 16, 12, '2025-04-06 09:16:00', 32.52, 444.41, 'Cancelled'),
(1081, 39, 25, 10, 11, '2025-10-11 01:43:00', 23.91, 536.86, 'Completed'),
(1082, 53, 22, 9, 11, '2026-02-07 11:35:00', 10.72, 189.36, 'Completed'),
(1083, 111, 33, 1, 2, '2026-08-11 07:49:00', 9.41, 182.92, 'Completed'),
(1084, 2, 1, 16, 12, '2025-04-25 00:33:00', 33.84, 849.62, 'Completed'),
(1085, 26, 6, 7, 11, '2025-01-04 01:07:00', 24.37, 403.92, 'Completed'),
(1086, 91, 32, 22, 24, '2025-07-30 00:16:00', 21.2, 523.41, 'Completed'),
(1087, 34, 10, 22, 23, '2025-04-01 13:14:00', 3.76, 103.56, 'Completed'),
(1088, 38, 39, 19, 17, '2025-11-07 20:02:00', 12.85, 241.33, 'Completed'),
(1089, 33, 19, 7, 11, '2025-02-15 23:12:00', 31.71, 453.5, 'Completed'),
(1090, 96, 6, 16, 14, '2026-05-24 13:45:00', 24.12, 358.51, 'Completed'),
(1091, 48, 32, 15, 14, '2026-02-02 18:35:00', 7.63, 195.33, 'Pending'),
(1092, 6, 23, 20, 18, '2025-08-25 10:44:00', 29.81, 755.52, 'Cancelled'),
(1093, 116, 30, 18, 17, '2026-06-22 13:01:00', 15.38, 239.08, 'Completed'),
(1094, 52, 24, 4, 2, '2025-04-21 05:35:00', 7.42, 147.49, 'Completed'),
(1095, 51, 11, 16, 14, '2025-06-16 02:01:00', 21.71, 440.56, 'Completed'),
(1096, 46, 7, 3, 4, '2026-03-19 20:23:00', 9.15, 263.38, 'Completed'),
(1097, 44, 20, 24, 23, '2025-03-30 23:26:00', 19.1, 357.38, 'Completed'),
(1098, 9, 2, 19, 18, '2025-06-29 11:04:00', 12.23, 231.02, 'Completed'),
(1099, 61, 18, 23, 24, '2026-08-02 06:58:00', 7.77, 155.09, 'Completed'),
(1100, 79, 16, 10, 11, '2026-10-11 17:36:00', 18.47, 292.82, 'Completed'),
(1101, 116, 18, 4, 6, '2026-07-21 08:37:00', 27.22, 609.18, 'Completed'),
(1102, 42, 23, 24, 23, '2025-04-17 15:38:00', 33.54, 647.56, 'Cancelled'),
(1103, 114, 35, 8, 7, '2025-08-04 12:19:00', 26.06, 423.68, 'Completed'),
(1104, 39, 17, 8, 9, '2025-01-19 15:51:00', 22.97, 441.8, 'Completed'),
(1105, 19, 29, 18, 19, '2025-11-20 15:53:00', 4.84, 123.97, 'Completed'),
(1106, 17, 21, 1, 6, '2026-09-25 02:48:00', 17.33, 287.44, 'Completed'),
(1107, 23, 21, 21, 23, '2025-07-26 06:11:00', 26.77, 383.89, 'Completed'),
(1108, 18, 10, 5, 2, '2026-06-05 01:29:00', 26.71, 682.17, 'Completed'),
(1109, 70, 4, 24, 23, '2026-07-30 07:30:00', 6.44, 190.87, 'Completed'),
(1110, 30, 16, 6, 5, '2025-01-18 21:21:00', 29.69, 486.63, 'Completed'),
(1111, 65, 21, 15, 16, '2025-01-15 06:31:00', 10.99, 184.98, 'Completed'),
(1112, 30, 38, 17, 18, '2026-05-27 07:16:00', 31.0, 611.4, 'Completed'),
(1113, 37, 18, 23, 24, '2025-10-11 02:07:00', 8.01, 204.52, 'Completed'),
(1114, 51, 8, 15, 12, '2025-11-21 16:26:00', 23.22, 471.25, 'Completed'),
(1115, 96, 14, 11, 9, '2026-08-30 18:30:00', 8.44, 211.37, 'Completed'),
(1116, 114, 17, 11, 7, '2025-08-14 21:55:00', 29.24, 702.76, 'Completed'),
(1117, 51, 39, 10, 11, '2026-02-13 15:12:00', 28.07, 611.52, 'Completed'),
(1118, 80, 4, 3, 1, '2025-08-10 05:06:00', 25.83, 657.9, 'Completed'),
(1119, 95, 24, 3, 4, '2026-04-22 04:56:00', 27.24, 670.59, 'Completed'),
(1120, 16, 2, 18, 17, '2025-03-24 05:35:00', 9.14, 255.08, 'Completed'),
(1121, 28, 5, 20, 17, '2025-01-28 07:26:00', 29.27, 546.1, 'Completed'),
(1122, 91, 19, 18, 20, '2025-01-19 00:38:00', 33.76, 531.31, 'Completed'),
(1123, 6, 37, 20, 17, '2026-06-06 07:28:00', 2.8, 95.83, 'Cancelled'),
(1124, 59, 31, 22, 24, '2026-04-25 19:53:00', 25.75, 526.1, 'Cancelled'),
(1125, 82, 23, 18, 19, '2025-10-20 19:36:00', 34.44, 780.4, 'Completed'),
(1126, 53, 24, 17, 19, '2025-07-04 14:59:00', 12.45, 252.99, 'Cancelled'),
(1127, 97, 35, 7, 9, '2026-01-04 23:09:00', 34.42, 522.95, 'Cancelled'),
(1128, 81, 11, 22, 21, '2026-08-24 18:25:00', 3.96, 117.43, 'Completed'),
(1129, 1, 17, 22, 23, '2025-06-15 09:18:00', 27.83, 547.33, 'Completed'),
(1130, 67, 26, 11, 9, '2026-07-01 06:09:00', 26.6, 403.17, 'Completed'),
(1131, 115, 33, 4, 2, '2025-02-22 19:54:00', 11.56, 293.56, 'Completed'),
(1132, 4, 2, 3, 1, '2025-06-01 01:06:00', 27.43, 402.64, 'Completed'),
(1133, 2, 39, 14, 15, '2025-10-01 06:07:00', 15.68, 349.12, 'Completed'),
(1134, 64, 21, 12, 14, '2026-05-26 10:25:00', 28.17, 642.56, 'Completed'),
(1135, 4, 25, 4, 1, '2025-12-13 00:59:00', 4.31, 114.41, 'Completed'),
(1136, 5, 21, 16, 15, '2025-06-07 22:34:00', 4.41, 139.11, 'Completed'),
(1137, 36, 37, 17, 18, '2026-03-03 17:10:00', 18.67, 313.0, 'Completed'),
(1138, 55, 8, 7, 8, '2025-12-18 08:06:00', 1.39, 79.62, 'Completed'),
(1139, 111, 38, 18, 19, '2025-11-21 01:06:00', 33.24, 495.19, 'Cancelled'),
(1140, 95, 39, 21, 22, '2025-12-28 12:46:00', 24.82, 353.96, 'Completed'),
(1141, 56, 36, 17, 20, '2025-03-05 18:40:00', 33.26, 591.86, 'Completed'),
(1142, 16, 2, 7, 8, '2026-04-30 05:26:00', 23.5, 485.95, 'Completed'),
(1143, 85, 12, 24, 21, '2026-02-12 18:52:00', 8.04, 175.46, 'Completed'),
(1144, 68, 18, 21, 22, '2026-10-04 07:50:00', 12.0, 229.09, 'Cancelled'),
(1145, 28, 13, 20, 18, '2025-06-06 04:03:00', 14.31, 330.49, 'Completed'),
(1146, 62, 33, 5, 2, '2025-06-30 03:49:00', 15.18, 346.12, 'Completed'),
(1147, 112, 21, 17, 20, '2026-05-05 08:02:00', 13.83, 290.61, 'Completed'),
(1148, 114, 27, 8, 9, '2025-12-29 06:02:00', 15.83, 245.83, 'Completed'),
(1149, 48, 18, 19, 18, '2026-04-19 16:29:00', 32.2, 553.67, 'Cancelled'),
(1150, 42, 20, 20, 18, '2026-07-06 18:50:00', 24.47, 547.79, 'Cancelled'),
(1151, 78, 39, 22, 24, '2025-09-03 16:49:00', 17.75, 335.93, 'Completed'),
(1152, 77, 33, 9, 11, '2025-06-24 14:04:00', 12.98, 253.48, 'Completed'),
(1153, 86, 13, 22, 23, '2025-08-04 01:45:00', 24.39, 551.25, 'Completed'),
(1154, 93, 19, 8, 9, '2025-05-14 13:31:00', 28.56, 521.24, 'Cancelled'),
(1155, 92, 18, 24, 23, '2025-09-06 20:23:00', 21.68, 375.86, 'Completed'),
(1156, 1, 5, 9, 10, '2025-11-28 09:31:00', 19.81, 482.93, 'Cancelled'),
(1157, 54, 13, 12, 15, '2026-04-03 15:03:00', 21.32, 427.71, 'Pending'),
(1158, 50, 21, 2, 6, '2025-03-31 18:07:00', 28.28, 407.86, 'Completed'),
(1159, 119, 28, 7, 11, '2025-01-08 10:14:00', 34.22, 756.13, 'Completed'),
(1160, 97, 18, 23, 21, '2025-04-21 17:12:00', 20.94, 492.84, 'Completed'),
(1161, 3, 11, 5, 6, '2025-07-16 15:51:00', 5.41, 130.9, 'Cancelled'),
(1162, 31, 30, 22, 21, '2025-06-10 16:44:00', 1.31, 76.27, 'Completed'),
(1163, 30, 7, 4, 6, '2025-11-19 11:43:00', 31.22, 743.3, 'Completed'),
(1164, 56, 34, 14, 12, '2025-12-30 15:13:00', 14.31, 297.65, 'Completed'),
(1165, 22, 26, 8, 9, '2025-09-15 11:45:00', 9.61, 198.84, 'Completed'),
(1166, 32, 5, 17, 18, '2026-02-21 12:25:00', 14.08, 301.91, 'Completed'),
(1167, 35, 24, 15, 13, '2025-05-03 23:28:00', 20.99, 432.14, 'Completed'),
(1168, 47, 4, 7, 8, '2025-03-09 12:24:00', 19.89, 348.44, 'Completed'),
(1169, 112, 12, 10, 9, '2025-05-02 14:02:00', 9.04, 168.49, 'Completed'),
(1170, 37, 36, 20, 17, '2025-06-22 06:41:00', 33.69, 697.91, 'Completed'),
(1171, 69, 8, 19, 20, '2025-05-11 12:55:00', 32.71, 538.94, 'Completed'),
(1172, 65, 33, 4, 2, '2025-05-02 20:33:00', 6.47, 137.91, 'Completed'),
(1173, 91, 8, 8, 7, '2025-02-19 02:12:00', 5.79, 139.43, 'Pending'),
(1174, 68, 32, 20, 19, '2025-12-07 00:46:00', 33.08, 587.46, 'Pending'),
(1175, 78, 37, 19, 20, '2025-10-25 02:41:00', 30.2, 458.15, 'Completed'),
(1176, 15, 39, 20, 18, '2025-08-07 08:27:00', 11.83, 220.17, 'Completed'),
(1177, 111, 38, 9, 10, '2025-06-28 06:48:00', 31.64, 772.78, 'Completed'),
(1178, 60, 9, 17, 20, '2025-04-17 05:27:00', 32.39, 553.5, 'Cancelled'),
(1179, 117, 25, 17, 19, '2025-08-03 07:10:00', 18.52, 378.27, 'Completed'),
(1180, 22, 1, 2, 5, '2025-07-16 13:45:00', 18.42, 410.44, 'Completed'),
(1181, 45, 40, 14, 16, '2025-02-07 07:49:00', 20.99, 524.42, 'Cancelled'),
(1182, 56, 33, 6, 5, '2026-06-15 20:20:00', 18.3, 488.9, 'Completed'),
(1183, 94, 18, 8, 11, '2025-03-10 02:36:00', 10.52, 204.04, 'Completed'),
(1184, 25, 27, 22, 24, '2026-08-06 09:46:00', 6.33, 167.51, 'Cancelled'),
(1185, 118, 14, 1, 2, '2026-09-18 15:19:00', 25.78, 602.83, 'Completed'),
(1186, 119, 32, 1, 4, '2026-08-15 07:18:00', 22.05, 573.76, 'Cancelled'),
(1187, 34, 37, 23, 24, '2026-04-30 10:41:00', 6.46, 180.39, 'Completed'),
(1188, 56, 31, 14, 16, '2025-12-30 12:27:00', 34.71, 487.88, 'Pending'),
(1189, 76, 20, 12, 13, '2026-02-09 09:34:00', 27.68, 674.71, 'Completed'),
(1190, 65, 24, 20, 18, '2026-02-17 19:34:00', 3.94, 104.96, 'Completed'),
(1191, 56, 26, 18, 20, '2025-12-11 19:19:00', 12.48, 255.23, 'Pending'),
(1192, 40, 16, 20, 18, '2026-03-05 17:26:00', 15.74, 283.29, 'Completed'),
(1193, 76, 25, 1, 6, '2025-03-02 04:28:00', 1.49, 77.54, 'Cancelled'),
(1194, 12, 10, 1, 4, '2025-05-10 13:18:00', 11.05, 294.46, 'Completed'),
(1195, 43, 7, 5, 1, '2025-01-30 00:33:00', 28.96, 464.33, 'Completed'),
(1196, 76, 19, 21, 23, '2025-07-27 09:02:00', 16.83, 424.11, 'Completed'),
(1197, 29, 19, 4, 3, '2026-04-30 11:52:00', 17.18, 349.45, 'Completed'),
(1198, 102, 20, 13, 16, '2025-12-03 03:34:00', 6.45, 133.55, 'Completed'),
(1199, 17, 10, 3, 6, '2026-05-17 00:52:00', 9.29, 215.17, 'Completed'),
(1200, 94, 38, 13, 15, '2026-04-24 01:36:00', 6.49, 142.79, 'Completed');

INSERT INTO payments (payment_id, trip_id, payment_mode, payment_status, amount) VALUES
(1, 1, 'UPI', 'Successful', 313.43),
(2, 2, 'Card', 'Successful', 515.92),
(3, 3, 'Cash', 'Successful', 298.12),
(4, 4, 'Wallet', 'Successful', 499.68),
(5, 5, 'Cash', 'Successful', 459.57),
(6, 6, 'Wallet', 'Successful', 483.03),
(7, 7, 'Wallet', 'Successful', 269.2),
(8, 8, 'Card', 'Successful', 453.82),
(9, 9, 'UPI', 'Successful', 175.82),
(10, 10, 'Cash', 'Successful', 241.82),
(11, 11, 'Cash', 'Successful', 91.51),
(12, 12, 'Wallet', 'Successful', 410.72),
(13, 13, 'Wallet', 'Successful', 325.62),
(14, 15, 'UPI', 'Successful', 749.23),
(15, 16, 'Wallet', 'Successful', 275.95),
(16, 18, 'Wallet', 'Successful', 297.71),
(17, 19, 'Wallet', 'Successful', 408.12),
(18, 21, 'Card', 'Successful', 521.82),
(19, 22, 'Card', 'Failed', 0),
(20, 23, 'Wallet', 'Successful', 321.12),
(21, 25, 'Wallet', 'Successful', 289.68),
(22, 26, 'Wallet', 'Failed', 0),
(23, 27, 'Wallet', 'Successful', 442.73),
(24, 28, 'Wallet', 'Successful', 297.34),
(25, 29, 'UPI', 'Successful', 824.92),
(26, 30, 'Wallet', 'Refunded', 0),
(27, 32, 'Cash', 'Successful', 605.27),
(28, 33, 'UPI', 'Successful', 827.96),
(29, 34, 'Card', 'Successful', 720.21),
(30, 35, 'Cash', 'Refunded', 0),
(31, 36, 'Cash', 'Successful', 675.32),
(32, 37, 'Wallet', 'Failed', 0),
(33, 38, 'Cash', 'Successful', 505.02),
(34, 39, 'UPI', 'Successful', 255.16),
(35, 40, 'Card', 'Successful', 420.68),
(36, 41, 'UPI', 'Failed', 0),
(37, 43, 'Card', 'Successful', 124.56),
(38, 44, 'UPI', 'Successful', 425.47),
(39, 45, 'Wallet', 'Successful', 447.59),
(40, 47, 'UPI', 'Successful', 487.92),
(41, 48, 'UPI', 'Successful', 368.65),
(42, 49, 'UPI', 'Successful', 330.88),
(43, 50, 'Card', 'Successful', 484.36),
(44, 51, 'Cash', 'Successful', 455.77),
(45, 52, 'Card', 'Successful', 127.94),
(46, 53, 'Cash', 'Successful', 441.91),
(47, 54, 'Cash', 'Successful', 279.58),
(48, 55, 'Wallet', 'Successful', 326.49),
(49, 56, 'UPI', 'Successful', 95.88),
(50, 57, 'Card', 'Successful', 263.55),
(51, 59, 'Cash', 'Successful', 632.23),
(52, 60, 'UPI', 'Successful', 224.66),
(53, 61, 'UPI', 'Successful', 505.4),
(54, 62, 'Cash', 'Successful', 110.75),
(55, 64, 'Wallet', 'Successful', 686.1),
(56, 65, 'Card', 'Refunded', 0),
(57, 66, 'Wallet', 'Successful', 360.71),
(58, 67, 'Card', 'Successful', 756.72),
(59, 68, 'Card', 'Successful', 415.86),
(60, 69, 'Wallet', 'Successful', 586.96),
(61, 70, 'Wallet', 'Successful', 417.82),
(62, 71, 'Cash', 'Successful', 209.96),
(63, 72, 'Wallet', 'Failed', 0),
(64, 73, 'UPI', 'Successful', 723.2),
(65, 74, 'Cash', 'Successful', 76.54),
(66, 75, 'UPI', 'Successful', 222.32),
(67, 76, 'Wallet', 'Successful', 596.79),
(68, 78, 'UPI', 'Successful', 208.6),
(69, 79, 'Cash', 'Successful', 589.4),
(70, 80, 'Wallet', 'Failed', 0),
(71, 82, 'UPI', 'Successful', 292.9),
(72, 83, 'Cash', 'Successful', 466.11),
(73, 84, 'Wallet', 'Successful', 419.06),
(74, 85, 'Card', 'Successful', 341.35),
(75, 86, 'Wallet', 'Successful', 442.35),
(76, 87, 'Card', 'Successful', 464.51),
(77, 88, 'Card', 'Successful', 553.35),
(78, 89, 'Card', 'Successful', 183.76),
(79, 90, 'Card', 'Successful', 345.87),
(80, 91, 'Cash', 'Successful', 380.85),
(81, 92, 'Card', 'Successful', 157.45),
(82, 96, 'Cash', 'Successful', 629.59),
(83, 97, 'Cash', 'Successful', 206.17),
(84, 98, 'Card', 'Successful', 142.89),
(85, 99, 'Wallet', 'Successful', 377.91),
(86, 100, 'Wallet', 'Successful', 455.0),
(87, 101, 'Cash', 'Successful', 343.6),
(88, 102, 'Cash', 'Successful', 501.06),
(89, 103, 'Card', 'Successful', 370.93),
(90, 104, 'Wallet', 'Successful', 383.09),
(91, 106, 'Wallet', 'Successful', 594.73),
(92, 107, 'Wallet', 'Successful', 195.8),
(93, 108, 'Cash', 'Successful', 216.12),
(94, 109, 'Cash', 'Successful', 835.45),
(95, 110, 'Cash', 'Successful', 383.38),
(96, 111, 'Cash', 'Successful', 198.26),
(97, 112, 'Card', 'Successful', 386.11),
(98, 113, 'Card', 'Successful', 117.92),
(99, 115, 'Card', 'Successful', 468.52),
(100, 116, 'Card', 'Successful', 245.65),
(101, 118, 'UPI', 'Successful', 284.33),
(102, 119, 'Card', 'Successful', 549.94),
(103, 120, 'UPI', 'Successful', 178.44),
(104, 121, 'UPI', 'Successful', 274.22),
(105, 122, 'Cash', 'Successful', 105.28),
(106, 123, 'UPI', 'Failed', 0),
(107, 126, 'Card', 'Successful', 307.21),
(108, 127, 'UPI', 'Successful', 419.36),
(109, 129, 'Card', 'Successful', 282.28),
(110, 130, 'Wallet', 'Successful', 211.1),
(111, 131, 'Card', 'Successful', 135.46),
(112, 132, 'Card', 'Successful', 535.19),
(113, 134, 'Cash', 'Successful', 504.13),
(114, 135, 'Card', 'Successful', 346.18),
(115, 136, 'Cash', 'Successful', 226.96),
(116, 137, 'UPI', 'Successful', 218.23),
(117, 138, 'Wallet', 'Successful', 142.14),
(118, 139, 'Cash', 'Successful', 79.36),
(119, 140, 'Cash', 'Successful', 382.89),
(120, 142, 'UPI', 'Successful', 514.26),
(121, 145, 'Cash', 'Successful', 540.26),
(122, 148, 'UPI', 'Successful', 217.22),
(123, 149, 'Cash', 'Successful', 239.63),
(124, 150, 'Cash', 'Successful', 133.42),
(125, 151, 'Wallet', 'Successful', 141.96),
(126, 152, 'UPI', 'Successful', 355.15),
(127, 156, 'Cash', 'Successful', 483.95),
(128, 157, 'UPI', 'Successful', 594.67),
(129, 158, 'Card', 'Refunded', 0),
(130, 160, 'Card', 'Successful', 386.44),
(131, 161, 'UPI', 'Successful', 409.23),
(132, 162, 'UPI', 'Successful', 496.19),
(133, 163, 'Card', 'Successful', 522.85),
(134, 164, 'Cash', 'Successful', 69.68),
(135, 165, 'Cash', 'Successful', 275.08),
(136, 167, 'Card', 'Successful', 149.64),
(137, 168, 'UPI', 'Successful', 255.98),
(138, 169, 'Wallet', 'Successful', 386.7),
(139, 171, 'UPI', 'Successful', 691.92),
(140, 172, 'UPI', 'Successful', 547.52),
(141, 173, 'UPI', 'Successful', 168.47),
(142, 174, 'Card', 'Failed', 0),
(143, 175, 'Wallet', 'Successful', 261.71),
(144, 176, 'Cash', 'Successful', 296.3),
(145, 179, 'Wallet', 'Successful', 447.49),
(146, 180, 'UPI', 'Successful', 518.16),
(147, 181, 'Wallet', 'Successful', 437.82),
(148, 182, 'Cash', 'Successful', 426.5),
(149, 183, 'Card', 'Successful', 159.45),
(150, 184, 'Wallet', 'Successful', 469.57),
(151, 188, 'UPI', 'Successful', 682.77),
(152, 189, 'UPI', 'Successful', 361.23),
(153, 190, 'UPI', 'Successful', 494.76),
(154, 191, 'Card', 'Successful', 111.18),
(155, 192, 'UPI', 'Successful', 470.21),
(156, 193, 'Card', 'Successful', 290.6),
(157, 195, 'Cash', 'Successful', 365.23),
(158, 197, 'Card', 'Successful', 628.65),
(159, 198, 'UPI', 'Successful', 432.81),
(160, 200, 'UPI', 'Successful', 376.75),
(161, 202, 'UPI', 'Successful', 501.13),
(162, 203, 'Cash', 'Successful', 442.68),
(163, 204, 'Card', 'Successful', 296.8),
(164, 205, 'Card', 'Successful', 746.36),
(165, 206, 'UPI', 'Successful', 550.02),
(166, 207, 'Wallet', 'Successful', 348.17),
(167, 208, 'Wallet', 'Successful', 239.26),
(168, 210, 'Cash', 'Successful', 225.25),
(169, 211, 'UPI', 'Successful', 222.08),
(170, 212, 'UPI', 'Successful', 629.57),
(171, 213, 'UPI', 'Successful', 109.58),
(172, 214, 'UPI', 'Successful', 533.83),
(173, 215, 'Wallet', 'Successful', 760.54),
(174, 216, 'Cash', 'Successful', 525.21),
(175, 218, 'UPI', 'Successful', 285.61),
(176, 219, 'UPI', 'Successful', 181.37),
(177, 220, 'Card', 'Successful', 676.99),
(178, 221, 'UPI', 'Successful', 338.69),
(179, 222, 'Card', 'Refunded', 0),
(180, 223, 'Wallet', 'Successful', 124.21),
(181, 224, 'Wallet', 'Successful', 590.21),
(182, 225, 'Wallet', 'Successful', 561.55),
(183, 226, 'Card', 'Successful', 511.15),
(184, 227, 'Card', 'Successful', 702.33),
(185, 230, 'UPI', 'Successful', 500.27),
(186, 231, 'Wallet', 'Successful', 267.05),
(187, 232, 'UPI', 'Successful', 677.05),
(188, 233, 'UPI', 'Failed', 0),
(189, 234, 'Wallet', 'Successful', 591.54),
(190, 235, 'UPI', 'Successful', 725.88),
(191, 236, 'Wallet', 'Successful', 289.84),
(192, 237, 'Cash', 'Successful', 333.15),
(193, 238, 'UPI', 'Successful', 212.32),
(194, 239, 'Cash', 'Successful', 72.39),
(195, 240, 'UPI', 'Successful', 416.29),
(196, 241, 'Cash', 'Successful', 130.17),
(197, 243, 'Card', 'Successful', 545.8),
(198, 244, 'Wallet', 'Successful', 361.59),
(199, 245, 'Cash', 'Successful', 298.47),
(200, 246, 'Cash', 'Successful', 155.88),
(201, 248, 'Card', 'Successful', 567.33),
(202, 249, 'UPI', 'Successful', 449.57),
(203, 250, 'Card', 'Successful', 319.95),
(204, 251, 'Wallet', 'Successful', 187.01),
(205, 252, 'UPI', 'Successful', 296.11),
(206, 254, 'UPI', 'Successful', 401.3),
(207, 256, 'Wallet', 'Successful', 502.3),
(208, 257, 'Cash', 'Successful', 389.11),
(209, 258, 'UPI', 'Successful', 495.64),
(210, 259, 'Cash', 'Successful', 477.93),
(211, 260, 'Card', 'Refunded', 0),
(212, 261, 'UPI', 'Successful', 516.71),
(213, 262, 'Card', 'Failed', 0),
(214, 263, 'UPI', 'Successful', 449.84),
(215, 264, 'UPI', 'Successful', 270.81),
(216, 265, 'UPI', 'Successful', 332.36),
(217, 266, 'Cash', 'Successful', 609.36),
(218, 267, 'Card', 'Successful', 267.29),
(219, 268, 'Wallet', 'Successful', 655.98),
(220, 269, 'UPI', 'Successful', 767.05),
(221, 271, 'Cash', 'Successful', 324.46),
(222, 272, 'Cash', 'Successful', 359.06),
(223, 273, 'Card', 'Successful', 618.96),
(224, 275, 'UPI', 'Successful', 227.8),
(225, 276, 'UPI', 'Successful', 99.85),
(226, 277, 'Wallet', 'Refunded', 0),
(227, 278, 'Wallet', 'Successful', 230.76),
(228, 279, 'Card', 'Failed', 0),
(229, 280, 'Card', 'Successful', 206.79),
(230, 281, 'Cash', 'Successful', 334.73),
(231, 282, 'Card', 'Successful', 113.16),
(232, 283, 'Card', 'Successful', 233.67),
(233, 285, 'UPI', 'Successful', 668.63),
(234, 286, 'UPI', 'Successful', 778.54),
(235, 287, 'Cash', 'Successful', 128.26),
(236, 288, 'UPI', 'Successful', 119.98),
(237, 289, 'Card', 'Refunded', 0),
(238, 290, 'Cash', 'Successful', 603.35),
(239, 291, 'Cash', 'Successful', 569.95),
(240, 292, 'UPI', 'Successful', 180.28),
(241, 293, 'Wallet', 'Successful', 143.6),
(242, 294, 'Card', 'Successful', 294.93),
(243, 295, 'Card', 'Successful', 401.98),
(244, 296, 'Card', 'Successful', 711.33),
(245, 297, 'UPI', 'Successful', 334.11),
(246, 298, 'Wallet', 'Successful', 452.48),
(247, 299, 'Card', 'Successful', 219.77),
(248, 300, 'Cash', 'Successful', 483.51),
(249, 301, 'Cash', 'Successful', 463.21),
(250, 303, 'UPI', 'Successful', 132.52),
(251, 305, 'UPI', 'Successful', 336.75),
(252, 306, 'Wallet', 'Successful', 190.45),
(253, 307, 'Card', 'Successful', 453.57),
(254, 308, 'Wallet', 'Successful', 482.35),
(255, 309, 'UPI', 'Successful', 635.36),
(256, 310, 'Wallet', 'Successful', 658.16),
(257, 311, 'Wallet', 'Successful', 515.67),
(258, 312, 'Cash', 'Successful', 436.09),
(259, 314, 'Cash', 'Successful', 203.35),
(260, 315, 'UPI', 'Successful', 650.12),
(261, 316, 'UPI', 'Successful', 162.76),
(262, 317, 'Wallet', 'Successful', 435.72),
(263, 318, 'Cash', 'Successful', 491.74),
(264, 319, 'UPI', 'Successful', 85.16),
(265, 323, 'Card', 'Successful', 115.72),
(266, 324, 'Cash', 'Successful', 358.07),
(267, 326, 'Cash', 'Successful', 698.3),
(268, 327, 'Cash', 'Successful', 475.03),
(269, 328, 'Wallet', 'Successful', 115.42),
(270, 329, 'UPI', 'Successful', 446.94),
(271, 330, 'Cash', 'Successful', 314.46),
(272, 331, 'Card', 'Successful', 311.98),
(273, 332, 'Cash', 'Successful', 261.75),
(274, 333, 'Cash', 'Successful', 212.91),
(275, 334, 'Wallet', 'Successful', 442.93),
(276, 337, 'UPI', 'Successful', 564.56),
(277, 339, 'Card', 'Successful', 353.82),
(278, 340, 'Wallet', 'Successful', 664.36),
(279, 341, 'Wallet', 'Successful', 116.39),
(280, 343, 'Wallet', 'Successful', 333.15),
(281, 344, 'Cash', 'Successful', 743.24),
(282, 345, 'Wallet', 'Successful', 387.06),
(283, 346, 'Card', 'Successful', 431.38),
(284, 347, 'Wallet', 'Successful', 143.32),
(285, 348, 'UPI', 'Successful', 387.17),
(286, 349, 'UPI', 'Successful', 540.35),
(287, 350, 'Wallet', 'Successful', 583.41),
(288, 351, 'UPI', 'Successful', 133.33),
(289, 353, 'Card', 'Successful', 277.27),
(290, 354, 'Cash', 'Successful', 219.64),
(291, 355, 'Wallet', 'Successful', 128.84),
(292, 356, 'Card', 'Successful', 343.97),
(293, 357, 'Cash', 'Successful', 425.27),
(294, 358, 'Cash', 'Successful', 609.19),
(295, 359, 'Card', 'Successful', 522.55),
(296, 360, 'UPI', 'Successful', 383.71),
(297, 361, 'Wallet', 'Successful', 822.4),
(298, 362, 'Wallet', 'Successful', 480.36),
(299, 363, 'UPI', 'Successful', 243.74),
(300, 364, 'Card', 'Successful', 148.37),
(301, 365, 'UPI', 'Successful', 453.35),
(302, 367, 'Card', 'Successful', 97.86),
(303, 368, 'UPI', 'Successful', 247.41),
(304, 369, 'Wallet', 'Successful', 301.03),
(305, 370, 'Wallet', 'Successful', 325.95),
(306, 372, 'Card', 'Successful', 135.59),
(307, 373, 'Card', 'Successful', 78.58),
(308, 374, 'Card', 'Successful', 175.05),
(309, 375, 'Wallet', 'Successful', 566.78),
(310, 376, 'UPI', 'Successful', 435.58),
(311, 377, 'Cash', 'Successful', 445.72),
(312, 378, 'Cash', 'Successful', 885.95),
(313, 379, 'Cash', 'Successful', 295.84),
(314, 381, 'Card', 'Successful', 412.63),
(315, 382, 'Cash', 'Successful', 119.58),
(316, 383, 'Cash', 'Successful', 494.58),
(317, 385, 'Card', 'Successful', 597.71),
(318, 386, 'Card', 'Successful', 414.64),
(319, 387, 'Wallet', 'Successful', 301.99),
(320, 388, 'Card', 'Successful', 188.5),
(321, 389, 'UPI', 'Successful', 736.83),
(322, 390, 'Card', 'Successful', 673.47),
(323, 391, 'UPI', 'Successful', 792.69),
(324, 392, 'UPI', 'Successful', 342.41),
(325, 393, 'UPI', 'Successful', 228.68),
(326, 394, 'Card', 'Failed', 0),
(327, 395, 'Cash', 'Successful', 340.99),
(328, 396, 'UPI', 'Successful', 151.5),
(329, 397, 'Wallet', 'Successful', 423.09),
(330, 400, 'UPI', 'Successful', 442.43),
(331, 401, 'Cash', 'Successful', 425.36),
(332, 402, 'Cash', 'Successful', 216.66),
(333, 403, 'Cash', 'Successful', 689.38),
(334, 404, 'UPI', 'Successful', 641.58),
(335, 405, 'Card', 'Successful', 408.6),
(336, 406, 'Cash', 'Successful', 100.36),
(337, 407, 'Card', 'Successful', 266.06),
(338, 408, 'Cash', 'Successful', 172.3),
(339, 409, 'Wallet', 'Refunded', 0),
(340, 410, 'UPI', 'Failed', 0),
(341, 411, 'Card', 'Successful', 528.4),
(342, 412, 'Wallet', 'Successful', 531.52),
(343, 413, 'Cash', 'Successful', 671.61),
(344, 414, 'Cash', 'Successful', 616.59),
(345, 415, 'Wallet', 'Successful', 588.02),
(346, 416, 'Wallet', 'Successful', 516.85),
(347, 417, 'Wallet', 'Successful', 369.58),
(348, 418, 'Card', 'Successful', 632.01),
(349, 419, 'Cash', 'Successful', 351.3),
(350, 420, 'Card', 'Successful', 766.48),
(351, 421, 'Wallet', 'Successful', 439.25),
(352, 422, 'UPI', 'Successful', 237.97),
(353, 423, 'Wallet', 'Failed', 0),
(354, 424, 'UPI', 'Successful', 235.7),
(355, 425, 'Wallet', 'Successful', 404.95),
(356, 427, 'Cash', 'Successful', 120.94),
(357, 428, 'Cash', 'Successful', 403.61),
(358, 430, 'Cash', 'Successful', 425.13),
(359, 431, 'Wallet', 'Successful', 286.91),
(360, 433, 'Card', 'Successful', 439.3),
(361, 434, 'UPI', 'Successful', 109.27),
(362, 436, 'Card', 'Successful', 584.32),
(363, 437, 'UPI', 'Refunded', 0),
(364, 438, 'UPI', 'Successful', 455.25),
(365, 439, 'UPI', 'Successful', 355.62),
(366, 440, 'Wallet', 'Successful', 579.77),
(367, 443, 'UPI', 'Refunded', 0),
(368, 444, 'Wallet', 'Successful', 449.06),
(369, 445, 'Wallet', 'Failed', 0),
(370, 446, 'Card', 'Successful', 489.55),
(371, 447, 'Cash', 'Successful', 83.11),
(372, 448, 'Cash', 'Successful', 98.06),
(373, 450, 'Wallet', 'Successful', 510.99),
(374, 451, 'Cash', 'Successful', 715.63),
(375, 452, 'Card', 'Successful', 194.13),
(376, 453, 'Cash', 'Successful', 301.39),
(377, 454, 'Wallet', 'Successful', 618.87),
(378, 455, 'UPI', 'Successful', 649.48),
(379, 456, 'Card', 'Successful', 387.8),
(380, 457, 'Card', 'Successful', 555.1),
(381, 458, 'Cash', 'Failed', 0),
(382, 459, 'Cash', 'Successful', 443.77),
(383, 461, 'Card', 'Refunded', 0),
(384, 463, 'UPI', 'Successful', 283.17),
(385, 464, 'UPI', 'Failed', 0),
(386, 465, 'Cash', 'Successful', 501.01),
(387, 467, 'UPI', 'Successful', 318.78),
(388, 468, 'Card', 'Refunded', 0),
(389, 469, 'UPI', 'Successful', 290.52),
(390, 470, 'UPI', 'Refunded', 0),
(391, 471, 'UPI', 'Successful', 239.74),
(392, 472, 'UPI', 'Successful', 77.54),
(393, 473, 'Wallet', 'Successful', 405.28),
(394, 474, 'Wallet', 'Successful', 95.46),
(395, 475, 'Wallet', 'Successful', 707.33),
(396, 476, 'UPI', 'Successful', 154.65),
(397, 477, 'Card', 'Successful', 316.53),
(398, 478, 'Card', 'Successful', 245.28),
(399, 479, 'UPI', 'Failed', 0),
(400, 480, 'Cash', 'Successful', 544.05),
(401, 482, 'Cash', 'Successful', 195.46),
(402, 484, 'Cash', 'Successful', 107.64),
(403, 485, 'Card', 'Successful', 204.54),
(404, 487, 'Card', 'Successful', 157.65),
(405, 488, 'Card', 'Successful', 524.98),
(406, 490, 'UPI', 'Successful', 173.64),
(407, 491, 'Cash', 'Successful', 152.09),
(408, 492, 'UPI', 'Successful', 637.48),
(409, 493, 'UPI', 'Successful', 128.49),
(410, 494, 'Cash', 'Successful', 80.11),
(411, 498, 'Cash', 'Successful', 343.38),
(412, 499, 'Wallet', 'Successful', 358.5),
(413, 500, 'UPI', 'Successful', 368.64),
(414, 501, 'Card', 'Successful', 550.99),
(415, 502, 'Cash', 'Successful', 314.9),
(416, 503, 'Card', 'Successful', 120.68),
(417, 504, 'Wallet', 'Successful', 313.11),
(418, 505, 'UPI', 'Successful', 569.84),
(419, 506, 'Wallet', 'Successful', 285.37),
(420, 507, 'Cash', 'Successful', 710.1),
(421, 509, 'UPI', 'Successful', 202.98),
(422, 511, 'Card', 'Successful', 409.34),
(423, 512, 'Card', 'Successful', 689.94),
(424, 513, 'Wallet', 'Successful', 374.1),
(425, 514, 'Card', 'Successful', 439.23),
(426, 515, 'Wallet', 'Successful', 516.41),
(427, 516, 'Cash', 'Successful', 245.5),
(428, 517, 'Card', 'Successful', 412.24),
(429, 518, 'Cash', 'Refunded', 0),
(430, 519, 'Cash', 'Successful', 443.47),
(431, 520, 'Cash', 'Successful', 653.77),
(432, 521, 'Wallet', 'Successful', 218.31),
(433, 522, 'Card', 'Successful', 811.4),
(434, 524, 'Cash', 'Successful', 84.59),
(435, 525, 'Wallet', 'Successful', 705.74),
(436, 526, 'Wallet', 'Successful', 178.22),
(437, 527, 'Card', 'Successful', 325.28),
(438, 528, 'Card', 'Refunded', 0),
(439, 529, 'Card', 'Successful', 215.5),
(440, 530, 'Wallet', 'Successful', 166.01),
(441, 531, 'Wallet', 'Successful', 764.38),
(442, 532, 'Card', 'Successful', 235.84),
(443, 533, 'Wallet', 'Successful', 350.71),
(444, 534, 'Wallet', 'Successful', 118.59),
(445, 535, 'Cash', 'Successful', 241.13),
(446, 536, 'UPI', 'Successful', 273.03),
(447, 537, 'Cash', 'Successful', 409.4),
(448, 538, 'Card', 'Refunded', 0),
(449, 539, 'Wallet', 'Successful', 277.53),
(450, 540, 'Card', 'Successful', 174.66),
(451, 541, 'UPI', 'Successful', 130.63),
(452, 542, 'Wallet', 'Successful', 393.45),
(453, 544, 'UPI', 'Successful', 203.52),
(454, 545, 'Card', 'Successful', 291.16),
(455, 546, 'Wallet', 'Successful', 188.07),
(456, 547, 'Wallet', 'Successful', 91.38),
(457, 548, 'Card', 'Successful', 491.46),
(458, 549, 'Wallet', 'Successful', 363.01),
(459, 550, 'Wallet', 'Successful', 153.14),
(460, 552, 'Wallet', 'Successful', 174.08),
(461, 553, 'Cash', 'Successful', 460.63),
(462, 554, 'Card', 'Successful', 257.12),
(463, 555, 'Card', 'Successful', 625.63),
(464, 556, 'UPI', 'Successful', 671.54),
(465, 557, 'Wallet', 'Successful', 352.76),
(466, 558, 'Card', 'Successful', 239.55),
(467, 559, 'Card', 'Successful', 656.88),
(468, 560, 'UPI', 'Refunded', 0),
(469, 561, 'Wallet', 'Refunded', 0),
(470, 562, 'UPI', 'Successful', 256.54),
(471, 563, 'UPI', 'Successful', 779.91),
(472, 564, 'UPI', 'Successful', 430.47),
(473, 565, 'Cash', 'Refunded', 0),
(474, 566, 'Wallet', 'Successful', 277.7),
(475, 567, 'UPI', 'Successful', 713.56),
(476, 568, 'Cash', 'Successful', 513.64),
(477, 569, 'Wallet', 'Refunded', 0),
(478, 570, 'Cash', 'Refunded', 0),
(479, 571, 'Cash', 'Successful', 614.52),
(480, 572, 'Wallet', 'Failed', 0),
(481, 573, 'UPI', 'Successful', 134.42),
(482, 574, 'Card', 'Successful', 620.63),
(483, 575, 'UPI', 'Successful', 314.17),
(484, 576, 'Wallet', 'Successful', 434.23),
(485, 577, 'UPI', 'Successful', 392.07),
(486, 578, 'Card', 'Successful', 306.28),
(487, 579, 'Wallet', 'Refunded', 0),
(488, 580, 'Wallet', 'Successful', 324.41),
(489, 581, 'Wallet', 'Successful', 534.71),
(490, 582, 'UPI', 'Successful', 108.61),
(491, 583, 'Card', 'Successful', 679.7),
(492, 584, 'Cash', 'Successful', 590.72),
(493, 585, 'UPI', 'Successful', 234.73),
(494, 588, 'Cash', 'Successful', 476.91),
(495, 590, 'Card', 'Successful', 377.68),
(496, 591, 'Cash', 'Successful', 724.7),
(497, 592, 'UPI', 'Successful', 430.24),
(498, 593, 'Cash', 'Successful', 562.77),
(499, 595, 'Card', 'Refunded', 0),
(500, 596, 'Wallet', 'Refunded', 0),
(501, 597, 'UPI', 'Successful', 603.1),
(502, 598, 'Wallet', 'Refunded', 0),
(503, 599, 'Cash', 'Successful', 535.0),
(504, 600, 'Card', 'Successful', 101.39),
(505, 602, 'UPI', 'Successful', 385.97),
(506, 603, 'Card', 'Failed', 0),
(507, 604, 'UPI', 'Successful', 86.77),
(508, 605, 'UPI', 'Successful', 318.69),
(509, 606, 'Card', 'Successful', 431.49),
(510, 607, 'Wallet', 'Successful', 553.43),
(511, 608, 'UPI', 'Successful', 516.54),
(512, 609, 'Wallet', 'Successful', 349.27),
(513, 611, 'Card', 'Successful', 311.02),
(514, 612, 'Wallet', 'Successful', 184.59),
(515, 613, 'Card', 'Successful', 398.55),
(516, 614, 'UPI', 'Successful', 165.68),
(517, 615, 'Cash', 'Refunded', 0),
(518, 616, 'Cash', 'Successful', 138.62),
(519, 617, 'Wallet', 'Successful', 619.23),
(520, 618, 'Card', 'Successful', 559.11),
(521, 620, 'Cash', 'Successful', 111.37),
(522, 621, 'UPI', 'Successful', 664.71),
(523, 623, 'Cash', 'Successful', 162.19),
(524, 624, 'UPI', 'Successful', 425.27),
(525, 625, 'Cash', 'Successful', 364.66),
(526, 626, 'Wallet', 'Successful', 223.39),
(527, 627, 'Wallet', 'Successful', 172.73),
(528, 628, 'Card', 'Successful', 381.25),
(529, 629, 'Cash', 'Successful', 557.78),
(530, 632, 'Card', 'Successful', 569.95),
(531, 633, 'Wallet', 'Successful', 141.08),
(532, 634, 'Wallet', 'Successful', 677.5),
(533, 637, 'Card', 'Successful', 432.24),
(534, 638, 'Wallet', 'Refunded', 0),
(535, 639, 'Wallet', 'Successful', 481.38),
(536, 640, 'Card', 'Refunded', 0),
(537, 641, 'Card', 'Successful', 269.73),
(538, 642, 'UPI', 'Successful', 188.19),
(539, 643, 'UPI', 'Successful', 464.1),
(540, 644, 'UPI', 'Successful', 71.46),
(541, 645, 'Card', 'Successful', 506.64),
(542, 646, 'Cash', 'Successful', 168.96),
(543, 647, 'UPI', 'Successful', 268.53),
(544, 648, 'Card', 'Successful', 620.65),
(545, 650, 'Wallet', 'Successful', 129.97),
(546, 651, 'Wallet', 'Successful', 241.51),
(547, 652, 'UPI', 'Successful', 234.92),
(548, 653, 'Card', 'Successful', 110.5),
(549, 654, 'Wallet', 'Refunded', 0),
(550, 655, 'Card', 'Successful', 266.41),
(551, 656, 'Wallet', 'Successful', 600.07),
(552, 657, 'Wallet', 'Successful', 227.7),
(553, 658, 'Wallet', 'Failed', 0),
(554, 659, 'Cash', 'Successful', 683.86),
(555, 660, 'UPI', 'Successful', 611.31),
(556, 661, 'Wallet', 'Successful', 138.73),
(557, 662, 'Wallet', 'Successful', 383.38),
(558, 663, 'UPI', 'Failed', 0),
(559, 664, 'Card', 'Successful', 164.98),
(560, 665, 'Wallet', 'Successful', 455.91),
(561, 666, 'Card', 'Successful', 91.64),
(562, 667, 'Cash', 'Successful', 77.89),
(563, 668, 'Cash', 'Successful', 227.49),
(564, 669, 'Card', 'Successful', 750.93),
(565, 670, 'Cash', 'Successful', 776.07),
(566, 673, 'UPI', 'Successful', 185.8),
(567, 674, 'UPI', 'Successful', 605.24),
(568, 675, 'UPI', 'Successful', 527.19),
(569, 676, 'Card', 'Successful', 104.37),
(570, 677, 'Cash', 'Successful', 758.71),
(571, 678, 'Cash', 'Successful', 523.89),
(572, 679, 'Wallet', 'Successful', 423.94),
(573, 680, 'Wallet', 'Successful', 740.52),
(574, 681, 'UPI', 'Successful', 266.55),
(575, 682, 'Cash', 'Successful', 500.98),
(576, 683, 'UPI', 'Successful', 349.36),
(577, 684, 'UPI', 'Failed', 0),
(578, 685, 'Card', 'Successful', 268.93),
(579, 686, 'UPI', 'Successful', 71.31),
(580, 687, 'Wallet', 'Failed', 0),
(581, 688, 'Wallet', 'Successful', 466.3),
(582, 689, 'UPI', 'Successful', 481.04),
(583, 690, 'UPI', 'Successful', 526.05),
(584, 691, 'Cash', 'Successful', 499.71),
(585, 692, 'Cash', 'Refunded', 0),
(586, 693, 'Wallet', 'Successful', 372.1),
(587, 694, 'Card', 'Successful', 252.05),
(588, 695, 'UPI', 'Successful', 90.03),
(589, 696, 'UPI', 'Successful', 499.66),
(590, 697, 'Wallet', 'Successful', 302.66),
(591, 698, 'Wallet', 'Successful', 427.01),
(592, 699, 'Cash', 'Successful', 111.91),
(593, 701, 'UPI', 'Successful', 633.97),
(594, 703, 'UPI', 'Successful', 492.62),
(595, 704, 'UPI', 'Successful', 825.12),
(596, 706, 'UPI', 'Successful', 461.65),
(597, 707, 'Wallet', 'Successful', 779.26),
(598, 708, 'UPI', 'Successful', 132.9),
(599, 709, 'Cash', 'Successful', 198.02),
(600, 710, 'Card', 'Successful', 369.24),
(601, 712, 'Wallet', 'Successful', 608.69),
(602, 713, 'Cash', 'Successful', 357.15),
(603, 714, 'Cash', 'Successful', 418.16),
(604, 715, 'Card', 'Successful', 361.81),
(605, 716, 'Cash', 'Successful', 99.31),
(606, 717, 'Cash', 'Successful', 89.3),
(607, 718, 'Cash', 'Successful', 236.17),
(608, 719, 'Cash', 'Successful', 493.52),
(609, 720, 'UPI', 'Successful', 105.1),
(610, 722, 'Cash', 'Successful', 347.75),
(611, 723, 'UPI', 'Successful', 574.63),
(612, 724, 'Wallet', 'Successful', 352.78),
(613, 725, 'Card', 'Successful', 346.4),
(614, 726, 'Cash', 'Successful', 768.56),
(615, 727, 'Cash', 'Successful', 227.83),
(616, 728, 'UPI', 'Successful', 84.41),
(617, 729, 'Wallet', 'Successful', 208.22),
(618, 730, 'Wallet', 'Successful', 482.98),
(619, 731, 'Wallet', 'Successful', 267.41),
(620, 732, 'Card', 'Refunded', 0),
(621, 734, 'Cash', 'Successful', 733.2),
(622, 735, 'Wallet', 'Successful', 155.72),
(623, 736, 'Wallet', 'Successful', 249.1),
(624, 737, 'UPI', 'Successful', 253.75),
(625, 738, 'UPI', 'Successful', 394.71),
(626, 739, 'Wallet', 'Successful', 401.46),
(627, 740, 'Wallet', 'Successful', 254.86),
(628, 741, 'UPI', 'Successful', 335.19),
(629, 744, 'Card', 'Successful', 404.61),
(630, 745, 'Card', 'Successful', 140.15),
(631, 746, 'Cash', 'Successful', 241.74),
(632, 747, 'Wallet', 'Successful', 299.42),
(633, 748, 'Card', 'Successful', 512.43),
(634, 749, 'Cash', 'Successful', 457.6),
(635, 750, 'UPI', 'Successful', 119.81),
(636, 751, 'Cash', 'Successful', 400.22),
(637, 752, 'Cash', 'Successful', 162.14),
(638, 754, 'Cash', 'Successful', 676.72),
(639, 755, 'Card', 'Successful', 331.61),
(640, 756, 'Card', 'Successful', 323.86),
(641, 757, 'Wallet', 'Refunded', 0),
(642, 758, 'Cash', 'Successful', 468.42),
(643, 759, 'UPI', 'Successful', 400.28),
(644, 760, 'UPI', 'Successful', 470.9),
(645, 761, 'Wallet', 'Successful', 672.1),
(646, 762, 'Wallet', 'Failed', 0),
(647, 763, 'Wallet', 'Successful', 185.78),
(648, 764, 'Wallet', 'Successful', 234.33),
(649, 770, 'Wallet', 'Successful', 672.56),
(650, 771, 'Wallet', 'Successful', 327.36),
(651, 773, 'Wallet', 'Successful', 619.16),
(652, 775, 'Wallet', 'Successful', 314.62),
(653, 776, 'Wallet', 'Successful', 402.47),
(654, 777, 'Card', 'Successful', 260.86),
(655, 778, 'Card', 'Successful', 362.36),
(656, 779, 'Card', 'Successful', 441.28),
(657, 780, 'UPI', 'Successful', 481.73),
(658, 781, 'Card', 'Successful', 342.59),
(659, 782, 'Card', 'Successful', 742.31),
(660, 784, 'Card', 'Successful', 77.01),
(661, 785, 'Cash', 'Successful', 153.91),
(662, 786, 'Cash', 'Refunded', 0),
(663, 787, 'UPI', 'Successful', 214.26),
(664, 788, 'Cash', 'Successful', 339.66),
(665, 789, 'UPI', 'Successful', 344.05),
(666, 790, 'Cash', 'Successful', 172.28),
(667, 791, 'UPI', 'Successful', 462.5),
(668, 792, 'UPI', 'Successful', 162.63),
(669, 793, 'UPI', 'Successful', 345.04),
(670, 794, 'Wallet', 'Successful', 416.17),
(671, 795, 'Wallet', 'Successful', 125.4),
(672, 797, 'Card', 'Successful', 152.72),
(673, 798, 'Cash', 'Successful', 608.52),
(674, 799, 'UPI', 'Failed', 0),
(675, 800, 'Cash', 'Successful', 437.9),
(676, 801, 'Card', 'Successful', 370.66),
(677, 803, 'Cash', 'Successful', 146.74),
(678, 804, 'Card', 'Successful', 376.92),
(679, 805, 'UPI', 'Successful', 178.13),
(680, 806, 'Cash', 'Successful', 238.9),
(681, 807, 'Cash', 'Successful', 490.9),
(682, 808, 'Cash', 'Successful', 241.83),
(683, 809, 'Cash', 'Successful', 156.95),
(684, 810, 'Wallet', 'Successful', 292.24),
(685, 811, 'Wallet', 'Successful', 366.14),
(686, 812, 'UPI', 'Failed', 0),
(687, 813, 'Cash', 'Successful', 542.77),
(688, 816, 'UPI', 'Successful', 237.29),
(689, 817, 'UPI', 'Refunded', 0),
(690, 820, 'Cash', 'Successful', 157.99),
(691, 821, 'Cash', 'Successful', 495.01),
(692, 822, 'Card', 'Successful', 393.67),
(693, 823, 'Wallet', 'Successful', 406.27),
(694, 824, 'UPI', 'Successful', 459.24),
(695, 826, 'Card', 'Successful', 119.63),
(696, 828, 'Card', 'Successful', 212.58),
(697, 829, 'UPI', 'Successful', 343.76),
(698, 830, 'Wallet', 'Successful', 572.53),
(699, 831, 'Cash', 'Successful', 593.5),
(700, 832, 'Cash', 'Successful', 476.3),
(701, 833, 'Cash', 'Refunded', 0),
(702, 834, 'UPI', 'Successful', 467.3),
(703, 835, 'Cash', 'Refunded', 0),
(704, 836, 'UPI', 'Successful', 81.0),
(705, 837, 'Wallet', 'Successful', 234.39),
(706, 838, 'UPI', 'Successful', 328.2),
(707, 839, 'Card', 'Successful', 463.37),
(708, 840, 'Cash', 'Successful', 222.77),
(709, 841, 'Cash', 'Successful', 220.47),
(710, 842, 'UPI', 'Successful', 230.8),
(711, 843, 'Wallet', 'Refunded', 0),
(712, 844, 'Card', 'Successful', 82.43),
(713, 846, 'Cash', 'Successful', 151.12),
(714, 847, 'UPI', 'Failed', 0),
(715, 848, 'Card', 'Failed', 0),
(716, 849, 'Card', 'Successful', 474.19),
(717, 850, 'Wallet', 'Successful', 126.44),
(718, 851, 'Card', 'Successful', 160.74),
(719, 852, 'UPI', 'Successful', 317.65),
(720, 853, 'Cash', 'Successful', 249.13),
(721, 854, 'Wallet', 'Successful', 550.66),
(722, 856, 'UPI', 'Successful', 566.34),
(723, 857, 'UPI', 'Successful', 317.4),
(724, 858, 'Card', 'Successful', 89.95),
(725, 859, 'Card', 'Successful', 286.17),
(726, 860, 'Card', 'Successful', 272.39),
(727, 861, 'UPI', 'Successful', 116.18),
(728, 862, 'Cash', 'Successful', 367.12),
(729, 866, 'Card', 'Successful', 346.94),
(730, 868, 'Card', 'Successful', 687.06),
(731, 869, 'UPI', 'Successful', 221.85),
(732, 870, 'Wallet', 'Successful', 238.41),
(733, 871, 'Card', 'Successful', 294.42),
(734, 872, 'Wallet', 'Successful', 806.26),
(735, 874, 'Cash', 'Successful', 486.08),
(736, 875, 'Card', 'Successful', 149.18),
(737, 876, 'Cash', 'Successful', 412.89),
(738, 877, 'UPI', 'Successful', 307.94),
(739, 878, 'Wallet', 'Successful', 269.47),
(740, 879, 'Cash', 'Successful', 262.46),
(741, 880, 'Cash', 'Successful', 445.14),
(742, 881, 'Card', 'Successful', 146.28),
(743, 883, 'Cash', 'Successful', 172.87),
(744, 884, 'Wallet', 'Successful', 429.47),
(745, 885, 'Cash', 'Successful', 139.82),
(746, 886, 'Wallet', 'Successful', 199.6),
(747, 888, 'UPI', 'Successful', 148.86),
(748, 889, 'UPI', 'Successful', 729.1),
(749, 890, 'Card', 'Successful', 284.74),
(750, 891, 'Card', 'Successful', 89.55),
(751, 892, 'Wallet', 'Successful', 591.62),
(752, 893, 'UPI', 'Successful', 270.32),
(753, 897, 'UPI', 'Successful', 727.39),
(754, 898, 'Wallet', 'Successful', 350.96),
(755, 899, 'Wallet', 'Successful', 625.45),
(756, 900, 'UPI', 'Successful', 116.9),
(757, 901, 'Wallet', 'Successful', 183.37),
(758, 902, 'Card', 'Successful', 367.52),
(759, 903, 'Card', 'Successful', 309.08),
(760, 904, 'Wallet', 'Successful', 203.28),
(761, 905, 'Wallet', 'Successful', 168.81),
(762, 906, 'Cash', 'Successful', 447.82),
(763, 907, 'UPI', 'Successful', 513.36),
(764, 908, 'Wallet', 'Refunded', 0),
(765, 909, 'Wallet', 'Successful', 281.94),
(766, 910, 'Cash', 'Successful', 326.45),
(767, 911, 'Card', 'Successful', 546.47),
(768, 912, 'Cash', 'Successful', 332.07),
(769, 913, 'UPI', 'Successful', 578.19),
(770, 914, 'UPI', 'Refunded', 0),
(771, 916, 'Cash', 'Successful', 88.8),
(772, 917, 'Card', 'Successful', 213.17),
(773, 918, 'Cash', 'Successful', 405.38),
(774, 919, 'UPI', 'Successful', 192.82),
(775, 920, 'Cash', 'Successful', 121.92),
(776, 921, 'Cash', 'Successful', 260.53),
(777, 922, 'Cash', 'Successful', 219.95),
(778, 923, 'UPI', 'Successful', 224.89),
(779, 924, 'UPI', 'Successful', 311.65),
(780, 925, 'UPI', 'Successful', 291.69),
(781, 926, 'Cash', 'Successful', 304.2),
(782, 927, 'Card', 'Successful', 446.1),
(783, 928, 'UPI', 'Failed', 0),
(784, 929, 'UPI', 'Successful', 534.7),
(785, 930, 'Card', 'Successful', 396.33),
(786, 932, 'UPI', 'Successful', 613.64),
(787, 933, 'Card', 'Successful', 684.07),
(788, 934, 'Cash', 'Successful', 476.78),
(789, 935, 'UPI', 'Successful', 443.87),
(790, 936, 'Wallet', 'Successful', 401.93),
(791, 937, 'Cash', 'Successful', 150.77),
(792, 939, 'Cash', 'Successful', 80.41),
(793, 940, 'Card', 'Successful', 310.52),
(794, 941, 'UPI', 'Successful', 239.9),
(795, 942, 'UPI', 'Successful', 596.23),
(796, 944, 'UPI', 'Successful', 163.02),
(797, 945, 'Cash', 'Successful', 418.66),
(798, 947, 'UPI', 'Successful', 410.89),
(799, 948, 'Wallet', 'Successful', 512.97),
(800, 949, 'Card', 'Successful', 621.84),
(801, 950, 'Wallet', 'Successful', 150.7),
(802, 951, 'Wallet', 'Successful', 372.58),
(803, 953, 'UPI', 'Successful', 82.02),
(804, 954, 'Wallet', 'Successful', 336.96),
(805, 956, 'Wallet', 'Successful', 797.09),
(806, 957, 'Wallet', 'Successful', 459.25),
(807, 959, 'Wallet', 'Successful', 686.39),
(808, 960, 'Wallet', 'Successful', 341.31),
(809, 961, 'Cash', 'Successful', 265.47),
(810, 962, 'Card', 'Successful', 307.65),
(811, 963, 'Card', 'Successful', 330.28),
(812, 966, 'UPI', 'Successful', 162.89),
(813, 967, 'UPI', 'Successful', 574.0),
(814, 968, 'Card', 'Successful', 254.24),
(815, 969, 'UPI', 'Successful', 217.4),
(816, 970, 'UPI', 'Successful', 486.96),
(817, 971, 'UPI', 'Successful', 76.08),
(818, 972, 'Cash', 'Successful', 252.59),
(819, 973, 'Card', 'Successful', 251.15),
(820, 974, 'Card', 'Successful', 612.33),
(821, 975, 'Card', 'Successful', 522.74),
(822, 978, 'Wallet', 'Successful', 373.54),
(823, 979, 'UPI', 'Successful', 266.61),
(824, 980, 'Wallet', 'Successful', 101.8),
(825, 981, 'Cash', 'Successful', 90.55),
(826, 982, 'Card', 'Successful', 147.88),
(827, 983, 'Cash', 'Successful', 661.05),
(828, 984, 'Cash', 'Successful', 543.02),
(829, 985, 'Cash', 'Successful', 101.72),
(830, 986, 'UPI', 'Failed', 0),
(831, 988, 'Cash', 'Successful', 122.57),
(832, 990, 'Cash', 'Successful', 224.21),
(833, 991, 'Card', 'Successful', 526.82),
(834, 992, 'Card', 'Successful', 563.41),
(835, 993, 'Wallet', 'Successful', 280.43),
(836, 994, 'Cash', 'Successful', 739.29),
(837, 995, 'Wallet', 'Successful', 251.25),
(838, 996, 'Wallet', 'Successful', 432.72),
(839, 997, 'Wallet', 'Successful', 126.56),
(840, 998, 'Card', 'Successful', 308.78),
(841, 999, 'Cash', 'Successful', 355.16),
(842, 1000, 'UPI', 'Successful', 409.62),
(843, 1003, 'Card', 'Refunded', 0),
(844, 1004, 'Cash', 'Refunded', 0),
(845, 1005, 'UPI', 'Successful', 496.33),
(846, 1006, 'Cash', 'Successful', 78.43),
(847, 1007, 'Cash', 'Successful', 275.8),
(848, 1008, 'UPI', 'Successful', 282.78),
(849, 1009, 'Cash', 'Successful', 301.77),
(850, 1010, 'Cash', 'Successful', 444.56),
(851, 1011, 'Card', 'Successful', 538.64),
(852, 1012, 'Wallet', 'Successful', 620.88),
(853, 1014, 'Card', 'Successful', 182.53),
(854, 1015, 'Card', 'Successful', 355.91),
(855, 1016, 'Wallet', 'Successful', 366.87),
(856, 1019, 'Cash', 'Successful', 517.63),
(857, 1020, 'Cash', 'Successful', 199.34),
(858, 1021, 'UPI', 'Successful', 632.1),
(859, 1022, 'Wallet', 'Successful', 448.72),
(860, 1023, 'Wallet', 'Successful', 241.05),
(861, 1025, 'Wallet', 'Successful', 332.78),
(862, 1026, 'Wallet', 'Successful', 487.15),
(863, 1027, 'Cash', 'Successful', 169.68),
(864, 1028, 'Cash', 'Successful', 462.48),
(865, 1029, 'Cash', 'Successful', 97.93),
(866, 1030, 'Wallet', 'Successful', 803.41),
(867, 1031, 'Cash', 'Successful', 577.65),
(868, 1032, 'Card', 'Successful', 361.81),
(869, 1033, 'Cash', 'Successful', 598.41),
(870, 1034, 'Card', 'Successful', 320.59),
(871, 1036, 'Wallet', 'Successful', 145.67),
(872, 1037, 'UPI', 'Successful', 768.03),
(873, 1038, 'Card', 'Successful', 234.69),
(874, 1040, 'Cash', 'Successful', 173.58),
(875, 1041, 'UPI', 'Successful', 443.64),
(876, 1042, 'Card', 'Refunded', 0),
(877, 1044, 'Card', 'Successful', 683.45),
(878, 1045, 'UPI', 'Successful', 346.28),
(879, 1046, 'Card', 'Failed', 0),
(880, 1047, 'Wallet', 'Successful', 270.49),
(881, 1048, 'Cash', 'Successful', 368.17),
(882, 1049, 'Card', 'Successful', 530.24),
(883, 1051, 'Cash', 'Successful', 159.65),
(884, 1054, 'UPI', 'Successful', 592.49),
(885, 1055, 'Card', 'Successful', 105.35),
(886, 1056, 'Wallet', 'Successful', 665.22),
(887, 1057, 'Wallet', 'Refunded', 0),
(888, 1058, 'Wallet', 'Successful', 365.61),
(889, 1059, 'Cash', 'Successful', 527.72),
(890, 1060, 'Cash', 'Successful', 222.03),
(891, 1061, 'UPI', 'Successful', 478.48),
(892, 1062, 'UPI', 'Successful', 66.86),
(893, 1064, 'Wallet', 'Successful', 403.67),
(894, 1065, 'Cash', 'Successful', 217.38),
(895, 1066, 'Cash', 'Successful', 199.25),
(896, 1067, 'Card', 'Successful', 372.12),
(897, 1068, 'Wallet', 'Successful', 305.47),
(898, 1071, 'Wallet', 'Successful', 248.19),
(899, 1072, 'UPI', 'Successful', 94.47),
(900, 1073, 'Wallet', 'Successful', 321.05),
(901, 1074, 'Wallet', 'Successful', 590.81),
(902, 1077, 'Card', 'Successful', 239.64),
(903, 1078, 'Wallet', 'Failed', 0),
(904, 1079, 'Wallet', 'Failed', 0),
(905, 1081, 'Cash', 'Successful', 536.86),
(906, 1082, 'Wallet', 'Successful', 189.36),
(907, 1083, 'UPI', 'Successful', 182.92),
(908, 1084, 'Cash', 'Successful', 849.62),
(909, 1085, 'UPI', 'Successful', 403.92),
(910, 1086, 'Wallet', 'Successful', 523.41),
(911, 1087, 'Cash', 'Successful', 103.56),
(912, 1088, 'UPI', 'Successful', 241.33),
(913, 1089, 'Wallet', 'Successful', 453.5),
(914, 1090, 'Cash', 'Successful', 358.51),
(915, 1093, 'Card', 'Successful', 239.08),
(916, 1094, 'Wallet', 'Successful', 147.49),
(917, 1095, 'Wallet', 'Successful', 440.56),
(918, 1096, 'Card', 'Successful', 263.38),
(919, 1097, 'Cash', 'Successful', 357.38),
(920, 1098, 'Cash', 'Successful', 231.02),
(921, 1099, 'Cash', 'Successful', 155.09),
(922, 1100, 'Card', 'Successful', 292.82),
(923, 1101, 'Cash', 'Successful', 609.18),
(924, 1103, 'Cash', 'Successful', 423.68),
(925, 1104, 'Cash', 'Successful', 441.8),
(926, 1105, 'Cash', 'Successful', 123.97),
(927, 1106, 'Wallet', 'Successful', 287.44),
(928, 1107, 'UPI', 'Successful', 383.89),
(929, 1108, 'Cash', 'Successful', 682.17),
(930, 1109, 'Card', 'Successful', 190.87),
(931, 1110, 'UPI', 'Successful', 486.63),
(932, 1111, 'Wallet', 'Successful', 184.98),
(933, 1112, 'Card', 'Successful', 611.4),
(934, 1113, 'Cash', 'Successful', 204.52),
(935, 1114, 'Wallet', 'Successful', 471.25),
(936, 1115, 'Cash', 'Successful', 211.37),
(937, 1116, 'Card', 'Successful', 702.76),
(938, 1117, 'Card', 'Successful', 611.52),
(939, 1118, 'UPI', 'Successful', 657.9),
(940, 1119, 'Cash', 'Successful', 670.59),
(941, 1120, 'Cash', 'Successful', 255.08),
(942, 1121, 'UPI', 'Successful', 546.1),
(943, 1122, 'Wallet', 'Successful', 531.31),
(944, 1125, 'Card', 'Successful', 780.4),
(945, 1128, 'UPI', 'Failed', 0),
(946, 1129, 'Cash', 'Successful', 547.33),
(947, 1130, 'Wallet', 'Successful', 403.17),
(948, 1131, 'Cash', 'Successful', 293.56),
(949, 1132, 'Cash', 'Successful', 402.64),
(950, 1133, 'Wallet', 'Successful', 349.12),
(951, 1134, 'UPI', 'Successful', 642.56),
(952, 1135, 'UPI', 'Successful', 114.41),
(953, 1136, 'UPI', 'Successful', 139.11),
(954, 1137, 'Wallet', 'Successful', 313.0),
(955, 1138, 'Card', 'Successful', 79.62),
(956, 1139, 'Card', 'Refunded', 0),
(957, 1140, 'Cash', 'Successful', 353.96),
(958, 1141, 'Wallet', 'Successful', 591.86),
(959, 1142, 'Cash', 'Successful', 485.95),
(960, 1143, 'Wallet', 'Successful', 175.46),
(961, 1145, 'UPI', 'Successful', 330.49),
(962, 1146, 'Card', 'Successful', 346.12),
(963, 1147, 'Card', 'Successful', 290.61),
(964, 1148, 'UPI', 'Successful', 245.83),
(965, 1151, 'UPI', 'Successful', 335.93),
(966, 1152, 'Cash', 'Successful', 253.48),
(967, 1153, 'Cash', 'Successful', 551.25),
(968, 1155, 'Wallet', 'Successful', 375.86),
(969, 1158, 'UPI', 'Successful', 407.86),
(970, 1159, 'Cash', 'Successful', 756.13),
(971, 1160, 'Card', 'Successful', 492.84),
(972, 1162, 'Wallet', 'Successful', 76.27),
(973, 1163, 'Wallet', 'Successful', 743.3),
(974, 1164, 'Card', 'Successful', 297.65),
(975, 1165, 'Card', 'Successful', 198.84),
(976, 1166, 'Wallet', 'Successful', 301.91),
(977, 1167, 'Card', 'Successful', 432.14),
(978, 1168, 'Cash', 'Successful', 348.44),
(979, 1169, 'UPI', 'Successful', 168.49),
(980, 1170, 'UPI', 'Successful', 697.91),
(981, 1171, 'UPI', 'Successful', 538.94),
(982, 1172, 'Cash', 'Successful', 137.91),
(983, 1175, 'UPI', 'Successful', 458.15),
(984, 1176, 'UPI', 'Successful', 220.17),
(985, 1177, 'Cash', 'Successful', 772.78),
(986, 1178, 'Wallet', 'Refunded', 0),
(987, 1179, 'Wallet', 'Successful', 378.27),
(988, 1180, 'Cash', 'Successful', 410.44),
(989, 1182, 'Card', 'Successful', 488.9),
(990, 1183, 'UPI', 'Successful', 204.04),
(991, 1185, 'Card', 'Successful', 602.83),
(992, 1187, 'Cash', 'Successful', 180.39),
(993, 1189, 'Card', 'Successful', 674.71),
(994, 1190, 'Wallet', 'Successful', 104.96),
(995, 1192, 'Card', 'Successful', 283.29),
(996, 1194, 'Cash', 'Successful', 294.46),
(997, 1195, 'Card', 'Successful', 464.33),
(998, 1196, 'Card', 'Successful', 424.11),
(999, 1197, 'Cash', 'Successful', 349.45),
(1000, 1198, 'UPI', 'Successful', 133.55),
(1001, 1199, 'Wallet', 'Successful', 215.17),
(1002, 1200, 'UPI', 'Successful', 142.79);

INSERT INTO ratings (rating_id, trip_id, customer_id, driver_id, rating, review_date) VALUES
(1, 1, 86, 8, 4.0, '2026-05-25'),
(2, 2, 4, 20, 5.0, '2026-06-05'),
(3, 3, 104, 8, 4, '2026-01-24'),
(4, 4, 47, 30, 5, '2026-06-19'),
(5, 5, 110, 16, 4, '2025-06-27'),
(6, 6, 46, 17, 5, '2026-02-09'),
(7, 7, 58, 2, 5.0, '2025-10-22'),
(8, 8, 43, 23, 4.0, '2025-07-03'),
(9, 9, 98, 34, 2, '2026-08-30'),
(10, 10, 71, 19, 5, '2026-09-28'),
(11, 11, 15, 5, 5, '2026-02-25'),
(12, 12, 78, 39, 5, '2025-10-05'),
(13, 13, 98, 14, 4, '2025-04-25'),
(14, 15, 120, 13, 5.0, '2025-06-13'),
(15, 16, 118, 19, 5, '2026-05-17'),
(16, 18, 87, 18, 3, '2025-12-09'),
(17, 19, 53, 22, 4, '2025-08-29'),
(18, 21, 53, 4, 4, '2026-03-30'),
(19, 23, 60, 8, 4.0, '2026-01-06'),
(20, 25, 39, 38, 4, '2025-11-22'),
(21, 26, 74, 25, 5, '2025-08-20'),
(22, 27, 64, 3, 5, '2026-09-26'),
(23, 28, 10, 31, 5, '2026-04-19'),
(24, 29, 112, 35, 5, '2025-06-21'),
(25, 32, 19, 15, 4, '2025-07-06'),
(26, 33, 76, 20, 5, '2026-09-08'),
(27, 34, 3, 26, 5.0, '2026-03-18'),
(28, 36, 42, 27, 5, '2026-07-27'),
(29, 37, 104, 19, 4, '2025-02-25'),
(30, 38, 2, 17, 2.0, '2025-09-26'),
(31, 39, 42, 40, 3.0, '2026-05-26'),
(32, 40, 18, 25, 5.0, '2026-06-26'),
(33, 41, 53, 18, 5, '2025-06-08'),
(34, 43, 3, 4, 4, '2026-07-28'),
(35, 44, 101, 39, 5.0, '2025-04-05'),
(36, 45, 42, 2, 5, '2025-04-03'),
(37, 47, 4, 4, 3.0, '2026-05-15'),
(38, 48, 82, 38, 5.0, '2026-03-12'),
(39, 49, 93, 14, 4, '2025-10-29'),
(40, 50, 88, 31, 5, '2025-03-10'),
(41, 51, 86, 8, 5, '2026-07-01'),
(42, 52, 20, 31, 5.0, '2026-09-08'),
(43, 53, 79, 36, 3, '2025-01-22'),
(44, 54, 9, 10, 5, '2025-06-06'),
(45, 55, 114, 4, 5, '2026-05-07'),
(46, 56, 56, 8, 4, '2026-01-19'),
(47, 57, 98, 17, 5, '2025-01-06'),
(48, 59, 54, 19, 4.0, '2025-08-25'),
(49, 60, 52, 34, 5, '2026-06-28'),
(50, 61, 94, 10, 4.0, '2025-07-06'),
(51, 62, 98, 38, 4, '2025-08-19'),
(52, 64, 79, 39, 4.0, '2026-02-27'),
(53, 66, 6, 16, 5, '2026-01-16'),
(54, 67, 9, 22, 3, '2025-07-27'),
(55, 68, 40, 26, 5.0, '2025-08-14'),
(56, 70, 20, 5, 5.0, '2026-04-28'),
(57, 71, 104, 11, 4, '2025-09-23'),
(58, 72, 40, 31, 5, '2025-12-03'),
(59, 73, 112, 17, 4.0, '2026-09-29'),
(60, 75, 48, 15, 5, '2026-09-04'),
(61, 76, 98, 31, 4, '2025-01-15'),
(62, 78, 74, 16, 5.0, '2025-01-02'),
(63, 79, 65, 33, 3, '2026-09-29'),
(64, 80, 94, 7, 4, '2025-02-02'),
(65, 82, 51, 35, 3, '2026-07-03'),
(66, 83, 56, 26, 3.0, '2025-05-17'),
(67, 84, 106, 12, 4, '2025-03-16'),
(68, 85, 79, 28, 5, '2026-05-04'),
(69, 86, 5, 9, 5.0, '2025-09-21'),
(70, 87, 18, 34, 5, '2026-04-19'),
(71, 88, 100, 17, 5, '2025-07-28'),
(72, 89, 12, 21, 3, '2026-10-12'),
(73, 90, 102, 9, 4, '2025-09-21'),
(74, 91, 68, 27, 5.0, '2025-08-20'),
(75, 96, 34, 14, 5, '2026-04-11'),
(76, 97, 59, 5, 5, '2025-10-30'),
(77, 98, 52, 9, 4.0, '2025-08-21'),
(78, 99, 54, 16, 3, '2025-05-19'),
(79, 100, 65, 30, 3, '2025-02-05'),
(80, 101, 113, 17, 5, '2025-02-03'),
(81, 102, 106, 40, 5.0, '2025-03-12'),
(82, 103, 6, 3, 3.0, '2026-08-09'),
(83, 104, 95, 20, 5, '2026-08-27'),
(84, 106, 74, 15, 2, '2025-05-05'),
(85, 107, 25, 2, 3, '2025-04-21'),
(86, 108, 67, 14, 5, '2025-12-15'),
(87, 109, 79, 31, 4, '2026-02-11'),
(88, 110, 45, 36, 4, '2026-02-22'),
(89, 111, 92, 6, 5, '2026-06-29'),
(90, 112, 7, 34, 5, '2025-03-15'),
(91, 113, 84, 31, 5, '2025-08-23'),
(92, 115, 2, 20, 4, '2025-07-27'),
(93, 116, 43, 11, 5, '2025-05-16'),
(94, 118, 1, 17, 4, '2026-07-04'),
(95, 119, 60, 20, 3.0, '2026-05-18'),
(96, 120, 48, 27, 4.0, '2026-08-08'),
(97, 121, 15, 4, 4.0, '2026-01-27'),
(98, 122, 58, 4, 5, '2025-10-30'),
(99, 123, 75, 5, 4, '2026-05-26'),
(100, 126, 29, 1, 4, '2026-05-06'),
(101, 127, 5, 27, 4.0, '2025-05-31'),
(102, 129, 87, 21, 4, '2026-04-27'),
(103, 130, 83, 25, 5, '2025-10-31'),
(104, 131, 104, 30, 4, '2025-10-31'),
(105, 132, 12, 35, 5, '2025-10-02'),
(106, 134, 62, 16, 5, '2025-06-24'),
(107, 135, 13, 31, 5, '2025-08-17'),
(108, 136, 38, 10, 5, '2025-10-04'),
(109, 137, 59, 11, 3, '2026-06-09'),
(110, 138, 98, 1, 5.0, '2025-06-18'),
(111, 139, 117, 31, 5, '2026-01-23'),
(112, 140, 104, 12, 4, '2025-04-19'),
(113, 142, 5, 6, 5.0, '2026-02-07'),
(114, 145, 97, 26, 5, '2026-02-15'),
(115, 148, 49, 28, 5, '2025-03-04'),
(116, 149, 95, 25, 4.0, '2025-03-08'),
(117, 150, 72, 33, 4, '2025-03-07'),
(118, 151, 93, 36, 4, '2026-05-15'),
(119, 152, 62, 5, 4.0, '2026-06-10'),
(120, 156, 76, 35, 5, '2026-06-14'),
(121, 157, 87, 32, 5.0, '2025-07-04'),
(122, 160, 97, 22, 5.0, '2025-03-14'),
(123, 161, 89, 33, 4, '2025-12-18'),
(124, 162, 59, 14, 3, '2025-12-13'),
(125, 163, 83, 7, 4, '2026-02-07'),
(126, 164, 51, 2, 3, '2026-03-08'),
(127, 165, 103, 35, 5, '2025-05-24'),
(128, 167, 41, 8, 4.0, '2025-05-14'),
(129, 169, 63, 9, 5, '2025-10-26'),
(130, 171, 66, 8, 4, '2026-07-19'),
(131, 172, 14, 16, 5.0, '2025-07-11'),
(132, 173, 89, 23, 5, '2026-03-25'),
(133, 174, 42, 19, 5, '2026-09-18'),
(134, 175, 111, 9, 4, '2026-06-03'),
(135, 176, 49, 29, 5, '2025-10-21'),
(136, 179, 6, 7, 3, '2026-09-17'),
(137, 180, 21, 18, 5, '2025-07-02'),
(138, 181, 55, 6, 5, '2025-12-14'),
(139, 182, 89, 9, 5, '2025-10-07'),
(140, 183, 83, 10, 4, '2025-01-07'),
(141, 184, 111, 14, 4, '2026-07-03'),
(142, 188, 17, 25, 4, '2026-02-03'),
(143, 189, 119, 4, 3, '2026-06-04'),
(144, 190, 40, 6, 5, '2026-01-26'),
(145, 191, 8, 16, 5, '2025-11-27'),
(146, 192, 64, 23, 5, '2025-09-29'),
(147, 193, 68, 5, 3.0, '2025-12-28'),
(148, 195, 118, 10, 3, '2025-06-13'),
(149, 197, 12, 36, 4, '2025-05-27'),
(150, 198, 94, 35, 5, '2025-10-26'),
(151, 200, 36, 6, 5, '2025-10-29'),
(152, 202, 41, 26, 4, '2025-07-18'),
(153, 203, 16, 35, 2, '2025-08-13'),
(154, 204, 19, 6, 4.0, '2026-01-10'),
(155, 205, 32, 7, 5, '2025-03-30'),
(156, 206, 75, 38, 4, '2025-02-17'),
(157, 207, 60, 4, 4, '2026-08-22'),
(158, 208, 58, 10, 3, '2026-03-26'),
(159, 212, 74, 25, 5, '2025-06-22'),
(160, 213, 73, 13, 5, '2025-12-24'),
(161, 214, 104, 9, 5, '2025-02-13'),
(162, 216, 84, 21, 5.0, '2025-06-12'),
(163, 218, 120, 32, 5, '2025-06-23'),
(164, 219, 58, 1, 4, '2026-05-21'),
(165, 220, 114, 27, 5, '2026-02-02'),
(166, 223, 53, 36, 4, '2025-07-25'),
(167, 224, 106, 39, 4, '2025-01-19'),
(168, 225, 115, 17, 4, '2025-10-10'),
(169, 226, 73, 4, 5, '2026-05-02'),
(170, 227, 69, 31, 3, '2025-08-06'),
(171, 230, 42, 18, 5, '2026-07-27'),
(172, 231, 119, 7, 4, '2026-09-24'),
(173, 233, 115, 24, 4, '2025-08-15'),
(174, 234, 100, 21, 5.0, '2025-05-18'),
(175, 235, 102, 11, 4, '2025-10-21'),
(176, 236, 32, 3, 2, '2026-05-29'),
(177, 237, 63, 39, 4, '2026-03-04'),
(178, 239, 88, 1, 4, '2025-05-07'),
(179, 241, 108, 24, 5, '2026-05-14'),
(180, 243, 18, 2, 5, '2025-11-02'),
(181, 244, 117, 23, 5, '2026-09-05'),
(182, 245, 88, 22, 4, '2025-06-12'),
(183, 246, 61, 4, 3, '2026-10-10'),
(184, 248, 23, 21, 3.0, '2025-07-19'),
(185, 249, 56, 28, 5, '2025-10-07'),
(186, 250, 87, 1, 5, '2025-08-16'),
(187, 251, 94, 34, 5, '2026-10-09'),
(188, 252, 3, 15, 5.0, '2026-06-19'),
(189, 254, 16, 36, 5, '2025-05-30'),
(190, 256, 107, 34, 5, '2025-08-04'),
(191, 257, 107, 37, 5, '2026-07-22'),
(192, 258, 60, 4, 2, '2026-09-13'),
(193, 259, 85, 11, 5, '2026-03-30'),
(194, 261, 14, 27, 5, '2026-05-10'),
(195, 262, 62, 32, 4.0, '2025-02-03'),
(196, 264, 65, 31, 4, '2026-07-02'),
(197, 265, 11, 30, 5, '2026-09-16'),
(198, 266, 106, 6, 5, '2026-02-14'),
(199, 267, 72, 40, 5, '2026-04-24'),
(200, 268, 71, 34, 4, '2025-04-30'),
(201, 269, 28, 30, 5.0, '2026-07-06'),
(202, 271, 118, 12, 5, '2026-08-17'),
(203, 272, 36, 26, 4.0, '2026-08-10'),
(204, 273, 81, 14, 4, '2026-05-16'),
(205, 275, 115, 35, 3, '2026-01-16'),
(206, 276, 88, 17, 5, '2025-05-29'),
(207, 279, 91, 24, 3, '2025-05-22'),
(208, 282, 67, 5, 4.0, '2026-01-31'),
(209, 283, 68, 31, 4, '2026-05-03'),
(210, 285, 6, 19, 5, '2025-03-12'),
(211, 286, 111, 28, 4, '2026-08-27'),
(212, 287, 5, 6, 4, '2026-08-02'),
(213, 288, 3, 25, 5, '2026-04-13'),
(214, 290, 69, 15, 5, '2026-04-07'),
(215, 293, 71, 30, 5, '2026-05-05'),
(216, 294, 13, 19, 4, '2025-08-20'),
(217, 295, 22, 1, 4, '2026-06-03'),
(218, 296, 46, 20, 5, '2026-04-16'),
(219, 297, 94, 5, 5, '2026-08-15'),
(220, 298, 84, 10, 4, '2026-10-12'),
(221, 299, 85, 16, 4, '2025-04-13'),
(222, 301, 113, 3, 4, '2025-03-17'),
(223, 303, 105, 23, 3, '2025-01-06'),
(224, 305, 27, 38, 3, '2025-06-27'),
(225, 306, 67, 26, 4, '2026-06-15'),
(226, 307, 107, 27, 4.0, '2026-08-21'),
(227, 308, 9, 15, 3.0, '2025-03-21'),
(228, 309, 77, 3, 5.0, '2025-12-18'),
(229, 310, 54, 24, 5.0, '2025-11-09'),
(230, 311, 13, 28, 5, '2026-07-12'),
(231, 312, 74, 34, 5, '2025-10-01'),
(232, 314, 71, 36, 3, '2026-02-12'),
(233, 317, 52, 40, 5.0, '2026-03-12'),
(234, 318, 37, 13, 3, '2026-01-11'),
(235, 319, 100, 26, 5.0, '2026-03-04'),
(236, 323, 97, 22, 4, '2026-09-20'),
(237, 326, 64, 13, 5, '2025-05-31'),
(238, 328, 118, 33, 4, '2026-07-01'),
(239, 329, 59, 8, 4.0, '2026-05-18'),
(240, 330, 34, 16, 4.0, '2025-09-24'),
(241, 331, 17, 37, 4, '2026-08-09'),
(242, 332, 23, 27, 4, '2026-01-12'),
(243, 333, 8, 14, 4.0, '2025-11-24'),
(244, 334, 26, 37, 4, '2025-09-16'),
(245, 337, 67, 29, 3, '2026-09-15'),
(246, 339, 11, 25, 5, '2026-06-22'),
(247, 340, 111, 31, 5.0, '2025-11-21'),
(248, 341, 82, 35, 1, '2026-01-29'),
(249, 343, 56, 19, 5, '2026-02-04'),
(250, 344, 29, 17, 5, '2026-01-12'),
(251, 345, 25, 5, 2.0, '2025-03-22'),
(252, 346, 3, 12, 4, '2025-04-02'),
(253, 347, 48, 30, 4, '2026-09-07'),
(254, 348, 105, 25, 3, '2025-10-08'),
(255, 349, 61, 25, 4, '2026-04-04'),
(256, 350, 111, 14, 2, '2025-08-25'),
(257, 351, 89, 39, 5, '2025-07-01'),
(258, 353, 93, 9, 4, '2026-05-30'),
(259, 354, 36, 39, 5, '2026-01-23'),
(260, 355, 114, 2, 5, '2025-06-24'),
(261, 356, 79, 19, 3, '2025-03-22'),
(262, 357, 13, 3, 1, '2025-12-23'),
(263, 358, 84, 32, 5.0, '2025-09-21'),
(264, 359, 6, 5, 5, '2026-01-14'),
(265, 360, 72, 36, 4, '2026-02-25'),
(266, 361, 85, 11, 5.0, '2025-08-18'),
(267, 362, 31, 37, 5, '2026-07-12'),
(268, 364, 106, 18, 3, '2025-01-28'),
(269, 365, 73, 14, 5.0, '2026-08-01'),
(270, 367, 30, 39, 3, '2025-02-09'),
(271, 368, 58, 39, 5, '2025-11-11'),
(272, 369, 11, 26, 5.0, '2025-04-06'),
(273, 370, 32, 16, 4.0, '2025-08-24'),
(274, 373, 112, 19, 4, '2025-08-11'),
(275, 374, 80, 10, 2, '2026-04-29'),
(276, 375, 9, 25, 5, '2025-01-15'),
(277, 378, 65, 18, 4, '2026-10-03'),
(278, 379, 12, 25, 5.0, '2025-06-25'),
(279, 381, 120, 37, 5, '2026-02-11'),
(280, 382, 53, 20, 5, '2026-07-22'),
(281, 383, 88, 2, 4, '2025-04-08'),
(282, 385, 26, 14, 5, '2026-09-24'),
(283, 386, 93, 21, 5.0, '2025-03-21'),
(284, 387, 50, 34, 5.0, '2025-11-17'),
(285, 388, 116, 10, 2, '2026-06-11'),
(286, 389, 76, 13, 5, '2025-08-25'),
(287, 390, 68, 25, 5, '2026-02-05'),
(288, 391, 54, 20, 4, '2026-04-02'),
(289, 392, 70, 1, 5, '2025-06-08'),
(290, 393, 80, 36, 4, '2025-04-19'),
(291, 394, 7, 7, 4, '2026-05-05'),
(292, 395, 12, 20, 5, '2026-08-21'),
(293, 396, 68, 27, 5, '2025-06-02'),
(294, 397, 55, 39, 5, '2025-04-05'),
(295, 400, 33, 5, 5, '2026-07-13'),
(296, 401, 118, 31, 5, '2025-12-17'),
(297, 402, 107, 34, 5, '2026-02-09'),
(298, 403, 49, 35, 3, '2025-05-17'),
(299, 404, 48, 29, 4.0, '2025-05-08'),
(300, 405, 20, 13, 4.0, '2026-07-19'),
(301, 406, 15, 1, 5, '2025-08-31'),
(302, 407, 42, 13, 5.0, '2026-01-23'),
(303, 408, 66, 7, 4, '2026-02-05'),
(304, 410, 23, 39, 4, '2025-09-17'),
(305, 412, 34, 24, 4, '2026-04-30'),
(306, 413, 109, 11, 4, '2026-01-06'),
(307, 414, 52, 38, 4, '2025-06-27'),
(308, 415, 73, 22, 4, '2026-04-28'),
(309, 416, 106, 29, 3, '2025-02-20'),
(310, 417, 105, 9, 4.0, '2026-04-27'),
(311, 418, 102, 20, 5, '2026-03-01'),
(312, 419, 1, 36, 4, '2026-09-23'),
(313, 420, 85, 12, 3, '2026-02-09'),
(314, 421, 10, 2, 5.0, '2025-04-10'),
(315, 422, 24, 30, 4.0, '2026-08-21'),
(316, 423, 35, 27, 5.0, '2025-01-28'),
(317, 424, 110, 18, 5.0, '2026-10-11'),
(318, 427, 74, 4, 4, '2025-07-29'),
(319, 428, 2, 8, 4.0, '2026-06-23'),
(320, 430, 99, 25, 3, '2025-06-03'),
(321, 433, 118, 18, 4, '2026-08-08'),
(322, 434, 87, 12, 5, '2026-05-06'),
(323, 436, 82, 8, 4, '2025-04-05'),
(324, 439, 79, 26, 3, '2025-04-16'),
(325, 440, 10, 37, 5.0, '2025-12-29'),
(326, 444, 50, 13, 4.0, '2026-04-05'),
(327, 445, 31, 32, 4, '2026-04-14'),
(328, 446, 101, 3, 3, '2026-08-11'),
(329, 447, 63, 2, 5.0, '2026-05-26'),
(330, 450, 43, 5, 3.0, '2026-07-06'),
(331, 451, 49, 11, 5, '2025-01-05'),
(332, 452, 27, 10, 3, '2025-10-28'),
(333, 454, 65, 15, 5, '2025-02-08'),
(334, 455, 83, 24, 5, '2025-07-03'),
(335, 457, 30, 8, 2, '2025-06-22'),
(336, 458, 19, 14, 3.0, '2025-10-10'),
(337, 459, 8, 18, 5.0, '2025-12-01'),
(338, 463, 55, 34, 4, '2026-08-22'),
(339, 464, 38, 16, 3, '2026-05-03'),
(340, 465, 24, 24, 5.0, '2025-02-21'),
(341, 467, 7, 8, 3, '2026-03-28'),
(342, 469, 42, 23, 5, '2025-07-22'),
(343, 472, 70, 9, 5, '2025-11-20'),
(344, 473, 53, 38, 5, '2026-03-09'),
(345, 474, 102, 17, 3.0, '2025-07-30'),
(346, 475, 37, 12, 5, '2025-06-23'),
(347, 476, 86, 21, 3, '2025-11-23'),
(348, 477, 119, 21, 5, '2026-04-17'),
(349, 478, 89, 8, 2, '2026-05-09'),
(350, 479, 75, 34, 4.0, '2025-01-17'),
(351, 480, 78, 33, 4, '2025-10-17'),
(352, 484, 97, 9, 4, '2025-07-31'),
(353, 485, 20, 17, 4, '2026-04-22'),
(354, 487, 16, 24, 4, '2025-04-29'),
(355, 488, 7, 19, 5, '2026-01-10'),
(356, 491, 15, 9, 5, '2025-08-16'),
(357, 492, 29, 9, 5, '2025-04-02'),
(358, 493, 26, 7, 3, '2026-03-09'),
(359, 494, 118, 39, 3.0, '2025-05-15'),
(360, 498, 53, 8, 4, '2025-03-22'),
(361, 499, 50, 19, 5, '2026-09-05'),
(362, 500, 87, 24, 5, '2026-05-05'),
(363, 501, 95, 11, 4.0, '2025-09-04'),
(364, 502, 76, 18, 3, '2026-05-01'),
(365, 503, 64, 15, 3.0, '2026-06-22'),
(366, 504, 80, 7, 4.0, '2026-07-14'),
(367, 505, 70, 2, 5, '2025-10-07'),
(368, 506, 114, 11, 5, '2025-08-16'),
(369, 507, 72, 11, 3.0, '2025-07-12'),
(370, 509, 46, 27, 3.0, '2025-06-30'),
(371, 511, 41, 25, 5, '2026-02-22'),
(372, 512, 22, 40, 5, '2025-05-28'),
(373, 513, 103, 15, 3, '2026-09-07'),
(374, 514, 65, 20, 5, '2025-10-29'),
(375, 515, 74, 32, 2, '2026-04-10'),
(376, 517, 82, 14, 4, '2026-04-16'),
(377, 520, 53, 24, 5, '2025-06-22'),
(378, 521, 43, 38, 2.0, '2025-06-08'),
(379, 522, 48, 8, 5, '2025-12-13'),
(380, 525, 97, 16, 3, '2025-11-16'),
(381, 526, 61, 27, 5, '2026-08-24'),
(382, 527, 89, 2, 3, '2026-04-05'),
(383, 529, 88, 38, 5.0, '2025-03-03'),
(384, 530, 81, 15, 5, '2025-07-10'),
(385, 531, 73, 8, 4, '2025-11-14'),
(386, 532, 37, 32, 3, '2026-09-16'),
(387, 533, 34, 16, 5, '2025-09-27'),
(388, 536, 6, 38, 3, '2026-01-03'),
(389, 537, 41, 3, 4, '2026-06-29'),
(390, 539, 7, 15, 5, '2025-07-09'),
(391, 540, 59, 32, 5.0, '2025-04-01'),
(392, 541, 28, 38, 5, '2025-05-12'),
(393, 544, 103, 37, 3, '2026-08-07'),
(394, 545, 23, 16, 4, '2026-09-13'),
(395, 546, 116, 39, 4, '2026-08-30'),
(396, 547, 104, 24, 5, '2026-04-05'),
(397, 548, 68, 34, 4, '2025-11-15'),
(398, 549, 38, 37, 4, '2025-02-03'),
(399, 550, 75, 6, 5, '2026-06-24'),
(400, 553, 78, 32, 4, '2026-05-19'),
(401, 554, 90, 13, 3, '2026-04-18'),
(402, 555, 3, 8, 4, '2025-12-20'),
(403, 556, 2, 7, 5.0, '2026-06-21'),
(404, 557, 120, 32, 5, '2025-11-04'),
(405, 558, 58, 28, 5, '2026-06-14'),
(406, 559, 17, 19, 5, '2026-04-21'),
(407, 562, 15, 40, 5.0, '2025-12-21'),
(408, 563, 78, 7, 3, '2026-09-06'),
(409, 564, 112, 14, 5, '2026-05-31'),
(410, 566, 48, 27, 4.0, '2026-07-03'),
(411, 567, 102, 24, 5, '2026-07-16'),
(412, 571, 11, 3, 4, '2026-06-13'),
(413, 572, 97, 11, 2, '2026-03-08'),
(414, 574, 104, 38, 4, '2025-08-07'),
(415, 576, 61, 14, 5, '2026-05-09'),
(416, 577, 89, 32, 2, '2026-01-04'),
(417, 578, 72, 24, 4, '2025-03-22'),
(418, 580, 1, 8, 4.0, '2026-09-27'),
(419, 582, 44, 35, 5.0, '2026-06-21'),
(420, 583, 83, 8, 1.0, '2026-03-27'),
(421, 584, 24, 2, 5, '2026-08-28'),
(422, 585, 44, 28, 4, '2026-09-19'),
(423, 588, 7, 13, 4, '2025-12-26'),
(424, 591, 101, 16, 3, '2025-11-26'),
(425, 592, 35, 39, 3, '2026-09-06'),
(426, 597, 87, 8, 4, '2025-10-09'),
(427, 599, 47, 3, 5.0, '2025-01-06'),
(428, 600, 87, 39, 4, '2026-03-05'),
(429, 602, 84, 4, 4, '2025-07-19'),
(430, 603, 69, 29, 3, '2025-05-22'),
(431, 604, 26, 11, 4, '2026-04-02'),
(432, 605, 32, 7, 5, '2026-08-30'),
(433, 606, 75, 8, 2.0, '2025-10-03'),
(434, 607, 81, 28, 5, '2026-02-12'),
(435, 608, 59, 25, 4, '2026-03-28'),
(436, 609, 2, 39, 4, '2026-02-22'),
(437, 611, 114, 35, 5, '2025-08-14'),
(438, 612, 55, 23, 5, '2026-07-27'),
(439, 613, 79, 20, 5, '2025-03-18'),
(440, 614, 80, 14, 2, '2026-08-12'),
(441, 616, 23, 15, 5, '2026-09-10'),
(442, 617, 84, 8, 3, '2025-11-29'),
(443, 618, 102, 13, 5.0, '2026-05-21'),
(444, 620, 114, 32, 4, '2026-07-31'),
(445, 623, 71, 6, 4, '2025-11-20'),
(446, 624, 41, 18, 5, '2025-11-18'),
(447, 625, 101, 18, 5, '2025-02-22'),
(448, 626, 25, 39, 5, '2025-01-07'),
(449, 627, 61, 33, 5, '2025-06-15'),
(450, 628, 109, 13, 4, '2025-11-16'),
(451, 629, 44, 15, 2, '2026-07-03'),
(452, 632, 5, 39, 4, '2025-05-26'),
(453, 633, 67, 1, 5, '2025-10-13'),
(454, 634, 17, 14, 3, '2025-04-26'),
(455, 637, 109, 12, 5, '2026-03-27'),
(456, 639, 53, 36, 2, '2026-07-05'),
(457, 641, 42, 30, 3, '2025-03-02'),
(458, 642, 78, 7, 4, '2026-01-25'),
(459, 643, 92, 3, 2, '2026-05-23'),
(460, 644, 7, 25, 5, '2025-06-23'),
(461, 646, 51, 28, 4, '2025-03-19'),
(462, 647, 84, 40, 5.0, '2026-10-08'),
(463, 648, 22, 17, 5, '2026-04-05'),
(464, 650, 65, 38, 2, '2026-03-26'),
(465, 651, 64, 19, 4, '2025-05-30'),
(466, 652, 67, 27, 4, '2026-09-09'),
(467, 655, 40, 11, 3, '2025-05-09'),
(468, 656, 51, 25, 5, '2025-11-05'),
(469, 657, 77, 35, 4, '2025-07-07'),
(470, 658, 118, 13, 4.0, '2026-06-17'),
(471, 659, 10, 27, 5, '2026-02-17'),
(472, 660, 84, 25, 4, '2025-12-15'),
(473, 661, 88, 10, 5.0, '2025-01-10'),
(474, 662, 117, 13, 5, '2025-07-04'),
(475, 663, 14, 37, 1, '2026-06-30'),
(476, 664, 100, 27, 5, '2025-07-30'),
(477, 666, 14, 11, 3, '2025-10-03'),
(478, 667, 35, 1, 4, '2025-06-03'),
(479, 668, 44, 24, 1, '2025-09-21'),
(480, 669, 93, 9, 5, '2026-09-26'),
(481, 670, 66, 27, 4.0, '2025-01-13'),
(482, 675, 82, 32, 5, '2026-09-28'),
(483, 676, 84, 36, 4, '2025-07-08'),
(484, 677, 49, 37, 5, '2026-03-06'),
(485, 678, 67, 39, 4.0, '2025-10-16'),
(486, 679, 37, 10, 4, '2025-08-14'),
(487, 680, 8, 22, 5, '2026-05-26'),
(488, 681, 3, 36, 5, '2026-05-09'),
(489, 682, 90, 36, 3, '2025-08-24'),
(490, 684, 19, 25, 5, '2025-03-12'),
(491, 685, 81, 26, 5, '2025-06-25'),
(492, 686, 100, 30, 5, '2026-04-21'),
(493, 687, 76, 37, 4, '2026-05-21'),
(494, 688, 13, 21, 5, '2025-05-15'),
(495, 689, 97, 14, 5, '2026-05-22'),
(496, 690, 72, 17, 5, '2026-01-04'),
(497, 691, 85, 35, 5, '2025-12-24'),
(498, 694, 87, 28, 5.0, '2025-02-21'),
(499, 695, 78, 11, 5, '2026-07-28'),
(500, 697, 29, 25, 5, '2026-01-19'),
(501, 698, 71, 18, 1.0, '2025-05-05'),
(502, 699, 92, 10, 5, '2026-02-18'),
(503, 703, 87, 33, 5, '2026-01-11'),
(504, 706, 49, 11, 4, '2026-05-10'),
(505, 707, 95, 37, 4, '2026-04-14'),
(506, 710, 69, 18, 3, '2025-04-29'),
(507, 713, 102, 2, 1, '2025-12-31'),
(508, 714, 38, 19, 5, '2025-06-30'),
(509, 715, 86, 28, 2, '2026-05-26'),
(510, 717, 29, 22, 4, '2026-01-07'),
(511, 718, 115, 4, 4, '2025-02-08'),
(512, 719, 47, 22, 5.0, '2026-05-03'),
(513, 722, 61, 13, 5, '2025-04-04'),
(514, 723, 9, 31, 5, '2026-03-13'),
(515, 724, 64, 35, 1.0, '2025-11-16'),
(516, 725, 28, 38, 3, '2026-01-03'),
(517, 726, 6, 35, 5, '2026-04-12'),
(518, 727, 69, 8, 5, '2026-04-06'),
(519, 728, 8, 1, 5, '2025-05-09'),
(520, 729, 112, 39, 5, '2025-06-10'),
(521, 730, 19, 31, 4, '2025-12-01'),
(522, 731, 21, 12, 5, '2025-04-15'),
(523, 734, 95, 22, 2, '2025-12-17'),
(524, 736, 4, 15, 5, '2025-09-15'),
(525, 737, 22, 8, 3.0, '2025-09-18'),
(526, 738, 43, 39, 4, '2026-05-02'),
(527, 739, 104, 5, 4, '2025-08-22'),
(528, 740, 19, 6, 3, '2026-07-14'),
(529, 741, 50, 27, 5, '2026-01-24'),
(530, 744, 107, 36, 5, '2026-08-27'),
(531, 745, 7, 7, 5, '2026-09-03'),
(532, 746, 20, 12, 1, '2026-01-20'),
(533, 747, 20, 4, 5.0, '2026-01-02'),
(534, 748, 40, 15, 4.0, '2025-03-09'),
(535, 749, 78, 5, 3, '2026-04-21'),
(536, 750, 47, 39, 5, '2025-07-25'),
(537, 751, 31, 18, 5, '2025-02-02'),
(538, 752, 51, 33, 3, '2026-06-13'),
(539, 754, 114, 6, 4.0, '2026-07-15'),
(540, 756, 13, 1, 4, '2025-12-30'),
(541, 758, 6, 24, 5, '2026-09-17'),
(542, 759, 113, 3, 4, '2026-07-30'),
(543, 760, 29, 25, 5, '2025-12-06'),
(544, 761, 99, 28, 5, '2025-02-17'),
(545, 762, 19, 14, 4, '2026-03-14'),
(546, 763, 98, 28, 5, '2025-03-03'),
(547, 764, 24, 4, 3, '2026-07-03'),
(548, 770, 2, 24, 5, '2025-08-12'),
(549, 771, 67, 22, 5, '2025-11-09'),
(550, 773, 14, 32, 5, '2025-11-20'),
(551, 775, 48, 15, 5, '2026-10-03'),
(552, 776, 2, 2, 5.0, '2025-09-02'),
(553, 777, 55, 9, 5, '2025-08-20'),
(554, 778, 108, 36, 5, '2025-03-10'),
(555, 779, 74, 25, 4, '2025-11-27'),
(556, 781, 16, 7, 2, '2025-05-12'),
(557, 784, 70, 1, 5, '2025-03-30'),
(558, 785, 42, 9, 4, '2025-07-15'),
(559, 787, 22, 14, 5, '2025-11-05'),
(560, 788, 115, 5, 5, '2026-01-08'),
(561, 789, 102, 12, 5, '2025-06-06'),
(562, 791, 104, 5, 5, '2026-07-05'),
(563, 792, 16, 8, 5, '2025-08-27'),
(564, 793, 37, 9, 4, '2026-01-20'),
(565, 794, 97, 23, 5, '2026-07-19'),
(566, 795, 80, 7, 5, '2026-08-25'),
(567, 797, 34, 22, 5, '2026-05-25'),
(568, 798, 82, 29, 3, '2025-06-25'),
(569, 799, 92, 6, 1, '2026-04-26'),
(570, 800, 60, 25, 4, '2025-09-06'),
(571, 801, 109, 33, 4, '2025-09-23'),
(572, 803, 24, 18, 5.0, '2025-11-26'),
(573, 804, 43, 4, 5.0, '2025-03-13'),
(574, 805, 78, 32, 4, '2026-05-12'),
(575, 806, 69, 7, 4, '2025-10-13'),
(576, 807, 91, 39, 3, '2025-05-16'),
(577, 808, 22, 12, 5, '2025-01-10'),
(578, 809, 77, 23, 3, '2026-09-29'),
(579, 810, 100, 7, 5, '2025-11-26'),
(580, 811, 91, 22, 3, '2025-07-16'),
(581, 812, 4, 16, 5, '2025-05-31'),
(582, 813, 113, 34, 5, '2026-10-09'),
(583, 816, 39, 32, 4, '2025-01-12'),
(584, 820, 113, 21, 5, '2026-07-14'),
(585, 821, 70, 12, 4, '2025-04-12'),
(586, 822, 60, 2, 5.0, '2025-03-06'),
(587, 823, 113, 19, 4, '2025-10-21'),
(588, 824, 43, 39, 5, '2025-12-17'),
(589, 826, 89, 13, 5, '2025-04-22'),
(590, 828, 88, 29, 5, '2025-04-17'),
(591, 829, 62, 19, 3, '2025-09-25'),
(592, 831, 18, 30, 5, '2025-04-26'),
(593, 832, 84, 10, 5, '2025-12-01'),
(594, 834, 76, 38, 5, '2025-02-19'),
(595, 836, 15, 3, 5.0, '2026-03-18'),
(596, 837, 72, 13, 4.0, '2025-11-15'),
(597, 838, 4, 7, 5.0, '2025-01-05'),
(598, 839, 64, 13, 5, '2025-12-31'),
(599, 840, 73, 6, 4, '2025-03-15'),
(600, 841, 50, 23, 5, '2025-02-24'),
(601, 842, 75, 31, 5, '2025-09-04'),
(602, 844, 77, 40, 4, '2025-04-05'),
(603, 846, 7, 25, 5, '2026-05-26'),
(604, 847, 30, 6, 5, '2025-10-29'),
(605, 848, 10, 4, 4, '2025-07-26'),
(606, 849, 85, 5, 4.0, '2025-05-31'),
(607, 850, 38, 16, 4, '2026-05-24'),
(608, 851, 117, 9, 4, '2026-06-25'),
(609, 852, 15, 2, 4, '2025-07-22'),
(610, 853, 50, 29, 5.0, '2025-10-04'),
(611, 856, 55, 37, 4, '2025-10-05'),
(612, 857, 99, 35, 4, '2025-01-29'),
(613, 858, 109, 12, 3.0, '2025-11-17'),
(614, 859, 71, 21, 5, '2025-07-08'),
(615, 860, 30, 8, 4, '2026-09-19'),
(616, 861, 3, 23, 4, '2025-06-21'),
(617, 866, 69, 8, 4, '2025-12-11'),
(618, 868, 113, 27, 5, '2026-02-13'),
(619, 869, 119, 35, 3, '2026-03-18'),
(620, 870, 81, 13, 2, '2025-05-02'),
(621, 871, 4, 11, 5, '2026-09-24'),
(622, 872, 44, 22, 4, '2025-02-03'),
(623, 874, 49, 21, 5.0, '2026-06-11'),
(624, 875, 75, 33, 5, '2025-10-07'),
(625, 876, 13, 23, 5, '2025-07-29'),
(626, 877, 119, 15, 5, '2025-05-31'),
(627, 878, 63, 2, 5, '2026-02-21'),
(628, 879, 57, 28, 4, '2026-09-22'),
(629, 880, 42, 11, 3.0, '2025-11-27'),
(630, 881, 41, 13, 3, '2026-04-03'),
(631, 883, 1, 28, 4, '2026-03-22'),
(632, 884, 62, 34, 4, '2026-09-30'),
(633, 885, 15, 19, 4, '2025-06-30'),
(634, 886, 100, 31, 4, '2025-06-21'),
(635, 888, 105, 3, 4.0, '2025-06-11'),
(636, 889, 70, 2, 4, '2026-07-23'),
(637, 890, 21, 35, 2.0, '2026-08-07'),
(638, 891, 14, 33, 5, '2025-04-25'),
(639, 892, 84, 26, 5, '2025-02-25'),
(640, 893, 13, 38, 3.0, '2026-09-18'),
(641, 897, 48, 31, 5.0, '2025-08-15'),
(642, 898, 32, 6, 4, '2026-01-17'),
(643, 899, 5, 21, 4, '2025-07-15'),
(644, 900, 66, 36, 5, '2026-05-25'),
(645, 901, 114, 28, 4, '2026-08-09'),
(646, 903, 48, 34, 4, '2025-12-04'),
(647, 904, 54, 12, 4, '2025-01-05'),
(648, 905, 9, 23, 5, '2026-04-04'),
(649, 906, 120, 17, 5, '2026-03-08'),
(650, 909, 55, 31, 4, '2025-06-25'),
(651, 910, 114, 39, 4, '2026-06-03'),
(652, 911, 23, 2, 5, '2026-06-15'),
(653, 912, 26, 29, 4, '2025-01-05'),
(654, 916, 41, 7, 5, '2026-04-23'),
(655, 917, 67, 1, 4, '2026-05-03'),
(656, 918, 78, 13, 4, '2026-04-08'),
(657, 919, 73, 30, 4, '2025-05-14'),
(658, 920, 59, 6, 4, '2026-06-29'),
(659, 921, 107, 13, 5, '2025-08-04'),
(660, 922, 107, 11, 4, '2025-04-24'),
(661, 923, 90, 33, 5, '2026-01-10'),
(662, 924, 18, 30, 1, '2026-02-15'),
(663, 925, 61, 22, 5, '2025-09-18'),
(664, 928, 114, 39, 5, '2026-07-02'),
(665, 929, 59, 26, 4, '2026-04-25'),
(666, 930, 20, 36, 5, '2025-04-27'),
(667, 932, 87, 28, 5, '2025-02-22'),
(668, 933, 47, 22, 4, '2026-03-13'),
(669, 934, 44, 25, 3.0, '2025-07-27'),
(670, 935, 107, 7, 5, '2026-05-15'),
(671, 936, 2, 32, 5.0, '2025-08-09'),
(672, 937, 47, 8, 5, '2026-09-26'),
(673, 939, 48, 17, 4, '2025-08-04'),
(674, 940, 77, 8, 4, '2025-07-01'),
(675, 942, 11, 22, 3, '2025-01-17'),
(676, 944, 56, 18, 4, '2026-03-17'),
(677, 945, 36, 18, 4, '2025-06-11'),
(678, 947, 57, 10, 3, '2026-01-23'),
(679, 948, 72, 23, 3, '2025-09-27'),
(680, 950, 16, 7, 4.0, '2025-03-22'),
(681, 951, 36, 21, 5, '2026-01-02'),
(682, 953, 13, 25, 5, '2025-10-27'),
(683, 954, 79, 16, 5, '2026-05-14'),
(684, 956, 27, 37, 5, '2026-05-14'),
(685, 957, 112, 11, 4, '2025-01-06'),
(686, 959, 106, 4, 3, '2025-09-22'),
(687, 960, 98, 38, 5, '2025-09-25'),
(688, 961, 59, 32, 5, '2025-08-04'),
(689, 962, 67, 19, 5, '2026-02-15'),
(690, 963, 20, 9, 1, '2026-09-18'),
(691, 966, 62, 25, 4, '2025-09-07'),
(692, 968, 109, 35, 4, '2026-02-17'),
(693, 969, 23, 3, 4, '2025-07-22'),
(694, 970, 30, 16, 3, '2025-03-13'),
(695, 971, 13, 35, 5.0, '2025-12-22'),
(696, 972, 104, 40, 5, '2026-07-04'),
(697, 973, 34, 35, 5, '2026-05-09'),
(698, 974, 64, 11, 4, '2026-05-06'),
(699, 975, 65, 20, 4, '2025-03-17'),
(700, 978, 107, 21, 5, '2026-02-15'),
(701, 979, 59, 18, 4.0, '2025-06-02'),
(702, 980, 95, 13, 5, '2026-09-16'),
(703, 981, 100, 25, 5, '2026-03-19'),
(704, 982, 61, 9, 4.0, '2026-08-24'),
(705, 983, 98, 17, 5, '2025-01-17'),
(706, 985, 18, 8, 2.0, '2026-08-11'),
(707, 986, 112, 21, 5.0, '2026-02-23'),
(708, 988, 56, 18, 5, '2025-04-22'),
(709, 990, 34, 15, 5, '2025-11-30'),
(710, 992, 42, 21, 5, '2025-08-09'),
(711, 993, 16, 25, 5.0, '2025-10-05'),
(712, 994, 117, 38, 4, '2026-07-06'),
(713, 995, 103, 33, 4, '2026-01-06'),
(714, 997, 94, 21, 5, '2025-05-10'),
(715, 999, 101, 11, 2, '2025-08-12'),
(716, 1005, 43, 30, 5, '2025-08-28'),
(717, 1006, 24, 1, 5, '2025-04-29'),
(718, 1008, 33, 22, 2.0, '2025-03-12'),
(719, 1009, 17, 7, 5.0, '2025-03-29'),
(720, 1010, 24, 26, 5.0, '2026-09-04'),
(721, 1011, 68, 4, 5.0, '2025-06-18'),
(722, 1014, 40, 14, 4.0, '2026-07-05'),
(723, 1015, 25, 16, 4, '2025-07-21'),
(724, 1016, 2, 8, 5, '2025-03-16'),
(725, 1019, 47, 16, 4, '2025-02-11'),
(726, 1020, 46, 6, 5.0, '2025-06-27'),
(727, 1021, 78, 37, 5, '2026-03-15'),
(728, 1022, 75, 39, 5, '2026-06-27'),
(729, 1023, 86, 2, 5, '2025-01-18'),
(730, 1025, 99, 11, 5, '2026-06-24'),
(731, 1026, 41, 20, 4, '2026-04-11'),
(732, 1027, 104, 29, 4, '2025-08-24'),
(733, 1028, 26, 6, 5, '2026-10-01'),
(734, 1029, 109, 19, 5, '2025-06-13'),
(735, 1030, 32, 15, 5.0, '2025-01-10'),
(736, 1032, 103, 17, 5.0, '2025-06-21'),
(737, 1033, 75, 9, 5, '2026-01-26'),
(738, 1034, 60, 18, 5, '2026-03-27'),
(739, 1036, 115, 2, 4, '2026-05-29'),
(740, 1037, 73, 33, 3, '2026-05-12'),
(741, 1038, 79, 5, 5, '2025-04-28'),
(742, 1040, 90, 31, 4, '2025-03-12'),
(743, 1041, 45, 6, 1.0, '2026-01-17'),
(744, 1044, 20, 39, 5.0, '2026-10-12'),
(745, 1045, 114, 8, 5, '2025-09-12'),
(746, 1046, 59, 36, 5, '2026-05-03'),
(747, 1047, 46, 4, 4, '2025-03-08'),
(748, 1048, 58, 13, 4, '2025-11-14'),
(749, 1049, 99, 4, 5, '2025-03-07'),
(750, 1051, 23, 33, 4.0, '2025-03-14'),
(751, 1054, 80, 17, 4, '2026-10-03'),
(752, 1055, 105, 32, 5, '2026-04-02'),
(753, 1056, 21, 32, 5, '2025-08-27'),
(754, 1058, 14, 8, 3.0, '2025-05-15'),
(755, 1059, 99, 3, 3, '2026-06-13'),
(756, 1060, 26, 4, 5, '2025-08-01'),
(757, 1061, 108, 16, 5, '2025-04-28'),
(758, 1062, 93, 21, 3, '2025-03-17'),
(759, 1065, 59, 35, 2, '2025-07-29'),
(760, 1066, 19, 3, 5, '2026-10-03'),
(761, 1067, 94, 29, 5.0, '2025-09-22'),
(762, 1068, 47, 30, 5.0, '2026-04-15'),
(763, 1072, 79, 34, 5, '2026-07-28'),
(764, 1073, 26, 10, 4, '2025-09-22'),
(765, 1074, 103, 36, 5, '2025-10-30'),
(766, 1078, 86, 13, 4.0, '2025-09-16'),
(767, 1079, 36, 34, 4, '2025-05-02'),
(768, 1081, 39, 25, 5, '2025-10-11'),
(769, 1082, 53, 22, 5, '2026-02-07'),
(770, 1083, 111, 33, 5, '2026-08-11'),
(771, 1084, 2, 1, 3, '2025-04-25'),
(772, 1085, 26, 6, 4, '2025-01-04'),
(773, 1086, 91, 32, 3, '2025-07-30'),
(774, 1087, 34, 10, 4.0, '2025-04-01'),
(775, 1089, 33, 19, 5, '2025-02-15'),
(776, 1090, 96, 6, 4, '2026-05-24'),
(777, 1093, 116, 30, 5, '2026-06-22'),
(778, 1094, 52, 24, 4, '2025-04-21'),
(779, 1095, 51, 11, 5, '2025-06-16'),
(780, 1096, 46, 7, 4, '2026-03-19'),
(781, 1097, 44, 20, 4, '2025-03-30'),
(782, 1099, 61, 18, 5.0, '2026-08-02'),
(783, 1100, 79, 16, 4.0, '2026-10-11'),
(784, 1101, 116, 18, 4, '2026-07-21'),
(785, 1103, 114, 35, 5, '2025-08-04'),
(786, 1105, 19, 29, 4.0, '2025-11-20'),
(787, 1106, 17, 21, 5, '2026-09-25'),
(788, 1107, 23, 21, 4, '2025-07-26'),
(789, 1108, 18, 10, 3, '2026-06-05'),
(790, 1109, 70, 4, 5, '2026-07-30'),
(791, 1110, 30, 16, 5, '2025-01-18'),
(792, 1111, 65, 21, 5, '2025-01-15'),
(793, 1112, 30, 38, 1.0, '2026-05-27'),
(794, 1114, 51, 8, 4, '2025-11-21'),
(795, 1115, 96, 14, 5.0, '2026-08-30'),
(796, 1116, 114, 17, 5, '2025-08-14'),
(797, 1117, 51, 39, 1, '2026-02-13'),
(798, 1118, 80, 4, 4, '2025-08-10'),
(799, 1119, 95, 24, 5, '2026-04-22'),
(800, 1120, 16, 2, 4, '2025-03-24'),
(801, 1121, 28, 5, 3, '2025-01-28'),
(802, 1125, 82, 23, 4.0, '2025-10-20'),
(803, 1128, 81, 11, 5.0, '2026-08-24'),
(804, 1129, 1, 17, 5, '2025-06-15'),
(805, 1130, 67, 26, 5, '2026-07-01'),
(806, 1131, 115, 33, 3, '2025-02-22'),
(807, 1132, 4, 2, 5, '2025-06-01'),
(808, 1133, 2, 39, 5, '2025-10-01'),
(809, 1134, 64, 21, 5, '2026-05-26'),
(810, 1135, 4, 25, 4, '2025-12-13'),
(811, 1136, 5, 21, 5, '2025-06-07'),
(812, 1137, 36, 37, 4, '2026-03-03'),
(813, 1138, 55, 8, 4, '2025-12-18'),
(814, 1140, 95, 39, 4, '2025-12-28'),
(815, 1141, 56, 36, 5, '2025-03-05'),
(816, 1143, 85, 12, 5, '2026-02-12'),
(817, 1145, 28, 13, 5, '2025-06-06'),
(818, 1146, 62, 33, 5, '2025-06-30'),
(819, 1147, 112, 21, 5.0, '2026-05-05'),
(820, 1148, 114, 27, 5, '2025-12-29'),
(821, 1151, 78, 39, 4, '2025-09-03'),
(822, 1152, 77, 33, 4, '2025-06-24'),
(823, 1153, 86, 13, 5, '2025-08-04'),
(824, 1158, 50, 21, 4, '2025-03-31'),
(825, 1159, 119, 28, 5.0, '2025-01-08'),
(826, 1160, 97, 18, 4.0, '2025-04-21'),
(827, 1162, 31, 30, 4, '2025-06-10'),
(828, 1163, 30, 7, 4, '2025-11-19'),
(829, 1164, 56, 34, 5, '2025-12-30'),
(830, 1165, 22, 26, 5.0, '2025-09-15'),
(831, 1166, 32, 5, 4, '2026-02-21'),
(832, 1168, 47, 4, 5, '2025-03-09'),
(833, 1169, 112, 12, 5, '2025-05-02'),
(834, 1170, 37, 36, 5, '2025-06-22'),
(835, 1171, 69, 8, 4, '2025-05-11'),
(836, 1172, 65, 33, 4, '2025-05-02'),
(837, 1175, 78, 37, 4, '2025-10-25'),
(838, 1176, 15, 39, 5, '2025-08-07'),
(839, 1177, 111, 38, 4, '2025-06-28'),
(840, 1179, 117, 25, 4.0, '2025-08-03'),
(841, 1180, 22, 1, 5, '2025-07-16'),
(842, 1182, 56, 33, 5, '2026-06-15'),
(843, 1187, 34, 37, 4, '2026-04-30'),
(844, 1189, 76, 20, 3.0, '2026-02-09'),
(845, 1190, 65, 24, 5, '2026-02-17'),
(846, 1192, 40, 16, 3, '2026-03-05'),
(847, 1194, 12, 10, 3, '2025-05-10'),
(848, 1195, 43, 7, 4, '2025-01-30'),
(849, 1196, 76, 19, 3.0, '2025-07-27'),
(850, 1197, 29, 19, 4, '2026-04-30'),
(851, 1199, 17, 10, 5.0, '2026-05-17'),
(852, 1200, 94, 38, 5, '2026-04-24');

-- Quick validation
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'drivers', COUNT(*) FROM drivers
UNION ALL SELECT 'vehicles', COUNT(*) FROM vehicles
UNION ALL SELECT 'locations', COUNT(*) FROM locations
UNION ALL SELECT 'trips', COUNT(*) FROM trips
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'ratings', COUNT(*) FROM ratings;




USE ride_booking_db;

-- ==========================================================
-- PART 1: ORIGINAL QUESTION BANK (Q1 - Q88)
-- ==========================================================

-- ==========================================================
-- MODULE 1: SELECT
-- ==========================================================

-- Q1. Display all customer details.

SELECT * FROM customers;
-- Q2. Display customer name, age and city.

SELECT customer_name AS "Customer Name", age AS "Age", city AS "City" FROM customers;
-- Q3. Display unique customer cities.

SELECT DISTINCT city AS "Unique Cities" FROM customers;
-- Q4. Display the first five customers.

SELECT * FROM customers LIMIT 5;
-- Q5. Display driver names and experience with aliases.

SELECT driver_name AS "Driver Name", experience AS "Experience (Years)" FROM drivers;
-- ==========================================================
-- MODULE 2: WHERE AND FILTERING
-- ==========================================================

-- Q6. Find customers from Chennai.

SELECT * FROM customers WHERE city = 'Chennai';
-- Q7. Find customers aged 20 to 30 inclusive.

SELECT * FROM customers WHERE age BETWEEN 20 AND 30;
-- Q8. Find drivers with more than five years' experience.

SELECT * FROM drivers WHERE experience > 5;
-- Q9. Find completed trips.

SELECT * FROM trips WHERE status = 'Completed';
-- Q10. Find trips with fare above â‚¹500.

SELECT * FROM trips WHERE fare > 500;
-- Q11. Find trips booked during calendar year 2026.

SELECT * FROM trips WHERE booking_date BETWEEN '2026-01-01' AND '2026-12-31';
-- Q12. Find customers whose names start with A.

SELECT * FROM customers WHERE customer_name LIKE 'A%';
-- Q13. Find cancelled or pending trips.

SELECT * FROM trips WHERE status IN ('Cancelled', 'Pending');
-- Q14. Find active drivers in Chennai.

SELECT * FROM departments WHERE status = 'Active' AND city = 'Chennai';
-- Q15. Find payments that are not successful.

SELECT * FROM payments WHERE status != 'Successful';
-- ==========================================================
-- MODULE 3: SQL COMMANDS
-- ==========================================================

-- Q16. Create a table for archiving trip IDs and statuses.
--      (Name it trip_backup; Q19 to Q22 use it.)

CREATE TABLE trip_backup (
    trip_id INT PRIMARY KEY,
    status VARCHAR(20) NOT NULL
);
-- Q17. Display all tables in the current database.

SELECT table_name FROM information_schema.tables WHERE table_schema = 'ride_booking_db'; #New Concept
-- Q18. Describe the trips table.

DESCRIBE trips;
-- Q19. Rename trip_backup to trip_archive.

RENAME TABLE trip_backup TO trip_archive;
-- Q20. Create an empty copy of the trips table structure.

CREATE TABLE trips_copy LIKE trips; # New Concept: Empty tables with same structure can be created using LIKE keyword.
-- Q21. Remove all rows from trip_archive.

TRUNCATE TABLE trip_archive;
-- Q22. Drop the archive table.

DROP TABLE trip_archive;
-- ==========================================================
-- MODULE 4: UPDATE AND ALTER
-- ==========================================================

-- Q23. Set driver 1 to Inactive.

UPDATE drivers SET status = 'Inactive' WHERE driver_id = 1;
-- Q24. Increase trip 1 fare by â‚¹50.

UPDATE trips SET fare = fare + 50 WHERE trip_id = 1;
-- Q25. Add a discount column to trips.

UPDATE trips ADD COLUMN discount DECIMAL(5,2) DEFAULT 0;
-- Q26. Modify distance to DECIMAL(10,2).

UPDATE trips MODIFY COLUMN distance DECIMAL(10,2);
-- Q27. Rename customer_name to full_name.

UPDATE customers RENAME COLUMN customer_name TO full_name;
-- Q28. Change customer 1's city to Chennai.

UPDATE customers SET city = 'Chennai' WHERE customer_id = 1;
-- Q29. Delete a customer who has never booked a trip.

DELETE FROM customers JOIN trips ON customers.customer_id = trips.customer_id WHERE trips.customer_id IS NULL LIMIT 1;
-- ==========================================================
-- MODULE 5: AGGREGATE FUNCTIONS
-- ==========================================================

-- Q30. Count all customers.

SELECT COUNT(*) AS "Total Customers" FROM customers;
-- Q31. Count all trips.

SELECT COUNT(*) AS "Total Trips" FROM trips;
-- Q32. Calculate revenue from completed trips.

SELECT SUM(fare) AS "Total Revenue" FROM trips WHERE status = 'Completed';
-- Q33. Find average trip fare.

SELECT AVG(fare) AS "Average Trip Fare" FROM trips;
-- Q34. Find maximum and minimum trip fares.

SELECT MAX(fare) AS "Maximum Fare", MIN(fare) AS "Minimum Fare" FROM trips;
-- Q35. Find average driver experience.

SELECT AVG(experience) AS "Average Driver Experience" FROM drivers;
-- Q36. Find total distance of completed trips.

SELECT SUM(distance) AS "Total Distance" FROM trips WHERE status = 'Completed';
-- Q37. Find successful payment amount total.

SELECT SUM(amount) AS "Total Successful Payments" FROM payments WHERE status = 'Successful';
-- ==========================================================
-- MODULE 6: CASE AND GROUP BY
-- ==========================================================

-- Q38. Classify customers by age.

SELECT customer_id AS "Customer ID", full_name AS "Customer Name",
       CASE
           WHEN age < 20 THEN 'Under 20'
           WHEN age BETWEEN 20 AND 29 THEN '20-29'
           WHEN age BETWEEN 30 AND 39 THEN '30-39'
           ELSE '40 and above'
       END AS "Age Group"
FROM customers;
-- Q39. Classify trips by fare band.

SELECT trip_id AS "Trip ID", fare AS "Fare",
       CASE
           WHEN fare < 100 THEN 'Low'
           WHEN fare BETWEEN 100 AND 499 THEN 'Medium'
           ELSE 'High'
       END AS "Fare Band"
FROM trips;
-- Q40. Count trips by status.

SELECT status AS "Trip Status", COUNT(*) AS "Trip Count"
FROM trips
GROUP BY status;
-- Q41. Find total completed-trip fare by pickup city.

SELECT l.city AS "Pickup City", SUM(t.fare) AS "Total Completed Trip Fare"
FROM trips t
JOIN locations l ON t.pickup_location_id = l.location_id
WHERE t.status = 'Completed'
GROUP BY l.city;
-- Q42. Count trips booked by each customer.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", COUNT(t.trip_id) AS "Total Trips"
FROM customers c
LEFT JOIN trips t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.full_name;
-- Q43. Find average fare by vehicle type.

SELECT v.vehicle_type AS "Vehicle Type", AVG(t.fare) AS "Average Fare"
FROM trips t
JOIN vehicles v ON t.vehicle_id = v.vehicle_id
GROUP BY v.vehicle_type;
-- Q44. Count drivers in each city.

SELECT d.city AS "Driver City", COUNT(d.driver_id) AS "Total Drivers"
FROM drivers d
GROUP BY d.city;
-- Q45. Show cities with more than five completed trips.

SELECT l.city AS "City", COUNT(t.trip_id) AS "Completed Trips"
FROM trips t
JOIN locations l ON t.pickup_location_id = l.location_id
WHERE t.status = 'Completed'
GROUP BY l.city
HAVING COUNT(t.trip_id) > 5;
-- ==========================================================
-- MODULE 7: CONSTRAINTS
-- ==========================================================

-- Q46. Create a sample table with primary key and NOT NULL.

CREATE TABLE sample_table (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Q47. Create a table with unique vehicle numbers.

CREATE TABLE vehicles_unique (
    vehicle_id INT PRIMARY KEY,
    vehicle_number VARCHAR(20) UNIQUE NOT NULL,
    vehicle_type VARCHAR(20) NOT NULL
);
-- Q48. Create a table with default Active status.

CREATE TABLE drivers_default_status (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'Active'
);
-- Q49. Create a table with an age CHECK constraint.

CREATE TABLE customers_age_check (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 18)
);
-- Q50. Create a child table with a customer foreign key.

CREATE TABLE trips_with_fk (
    trip_id INT PRIMARY KEY,
    customer_id INT,
    fare DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_trips_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
-- Q51. Try inserting a duplicate vehicle number.

INSERT INTO vehicles_unique (vehicle_id, vehicle_number, vehicle_type) VALUES (1, 'Honda Civic', 'Sedan');
INSERT INTO vehicles_unique (vehicle_id, vehicle_number, vehicle_type) VALUES (2, 'Honda Elevate', 'SUV'); -- This should fail due to UNIQUE constraint.
-- Q52. Try inserting an invalid rating.

INSERT INTO ratings (rating_id, trip_id, rating_value) VALUES (1, 1, 6); -- This should fail due to CHECK constraint (assuming rating_value is between 1 and 5).
-- ==========================================================
-- MODULE 8: JOINS
-- ==========================================================

-- Q53. Display customer names with their trip details.

SELECT c.full_name AS "Customer Name", t.trip_id AS "Trip ID", t.fare AS "Fare", t.status AS "Status"
FROM customers c
JOIN trips t ON c.customer_id = t.customer_id;
-- Q54. Display all customers including those without trips.

SELECT c.full_name AS "Customer Name", t.trip_id AS "Trip ID", t.fare AS "Fare", t.status AS "Status"
FROM customers c
LEFT JOIN trips t ON c.customer_id = t.customer_id;
-- Q55. Display all drivers including those without trips.

SELECT d.driver_name AS "Driver Name", t.trip_id AS "Trip ID", t.fare AS "Fare", t.status AS "Status"
FROM drivers d
LEFT JOIN trips t ON d.driver_id = t.driver_id;
-- Q56. Display customer, driver, fare and status.

SELECT c.full_name AS "Customer Name", d.driver_name AS "Driver Name", t.fare AS "Fare", t.status AS "Status"
FROM trips t
JOIN customers c ON t.customer_id = c.customer_id
JOIN drivers d ON t.driver_id = d.driver_id;
-- Q57. Display pickup and drop city for every trip.

SELECT c.full_name AS "Customer Name", l_pickup.city AS "Pickup City", l_drop.city AS "Drop City"
FROM trips t
JOIN customers c ON t.customer_id = c.customer_id
-- Q58. Display customer names with payment details.

SELECT c.full_name AS "Customer Name", p.payment_id AS "Payment ID", p.amount AS "Amount"
FROM customers c
JOIN payments p ON c.customer_id = p.customer_id;
-- Q59. Display drivers with their vehicle details.

SELECT d.driver_name AS "Driver Name", v.vehicle_type AS "Vehicle Type", v.vehicle_number AS "Vehicle Number"
FROM drivers d
JOIN vehicles v ON d.driver_id = v.driver_id;
-- Q60. Display customer, driver, vehicle type and rating.

SELECT c.full_name AS "Customer Name", d.driver_name AS "Driver Name", v.vehicle_type AS "Vehicle Type", r.rating AS "Rating"
FROM trips t
JOIN customers c ON t.customer_id = c.customer_id
JOIN drivers d ON t.driver_id = d.driver_id
JOIN vehicles v ON d.driver_id = v.driver_id
JOIN ratings r ON t.trip_id = r.trip_id;
-- Q61. Find customers who never booked a trip.

SELECT c.full_name AS "Customer Name"
FROM customers c
WHERE c.customer_id NOT IN (SELECT t.customer_id FROM trips t);
-- Q62. Find drivers who never received a trip.

SELECT d.driver_name AS "Driver Name"
FROM drivers d
WHERE d.driver_id NOT IN (SELECT t.driver_id FROM trips t);
-- ==========================================================
-- MODULE 9: SUBQUERIES
-- ==========================================================

-- Q63. Find trips whose fare is above the overall average fare.

SELECT c.full_name AS "Customer Name", t.trip_id AS "Trip ID", t.fare AS "Fare"
FROM customers c
JOIN trips t ON c.customer_id = t.customer_id
WHERE t.fare > (SELECT AVG(fare) FROM trips);
-- Q64. Find drivers with experience above the driver average.

SELECT d.driver_name AS "Driver Name", d.experience AS "Experience"
FROM drivers d
WHERE d.experience > (SELECT AVG(experience) FROM drivers);
-- Q65. Find customers whose trip count is above the average
--      customer trip count.

SELECT c.full_name AS "Customer Name", COUNT(t.trip_id) AS "Trip Count"
FROM customers c
JOIN trips t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(t.trip_id) > (SELECT AVG(trip_count) FROM (SELECT COUNT(t.trip_id) AS trip_count FROM trips t GROUP BY t.customer_id) AS avg_trip_count);
-- Q66. Find the driver(s) with the highest total trip fare.

SELECT d.driver_name AS "Driver Name", SUM(t.fare) AS "Total Fare"
FROM drivers d
JOIN trips t ON d.driver_id = t.driver_id
GROUP BY d.driver_id, d.driver_name
HAVING SUM(t.fare) = (SELECT MAX(total_fare) FROM (SELECT SUM(t.fare) AS total_fare FROM trips t GROUP BY t.driver_id) AS driver_fare_totals);
-- Q67. Find customers who have at least one completed trip
--      using EXISTS.

SELECT c.full_name AS "Customer Name"
FROM customers c
WHERE EXISTS (SELECT 1 FROM trips t WHERE t.customer_id = c.customer_id AND t.status = 'completed');
-- Q68. Find drivers whose completed-trip fare total exceeds
--      every driver's total in Chennai.

SELECT d.driver_name AS "Driver Name", SUM(t.fare) AS "Total Completed Trip Fare"
FROM drivers d
JOIN trips t ON d.driver_id = t.driver_id
WHERE t.status = 'Completed'
GROUP BY d.driver_id, d.driver_name
HAVING SUM(t.fare) > ALL (SELECT SUM(t2.fare) FROM drivers d2 JOIN trips t2 ON d2.driver_id = t2.driver_id WHERE d2.city = 'Chennai' AND t2.status = 'Completed' GROUP BY d2.driver_id);
-- Q69. Find trips with fare greater than customer 1's average
--      trip fare.

SELECT c.full_name AS "Customer Name", t.trip_id AS "Trip ID", t.fare AS "Fare"
FROM customers c
JOIN trips t ON c.customer_id = t.customer_id
WHERE t.fare > (SELECT AVG(t2.fare) FROM trips t2 WHERE t2.customer_id = 1);
-- ==========================================================
-- MODULE 10: WINDOW FUNCTIONS
-- ==========================================================

-- Q70. Assign row numbers to trips by booking date.

SELECT c.full_name AS "Customer Name", t.trip_id AS "Trip ID", t.booking_date AS "Booking Date",
       ROW_NUMBER() OVER (ORDER BY t.booking_date) AS "Row Number"
FROM trips t
JOIN customers c ON t.customer_id = c.customer_id;
-- Q71. Rank drivers by completed-trip fare earnings.

SELECT RANK() OVER (ORDER BY SUM(t.fare) DESC) AS "Driver Rank", d.driver_name AS "Driver Name", 
SUM(t.fare) AS "Total Completed Trip Fare"
FROM drivers d
JOIN trips t ON d.driver_id = t.driver_id
WHERE t.status = 'Completed'
GROUP BY d.driver_id, d.driver_name
ORDER BY "Driver Rank";
-- Q72. Show top three drivers by earnings using DENSE_RANK.

SELECT DENSE_RANK() OVER (ORDER BY SUM(t.fare) DESC) AS "Driver Rank", d.driver_name AS "Driver Name",
SUM(t.fare) AS "Total Completed Trip Fare"
FROM drivers d
JOIN trips t ON d.driver_id = t.driver_id
WHERE t.status = 'Completed'
GROUP BY d.driver_id, d.driver_name
HAVING DENSE_RANK() OVER (ORDER BY SUM(t.fare) DESC) <= 3
ORDER BY "Driver Rank";
-- Q73. Calculate running total of completed-trip fare by
--      booking date.

SELECT t.trip_id AS "Trip ID", t.booking_date AS "Booking Date", t.fare AS "Fare",
       ROUND(SUM(t.fare) OVER (ORDER BY t.booking_date, t.trip_id), 2) AS "Running Total Fare"
FROM trips AS t
WHERE t.status = 'Completed'
ORDER BY t.booking_date, t.trip_id;

-- Q74. Show previous trip fare for each customer.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       t.trip_id AS "Trip ID", t.booking_date AS "Booking Date", t.fare AS "Current Fare",
       LAG(t.fare) OVER (PARTITION BY t.customer_id ORDER BY t.booking_date, t.trip_id) AS "Previous Trip Fare"
FROM trips AS t
JOIN customers AS c ON t.customer_id = c.customer_id
ORDER BY c.customer_id, t.booking_date, t.trip_id;

-- Q75. Show next trip fare for each customer.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       t.trip_id AS "Trip ID", t.booking_date AS "Booking Date", t.fare AS "Current Fare",
       LEAD(t.fare) OVER (PARTITION BY t.customer_id ORDER BY t.booking_date, t.trip_id) AS "Next Trip Fare"
FROM trips AS t
JOIN customers AS c ON t.customer_id = c.customer_id
ORDER BY c.customer_id, t.booking_date, t.trip_id;

-- Q76. Divide drivers into four earnings groups.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       ROUND(COALESCE(SUM(t.fare), 0), 2) AS "Total Earnings",
       NTILE(4) OVER (ORDER BY COALESCE(SUM(t.fare), 0) DESC) AS "Earnings Group"
FROM drivers AS d
LEFT JOIN trips AS t ON d.driver_id = t.driver_id AND t.status = 'Completed'
GROUP BY d.driver_id, d.driver_name
ORDER BY `Earnings Group`, `Total Earnings` DESC;

-- Q77. Rank customers by number of trips booked.

SELECT RANK() OVER (ORDER BY COUNT(t.trip_id) DESC) AS "Customer Rank",
       c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       COUNT(t.trip_id) AS "Trips Booked"
FROM customers AS c
LEFT JOIN trips AS t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY `Customer Rank`, c.customer_id;

-- ==========================================================
-- MODULE 11: SUBQUERY + WINDOW FUNCTIONS
-- ==========================================================

-- Q78. Find top three highest-earning drivers in each city.

SELECT r.city AS "City", r.driver_id AS "Driver ID",
       r.driver_name AS "Driver Name", r.total_earnings AS "Total Earnings",
       r.city_rank AS "City Rank"
FROM (
    SELECT d.driver_id, d.driver_name, d.city,
           ROUND(COALESCE(SUM(t.fare), 0), 2) AS total_earnings,
           DENSE_RANK() OVER (PARTITION BY d.city ORDER BY COALESCE(SUM(t.fare), 0) DESC) AS city_rank
    FROM drivers AS d
    LEFT JOIN trips AS t ON d.driver_id = t.driver_id AND t.status = 'Completed'
    GROUP BY d.driver_id, d.driver_name, d.city
) AS r
WHERE r.city_rank <= 3
ORDER BY r.city, r.city_rank;

-- Q79. Find the second-highest distinct trip fare in each
--      pickup city.

SELECT c.city AS "Pickup City", c.fare AS "Second Highest Fare"
FROM (
    SELECT d.city, d.fare,
           DENSE_RANK() OVER (PARTITION BY d.city ORDER BY d.fare DESC) AS fare_rank
    FROM (
        SELECT DISTINCT l.city, t.fare
        FROM trips AS t
        JOIN locations AS l ON t.pickup_location_id = l.location_id
    ) AS d
) AS c
WHERE c.fare_rank = 2
ORDER BY c.city;

-- Q80. Find the latest trip for every customer.

SELECT l.customer_id AS "Customer ID", l.full_name AS "Customer Name",
       l.trip_id AS "Trip ID", l.booking_date AS "Booking Date",
       l.fare AS "Fare", l.status AS "Status"
FROM (
    SELECT c.customer_id, c.full_name, t.trip_id, t.booking_date, t.fare, t.status,
           ROW_NUMBER() OVER (PARTITION BY t.customer_id ORDER BY t.booking_date DESC, t.trip_id DESC) AS trip_rn
    FROM trips AS t
    JOIN customers AS c ON t.customer_id = c.customer_id
) AS l
WHERE l.trip_rn = 1
ORDER BY l.customer_id;

-- Q81. Find top two customers by trip count in each city.

SELECT r.city AS "City", r.customer_id AS "Customer ID",
       r.full_name AS "Customer Name", r.trip_count AS "Trip Count",
       r.city_rank AS "City Rank"
FROM (
    SELECT c.customer_id, c.full_name, c.city,
           COUNT(t.trip_id) AS trip_count,
           DENSE_RANK() OVER (PARTITION BY c.city ORDER BY COUNT(t.trip_id) DESC) AS city_rank
    FROM customers AS c
    LEFT JOIN trips AS t ON c.customer_id = t.customer_id
    GROUP BY c.customer_id, c.full_name, c.city
) AS r
WHERE r.city_rank <= 2
ORDER BY r.city, r.city_rank, r.customer_id;

-- Q82. Find drivers whose completed-trip earnings exceed
--      their own city's average driver earnings.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       d.city AS "City", d.total_earnings AS "Driver Earnings",
       ROUND(d.city_avg_earnings, 2) AS "City Average Earnings"
FROM (
    SELECT d.driver_id, d.driver_name, d.city,
           ROUND(COALESCE(SUM(t.fare), 0), 2) AS total_earnings,
           AVG(COALESCE(SUM(t.fare), 0)) OVER (PARTITION BY d.city) AS city_avg_earnings
    FROM drivers AS d
    LEFT JOIN trips AS t ON d.driver_id = t.driver_id AND t.status = 'Completed'
    GROUP BY d.driver_id, d.driver_name, d.city
) AS d
WHERE d.total_earnings > d.city_avg_earnings
ORDER BY d.city, d.total_earnings DESC;

-- ==========================================================
-- MODULE 12: CTE
-- ==========================================================

-- Q83. Use a CTE to calculate trips per customer.

WITH customer_trips AS (
    SELECT c.customer_id, c.full_name, COUNT(t.trip_id) AS trip_count
    FROM customers AS c
    LEFT JOIN trips AS t ON c.customer_id = t.customer_id
    GROUP BY c.customer_id, c.full_name
)
SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", c.trip_count AS "Total Trips"
FROM customer_trips AS c
ORDER BY c.trip_count DESC, c.customer_id;

-- Q84. Use a CTE to calculate city-wise completed-trip
--      revenue.

WITH city_revenue AS (
    SELECT l.city AS pickup_city, ROUND(SUM(t.fare), 2) AS total_revenue
    FROM trips AS t
    JOIN locations AS l ON t.pickup_location_id = l.location_id
    WHERE t.status = 'Completed'
    GROUP BY l.city
)
SELECT c.pickup_city AS "Pickup City", c.total_revenue AS "Completed Trip Revenue"
FROM city_revenue AS c
ORDER BY c.total_revenue DESC;

-- Q85. Use a CTE to find drivers earning more than â‚¹10,000.

WITH driver_earnings AS (
    SELECT d.driver_id, d.driver_name, ROUND(SUM(t.fare), 2) AS total_earnings
    FROM drivers AS d
    JOIN trips AS t ON d.driver_id = t.driver_id
    WHERE t.status = 'Completed'
    GROUP BY d.driver_id, d.driver_name
)
SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name", d.total_earnings AS "Total Earnings"
FROM driver_earnings AS d
WHERE d.total_earnings > 10000
ORDER BY d.total_earnings DESC;

-- Q86. Use multiple CTEs to calculate completed trips and
--      successful payments.

WITH completed_trips AS (
    SELECT COUNT(*) AS total_completed_trips, ROUND(SUM(t.fare), 2) AS total_completed_fare
    FROM trips AS t
    WHERE t.status = 'Completed'
),
successful_payments AS (
    SELECT COUNT(*) AS total_successful_payments, ROUND(SUM(p.amount), 2) AS total_collected_amount
    FROM payments AS p
    WHERE p.payment_status = 'Successful'
)
SELECT c.total_completed_trips AS "Completed Trips",
       c.total_completed_fare AS "Completed Trip Fare",
       s.total_successful_payments AS "Successful Payments",
       s.total_collected_amount AS "Collected Payment Amount"
FROM completed_trips AS c
CROSS JOIN successful_payments AS s;

-- Q87. Use a CTE with a window function to rank drivers
--      city-wise.

WITH driver_earnings AS (
    SELECT d.driver_id, d.driver_name, d.city,
           ROUND(COALESCE(SUM(t.fare), 0), 2) AS total_earnings
    FROM drivers AS d
    LEFT JOIN trips AS t ON d.driver_id = t.driver_id AND t.status = 'Completed'
    GROUP BY d.driver_id, d.driver_name, d.city
)
SELECT d.city AS "City", d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       d.total_earnings AS "Total Earnings",
       RANK() OVER (PARTITION BY d.city ORDER BY d.total_earnings DESC) AS "City Rank"
FROM driver_earnings AS d
ORDER BY d.city, `City Rank`;

-- Q88. Generate numbers from 1 to 10 using a recursive CTE.

WITH RECURSIVE numbers AS (
    SELECT 1 AS num
    UNION ALL
    SELECT n.num + 1 AS num
    FROM numbers AS n
    WHERE n.num < 10
)
SELECT n.num AS "Number"
FROM numbers AS n;

-- ==========================================================
-- PART 2: EXTENDED QUESTION BANK (Q89 - Q200)
-- ==========================================================

-- ==========================================================
-- MODULE 1 (EXTENDED): SELECT
-- ==========================================================

-- Q89. Display driver name, city and driver status for all
--      drivers.

SELECT d.driver_name AS "Driver Name", d.city AS "City", d.driver_status AS "Driver Status"
FROM drivers AS d;

-- Q90. Display vehicle type and vehicle number with the
--      aliases Type and Reg_No.

SELECT v.vehicle_type AS Type, v.vehicle_number AS Reg_No
FROM vehicles AS v;

-- Q91. Display trip ID, distance, fare and the fare per
--      kilometre with the alias Fare_Per_Km.

SELECT t.trip_id AS "Trip ID", t.distance AS "Distance", t.fare AS "Fare",
       ROUND(t.fare / t.distance, 2) AS Fare_Per_Km
FROM trips AS t;

-- Q92. Display the distinct payment modes available in the
--      payments table.

SELECT DISTINCT p.payment_mode AS "Payment Mode"
FROM payments AS p;

-- ==========================================================
-- MODULE 2 (EXTENDED): WHERE AND FILTERING
-- ==========================================================

-- Q93. Find drivers who are inactive.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name", d.city AS "City", d.driver_status AS "Driver Status"
FROM drivers AS d
WHERE d.driver_status = 'Inactive';

-- Q94. Find trips with distance between 10 and 20 km
--      inclusive.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.driver_id AS "Driver ID",
       t.distance AS "Distance", t.fare AS "Fare", t.status AS "Status"
FROM trips AS t
WHERE t.distance BETWEEN 10 AND 20;

-- Q95. Find customers who joined in 2025.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", c.city AS "City", c.join_date AS "Join Date"
FROM customers AS c
WHERE c.join_date BETWEEN '2025-01-01' AND '2025-12-31';

-- Q96. Find vehicles of type SUV or Sedan.

SELECT v.vehicle_id AS "Vehicle ID", v.driver_id AS "Driver ID",
       v.vehicle_type AS "Vehicle Type", v.vehicle_number AS "Vehicle Number"
FROM vehicles AS v
WHERE v.vehicle_type IN ('SUV', 'Sedan');

-- Q97. Find completed trips with fare above â‚¹600.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.driver_id AS "Driver ID",
       t.fare AS "Fare", t.status AS "Status"
FROM trips AS t
WHERE t.status = 'Completed' AND t.fare > 600;

-- Q98. Find customers who are not from Chennai or Pune.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", c.city AS "City"
FROM customers AS c
WHERE c.city NOT IN ('Chennai', 'Pune');

-- Q99. Find payments made by UPI or Wallet that were not
--      successful.

SELECT p.payment_id AS "Payment ID", p.trip_id AS "Trip ID", p.payment_mode AS "Payment Mode",
       p.payment_status AS "Payment Status", p.amount AS "Amount"
FROM payments AS p
WHERE p.payment_mode IN ('UPI', 'Wallet') AND p.payment_status != 'Successful';

-- Q100. Find drivers whose names end with the letter 'a'.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name", d.city AS "City"
FROM drivers AS d
WHERE d.driver_name LIKE '%a';

-- Q101. Find trips booked between 1 January 2026 and
--       31 March 2026 that were not completed.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.booking_date AS "Booking Date",
       t.fare AS "Fare", t.status AS "Status"
FROM trips AS t
WHERE t.booking_date BETWEEN '2026-01-01 00:00:00' AND '2026-03-31 23:59:59'
  AND t.status != 'Completed';

-- ==========================================================
-- MODULE 3 (EXTENDED): SQL COMMANDS
-- ==========================================================

-- Q102. Create a table named customer_feedback with
--       feedback_id, customer_id, comments and feedback_date.

CREATE TABLE customer_feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    comments VARCHAR(255),
    feedback_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    CONSTRAINT fk_feedback_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Q103. Display the structure of the payments table.

DESCRIBE payments;

-- Q104. Create a table named city_summary that stores each
--       customer city and the number of customers in it,
--       using the existing data.

CREATE TABLE city_summary AS
SELECT c.city AS city, COUNT(*) AS total_customers
FROM customers AS c
GROUP BY c.city;

-- Q105. Delete all rows from city_summary but keep the table
--       structure.

TRUNCATE TABLE city_summary;

-- Q106. Remove the city_summary table permanently.

DROP TABLE city_summary;

-- ==========================================================
-- MODULE 4 (EXTENDED): UPDATE AND ALTER
-- ==========================================================

-- Q107. Mark all drivers with less than 2 years' experience
--       as Inactive.

UPDATE drivers AS d
SET d.driver_status = 'Inactive'
WHERE d.experience < 2;

-- Q108. Reduce the fare of every pending trip by 10%.

UPDATE trips AS t
SET t.fare = ROUND(t.fare * 0.90, 2)
WHERE t.status = 'Pending';

-- Q109. Add a column is_premium to the vehicles table with a
--       default value of FALSE.

ALTER TABLE vehicles
ADD COLUMN is_premium BOOLEAN NOT NULL DEFAULT FALSE;

-- Q110. Set is_premium to TRUE for all SUV vehicles.

UPDATE vehicles AS v
SET v.is_premium = TRUE
WHERE v.vehicle_type = 'SUV';

-- Q111. Rename the column area in the locations table to
--       locality.

ALTER TABLE locations
RENAME COLUMN area TO locality;

-- Q112. Delete all payment records whose status is Failed.

DELETE FROM payments
WHERE payment_status = 'Failed';

-- ==========================================================
-- MODULE 5 (EXTENDED): AGGREGATE FUNCTIONS
-- ==========================================================

-- Q113. Count the drivers who are currently active.

SELECT COUNT(*) AS "Active Drivers"
FROM drivers AS d
WHERE d.driver_status = 'Active';

-- Q114. Find the number of distinct customers who have booked
--       at least one trip.

SELECT COUNT(DISTINCT t.customer_id) AS "Active Customers"
FROM trips AS t;

-- Q115. Find the number of refunded payments.

SELECT COUNT(*) AS "Refunded Payments"
FROM payments AS p
WHERE p.payment_status = 'Refunded';

-- Q116. Find the longest and shortest distance among
--       completed trips.

SELECT MAX(t.distance) AS "Longest Distance", MIN(t.distance) AS "Shortest Distance"
FROM trips AS t
WHERE t.status = 'Completed';

-- Q117. Find the average rating across all ratings.

SELECT ROUND(AVG(r.rating), 2) AS "Average Rating"
FROM ratings AS r;

-- Q118. Find the highest and lowest rating given.

SELECT MAX(r.rating) AS "Highest Rating", MIN(r.rating) AS "Lowest Rating"
FROM ratings AS r;

-- Q119. Find the total number of cancelled trips.

SELECT COUNT(*) AS "Cancelled Trips"
FROM trips AS t
WHERE t.status = 'Cancelled';

-- Q120. Find the average distance of trips with fare above
--       â‚¹500.

SELECT ROUND(AVG(t.distance), 2) AS "Average Distance"
FROM trips AS t
WHERE t.fare > 500;

-- Q121. Find the total fare of pending trips.

SELECT ROUND(SUM(t.fare), 2) AS "Total Pending Fare"
FROM trips AS t
WHERE t.status = 'Pending';

-- ==========================================================
-- MODULE 6 (EXTENDED): CASE AND GROUP BY
-- ==========================================================

-- Q122. Classify drivers by experience: below 5 years is
--       'Junior', 5 to 10 years is 'Intermediate', above 10
--       years is 'Senior'. Show driver name and level.

SELECT d.driver_name AS "Driver Name",
       CASE
           WHEN d.experience < 5 THEN 'Junior'
           WHEN d.experience BETWEEN 5 AND 10 THEN 'Intermediate'
           ELSE 'Senior'
       END AS "Experience Level"
FROM drivers AS d;

-- Q123. Classify payments: Successful is 'Collected', Failed
--       is 'Retry', Refunded is 'Returned'. Show payment ID,
--       status and category.

SELECT p.payment_id AS "Payment ID", p.payment_status AS "Payment Status",
       CASE
           WHEN p.payment_status = 'Successful' THEN 'Collected'
           WHEN p.payment_status = 'Failed' THEN 'Retry'
           WHEN p.payment_status = 'Refunded' THEN 'Returned'
           ELSE 'Other'
       END AS "Payment Category"
FROM payments AS p;

-- Q124. Count drivers by status in each city.

SELECT d.city AS "City", d.driver_status AS "Driver Status", COUNT(*) AS "Driver Count"
FROM drivers AS d
GROUP BY d.city, d.driver_status
ORDER BY d.city, d.driver_status;

-- Q125. Find the average fare for each trip status.

SELECT t.status AS "Trip Status", ROUND(AVG(t.fare), 2) AS "Average Fare"
FROM trips AS t
GROUP BY t.status;

-- Q126. Find the total completed-trip fare for each driver.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       ROUND(COALESCE(SUM(t.fare), 0), 2) AS "Total Completed Fare"
FROM drivers AS d
LEFT JOIN trips AS t ON d.driver_id = t.driver_id AND t.status = 'Completed'
GROUP BY d.driver_id, d.driver_name
ORDER BY `Total Completed Fare` DESC;

-- Q127. Count trips booked in each year.

SELECT YEAR(t.booking_date) AS "Booking Year", COUNT(*) AS "Trip Count"
FROM trips AS t
GROUP BY YEAR(t.booking_date)
ORDER BY `Booking Year`;

-- Q128. Find the number of successful payments for each
--       payment mode.

SELECT p.payment_mode AS "Payment Mode", COUNT(*) AS "Successful Payments"
FROM payments AS p
WHERE p.payment_status = 'Successful'
GROUP BY p.payment_mode
ORDER BY `Successful Payments` DESC;

-- Q129. Show payment modes whose total successful collection
--       is above â‚¹100,000.

SELECT p.payment_mode AS "Payment Mode", ROUND(SUM(p.amount), 2) AS "Total Collection"
FROM payments AS p
WHERE p.payment_status = 'Successful'
GROUP BY p.payment_mode
HAVING SUM(p.amount) > 100000
ORDER BY `Total Collection` DESC;

-- Q130. Show vehicle types whose average completed-trip fare
--       is above â‚¹400.

SELECT v.vehicle_type AS "Vehicle Type", ROUND(AVG(t.fare), 2) AS "Average Completed Fare"
FROM trips AS t
JOIN vehicles AS v ON t.driver_id = v.driver_id
WHERE t.status = 'Completed'
GROUP BY v.vehicle_type
HAVING AVG(t.fare) > 400
ORDER BY `Average Completed Fare` DESC;

-- Q131. Show customer cities whose average customer age is
--       above 40.

SELECT c.city AS "City", ROUND(AVG(c.age), 2) AS "Average Age"
FROM customers AS c
GROUP BY c.city
HAVING AVG(c.age) > 40
ORDER BY `Average Age` DESC;

-- Q132. For each driver city, display the number of completed
--       trips and the number of cancelled trips in separate
--       columns.

SELECT d.city AS "Driver City",
       SUM(CASE WHEN t.status = 'Completed' THEN 1 ELSE 0 END) AS "Completed Trips",
       SUM(CASE WHEN t.status = 'Cancelled' THEN 1 ELSE 0 END) AS "Cancelled Trips"
FROM drivers AS d
LEFT JOIN trips AS t ON d.driver_id = t.driver_id
GROUP BY d.city
ORDER BY d.city;

-- Q133. Count customers in each age group: 18 to 25, 26 to 40
--       and above 40.

SELECT CASE
           WHEN c.age BETWEEN 18 AND 25 THEN '18-25'
           WHEN c.age BETWEEN 26 AND 40 THEN '26-40'
           ELSE 'Above 40'
       END AS "Age Group",
       COUNT(*) AS "Customer Count"
FROM customers AS c
GROUP BY `Age Group`
ORDER BY `Age Group`;


-- ==========================================================
-- MODULE 7 (EXTENDED): CONSTRAINTS
-- ==========================================================

-- Q134. Create a table driver_documents with a primary key, a
--       NOT NULL document type and a foreign key to drivers.

CREATE TABLE driver_documents (
    document_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_id INT NOT NULL,
    document_type VARCHAR(50) NOT NULL,
    document_number VARCHAR(50) UNIQUE,
    CONSTRAINT fk_driver_docs_driver FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);

-- Q135. Create a table promo_codes where the code is unique
--       and discount_percent must be between 5 and 50.

CREATE TABLE promo_codes (
    promo_id INT PRIMARY KEY AUTO_INCREMENT,
    code VARCHAR(30) NOT NULL UNIQUE,
    discount_percent INT NOT NULL,
    CONSTRAINT chk_promo_discount CHECK (discount_percent BETWEEN 5 AND 50)
);

-- Q136. Create a table support_tickets with a default status
--       of 'Open' and a CHECK constraint that allows the
--       priority only as Low, Medium or High.

CREATE TABLE support_tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    priority VARCHAR(10) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Open',
    CONSTRAINT chk_ticket_priority CHECK (priority IN ('Low', 'Medium', 'High')),
    CONSTRAINT fk_ticket_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Q137. Add a constraint to the drivers table so that no two
--       drivers can have the same name in the same city.

ALTER TABLE drivers
ADD CONSTRAINT uq_driver_name_city UNIQUE (driver_name, city);

-- Q138. Try deleting a customer who already has trips and
--       note the error you get.

DELETE FROM customers
WHERE customer_id = 1; -- Fails with Error Code 1451: Cannot delete or update a parent row: a foreign key constraint fails (`ride_booking_db`.`trips`, CONSTRAINT `fk_trip_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)).

-- ==========================================================
-- MODULE 8 (EXTENDED): JOINS
-- ==========================================================

-- Q139. Display trip ID, customer name and the pickup area
--       for each trip.

SELECT t.trip_id AS "Trip ID", c.full_name AS "Customer Name", l.area AS "Pickup Area"
FROM trips AS t
JOIN customers AS c ON t.customer_id = c.customer_id
JOIN locations AS l ON t.pickup_location_id = l.location_id;

-- Q140. Display driver name, vehicle type and vehicle number
--       for active drivers only.

SELECT d.driver_name AS "Driver Name", v.vehicle_type AS "Vehicle Type", v.vehicle_number AS "Vehicle Number"
FROM drivers AS d
JOIN vehicles AS v ON d.driver_id = v.driver_id
WHERE d.driver_status = 'Active';

-- Q141. Display the customers who have given at least one
--       rating, along with the rating value.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       r.trip_id AS "Trip ID", r.rating AS "Rating"
FROM customers AS c
JOIN ratings AS r ON c.customer_id = r.customer_id;

-- Q142. Display all trips with their payment status,
--       including trips that have no payment record.

SELECT t.trip_id AS "Trip ID", t.fare AS "Fare", t.status AS "Trip Status",
       p.payment_status AS "Payment Status"
FROM trips AS t
LEFT JOIN payments AS p ON t.trip_id = p.trip_id;

-- Q143. Find the trips that have no payment record.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.driver_id AS "Driver ID",
       t.fare AS "Fare", t.status AS "Trip Status"
FROM trips AS t
LEFT JOIN payments AS p ON t.trip_id = p.trip_id
WHERE p.payment_id IS NULL;

-- Q144. Find the completed trips that have no rating.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.driver_id AS "Driver ID",
       t.booking_date AS "Booking Date", t.fare AS "Fare"
FROM trips AS t
LEFT JOIN ratings AS r ON t.trip_id = r.trip_id
WHERE t.status = 'Completed' AND r.rating_id IS NULL;

-- Q145. Display every driver with the number of trips they
--       handled, including drivers with none.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name", COUNT(t.trip_id) AS "Trips Handled"
FROM drivers AS d
LEFT JOIN trips AS t ON d.driver_id = t.driver_id
GROUP BY d.driver_id, d.driver_name
ORDER BY `Trips Handled` DESC, d.driver_id;

-- Q146. Display the trips where the customer's city and the
--       driver's city are the same.

SELECT t.trip_id AS "Trip ID", c.full_name AS "Customer Name", d.driver_name AS "Driver Name",
       c.city AS "Shared City", t.fare AS "Fare", t.status AS "Status"
FROM trips AS t
JOIN customers AS c ON t.customer_id = c.customer_id
JOIN drivers AS d ON t.driver_id = d.driver_id
WHERE c.city = d.city;

-- Q147. Display customer name, driver name and payment mode
--       for successful payments.

SELECT c.full_name AS "Customer Name", d.driver_name AS "Driver Name",
       p.payment_mode AS "Payment Mode", p.amount AS "Amount"
FROM payments AS p
JOIN trips AS t ON p.trip_id = t.trip_id
JOIN customers AS c ON t.customer_id = c.customer_id
JOIN drivers AS d ON t.driver_id = d.driver_id
WHERE p.payment_status = 'Successful';

-- Q148. Display the five most expensive completed trips with
--       customer and driver names.

SELECT t.trip_id AS "Trip ID", c.full_name AS "Customer Name", d.driver_name AS "Driver Name",
       t.fare AS "Fare", t.booking_date AS "Booking Date"
FROM trips AS t
JOIN customers AS c ON t.customer_id = c.customer_id
JOIN drivers AS d ON t.driver_id = d.driver_id
WHERE t.status = 'Completed'
ORDER BY t.fare DESC
LIMIT 5;

-- Q149. Display each vehicle type with the number of completed
--       trips handled by it.

SELECT v.vehicle_type AS "Vehicle Type", COUNT(t.trip_id) AS "Completed Trips"
FROM vehicles AS v
LEFT JOIN trips AS t ON v.driver_id = t.driver_id AND t.status = 'Completed'
GROUP BY v.vehicle_type
ORDER BY `Completed Trips` DESC;

-- Q150. Display the customers who have never given a rating.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", c.city AS "City"
FROM customers AS c
LEFT JOIN ratings AS r ON c.customer_id = r.customer_id
WHERE r.rating_id IS NULL;

-- ==========================================================
-- MODULE 9 (EXTENDED): SUBQUERIES
-- ==========================================================

-- Q151. Find the vehicles of drivers whose experience is above
--       10 years.

SELECT v.vehicle_id AS "Vehicle ID", v.driver_id AS "Driver ID",
       v.vehicle_type AS "Vehicle Type", v.vehicle_number AS "Vehicle Number"
FROM vehicles AS v
WHERE v.driver_id IN (
    SELECT d.driver_id
    FROM drivers AS d
    WHERE d.experience > 10
);

-- Q152. Find trips whose distance is above the average
--       distance.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.driver_id AS "Driver ID",
       t.distance AS "Distance", t.fare AS "Fare"
FROM trips AS t
WHERE t.distance > (SELECT AVG(tr.distance) FROM trips AS tr);

-- Q153. Find customers who are older than the average
--       customer age.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", c.age AS "Age", c.city AS "City"
FROM customers AS c
WHERE c.age > (SELECT AVG(cu.age) FROM customers AS cu);

-- Q154. Find the trip(s) with the highest fare.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.driver_id AS "Driver ID",
       t.fare AS "Fare", t.status AS "Status"
FROM trips AS t
WHERE t.fare = (SELECT MAX(tr.fare) FROM trips AS tr);

-- Q155. Find drivers who live in cities that have more than
--       six drivers.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name", d.city AS "City"
FROM drivers AS d
WHERE d.city IN (
    SELECT dr.city
    FROM drivers AS dr
    GROUP BY dr.city
    HAVING COUNT(*) > 6
);

-- Q156. Find customers who have given at least one rating
--       below 3.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", c.city AS "City"
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM ratings AS r
    WHERE r.customer_id = c.customer_id AND r.rating < 3
);

-- Q157. Find customers who have no payment record on any of
--       their trips.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", c.city AS "City"
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM trips AS t
    JOIN payments AS p ON t.trip_id = p.trip_id
    WHERE t.customer_id = c.customer_id
);

-- Q158. Find the second-highest fare among completed trips
--       without using LIMIT.

SELECT MAX(t.fare) AS "Second Highest Completed Fare"
FROM trips AS t
WHERE t.status = 'Completed'
  AND t.fare < (
      SELECT MAX(tr.fare)
      FROM trips AS tr
      WHERE tr.status = 'Completed'
  );

-- Q159. Find drivers whose average rating is above the overall
--       average rating.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       ROUND(AVG(r.rating), 2) AS "Average Rating"
FROM drivers AS d
JOIN ratings AS r ON d.driver_id = r.driver_id
GROUP BY d.driver_id, d.driver_name
HAVING AVG(r.rating) > (SELECT AVG(ra.rating) FROM ratings AS ra)
ORDER BY `Average Rating` DESC;

-- Q160. Find drivers who handled more trips than the average
--       number of trips per driver.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name", COUNT(t.trip_id) AS "Trip Count"
FROM drivers AS d
LEFT JOIN trips AS t ON d.driver_id = t.driver_id
GROUP BY d.driver_id, d.driver_name
HAVING COUNT(t.trip_id) > (
    SELECT AVG(s.trip_count)
    FROM (
        SELECT COUNT(tr.trip_id) AS trip_count
        FROM drivers AS dr
        LEFT JOIN trips AS tr ON dr.driver_id = tr.driver_id
        GROUP BY dr.driver_id
    ) AS s
)
ORDER BY `Trip Count` DESC;

-- Q161. Find customers whose total successful payments exceed
--       the average total successful payment per customer.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       ROUND(SUM(p.amount), 2) AS "Total Successful Payment"
FROM customers AS c
JOIN trips AS t ON c.customer_id = t.customer_id
JOIN payments AS p ON t.trip_id = p.trip_id
WHERE p.payment_status = 'Successful'
GROUP BY c.customer_id, c.full_name
HAVING SUM(p.amount) > (
    SELECT AVG(s.total_paid)
    FROM (
        SELECT SUM(pa.amount) AS total_paid
        FROM trips AS tr
        JOIN payments AS pa ON tr.trip_id = pa.trip_id
        WHERE pa.payment_status = 'Successful'
        GROUP BY tr.customer_id
    ) AS s
)
ORDER BY `Total Successful Payment` DESC;

-- Q162. Find trips whose fare is greater than every trip fare
--       booked by customer 1.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.driver_id AS "Driver ID",
       t.fare AS "Fare", t.status AS "Status"
FROM trips AS t
WHERE t.fare > ALL (
    SELECT tr.fare
    FROM trips AS tr
    WHERE tr.customer_id = 1
);

-- ==========================================================
-- MODULE 10 (EXTENDED): WINDOW FUNCTIONS
-- ==========================================================

-- Q163. Rank trips by fare within each trip status.

SELECT t.status AS "Trip Status", t.trip_id AS "Trip ID", t.fare AS "Fare",
       RANK() OVER (PARTITION BY t.status ORDER BY t.fare DESC) AS "Fare Rank"
FROM trips AS t
ORDER BY t.status, `Fare Rank`;

-- Q164. Number each customer's trips in the order they were
--       booked.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       t.trip_id AS "Trip ID", t.booking_date AS "Booking Date",
       ROW_NUMBER() OVER (PARTITION BY t.customer_id ORDER BY t.booking_date, t.trip_id) AS "Trip Number"
FROM trips AS t
JOIN customers AS c ON t.customer_id = c.customer_id
ORDER BY c.customer_id, `Trip Number`;

-- Q165. Show each trip's fare alongside the average fare of
--       its driver, without grouping the rows.

SELECT t.trip_id AS "Trip ID", d.driver_name AS "Driver Name", t.fare AS "Trip Fare",
       ROUND(AVG(t.fare) OVER (PARTITION BY t.driver_id), 2) AS "Driver Average Fare"
FROM trips AS t
JOIN drivers AS d ON t.driver_id = d.driver_id
ORDER BY t.driver_id, t.trip_id;

-- Q166. Show each trip's fare as a percentage of its driver's
--       total fare.

SELECT t.trip_id AS "Trip ID", d.driver_name AS "Driver Name", t.fare AS "Trip Fare",
       ROUND(SUM(t.fare) OVER (PARTITION BY t.driver_id), 2) AS "Driver Total Fare",
       ROUND((t.fare / SUM(t.fare) OVER (PARTITION BY t.driver_id)) * 100, 2) AS "Fare Percentage"
FROM trips AS t
JOIN drivers AS d ON t.driver_id = d.driver_id
ORDER BY t.driver_id, t.trip_id;

-- Q167. Show the cumulative fare for each driver in booking
--       date order.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       t.trip_id AS "Trip ID", t.booking_date AS "Booking Date", t.fare AS "Fare",
       ROUND(SUM(t.fare) OVER (PARTITION BY t.driver_id ORDER BY t.booking_date, t.trip_id), 2) AS "Cumulative Fare"
FROM trips AS t
JOIN drivers AS d ON t.driver_id = d.driver_id
ORDER BY d.driver_id, t.booking_date, t.trip_id;

-- Q168. For each driver, show the fare of the previous and the
--       next trip.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       t.trip_id AS "Trip ID", t.booking_date AS "Booking Date", t.fare AS "Current Fare",
       LAG(t.fare) OVER (PARTITION BY t.driver_id ORDER BY t.booking_date, t.trip_id) AS "Previous Trip Fare",
       LEAD(t.fare) OVER (PARTITION BY t.driver_id ORDER BY t.booking_date, t.trip_id) AS "Next Trip Fare"
FROM trips AS t
JOIN drivers AS d ON t.driver_id = d.driver_id
ORDER BY d.driver_id, t.booking_date, t.trip_id;

-- Q169. For each customer's trips, show the fare and the
--       change from their previous trip's fare.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       t.trip_id AS "Trip ID", t.booking_date AS "Booking Date", t.fare AS "Current Fare",
       ROUND(t.fare - LAG(t.fare) OVER (PARTITION BY t.customer_id ORDER BY t.booking_date, t.trip_id), 2) AS "Fare Change"
FROM trips AS t
JOIN customers AS c ON t.customer_id = c.customer_id
ORDER BY c.customer_id, t.booking_date, t.trip_id;

-- Q170. Divide all trips into five fare groups.

SELECT t.trip_id AS "Trip ID", t.fare AS "Fare",
       NTILE(5) OVER (ORDER BY t.fare DESC) AS "Fare Group"
FROM trips AS t
ORDER BY `Fare Group`, t.fare DESC;

-- Q171. Rank drivers by their average rating.

SELECT RANK() OVER (ORDER BY AVG(r.rating) DESC) AS "Driver Rank",
       d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       ROUND(AVG(r.rating), 2) AS "Average Rating"
FROM drivers AS d
JOIN ratings AS r ON d.driver_id = r.driver_id
GROUP BY d.driver_id, d.driver_name
ORDER BY `Driver Rank`, d.driver_id;

-- Q172. Rank customers within each city by the number of
--       trips booked.

SELECT c.city AS "City",
       RANK() OVER (PARTITION BY c.city ORDER BY COUNT(t.trip_id) DESC) AS "City Rank",
       c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       COUNT(t.trip_id) AS "Trips Booked"
FROM customers AS c
LEFT JOIN trips AS t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.full_name, c.city
ORDER BY c.city, `City Rank`, c.customer_id;

-- Q173. Show the cumulative number of completed trips by
--       booking date.

SELECT t.trip_id AS "Trip ID", t.booking_date AS "Booking Date",
       COUNT(*) OVER (ORDER BY t.booking_date, t.trip_id) AS "Cumulative Completed Trips"
FROM trips AS t
WHERE t.status = 'Completed'
ORDER BY t.booking_date, t.trip_id;

-- ==========================================================
-- MODULE 11 (EXTENDED): SUBQUERY + WINDOW FUNCTIONS
-- ==========================================================

-- Q174. Find the highest-fare trip for each pickup city.

SELECT r.pickup_city AS "Pickup City", r.trip_id AS "Trip ID",
       r.fare AS "Highest Fare", r.status AS "Status"
FROM (
    SELECT l.city AS pickup_city, t.trip_id, t.fare, t.status,
           RANK() OVER (PARTITION BY l.city ORDER BY t.fare DESC) AS fare_rank
    FROM trips AS t
    JOIN locations AS l ON t.pickup_location_id = l.location_id
) AS r
WHERE r.fare_rank = 1
ORDER BY r.pickup_city;

-- Q175. Find each customer's most expensive completed trip.

SELECT r.customer_id AS "Customer ID", r.full_name AS "Customer Name",
       r.trip_id AS "Trip ID", r.fare AS "Highest Completed Fare",
       r.booking_date AS "Booking Date"
FROM (
    SELECT c.customer_id, c.full_name, t.trip_id, t.fare, t.booking_date,
           RANK() OVER (PARTITION BY t.customer_id ORDER BY t.fare DESC) AS fare_rank
    FROM trips AS t
    JOIN customers AS c ON t.customer_id = c.customer_id
    WHERE t.status = 'Completed'
) AS r
WHERE r.fare_rank = 1
ORDER BY r.customer_id;

-- Q176. Find the top two drivers by average rating in each
--       city.

SELECT r.city AS "City", r.driver_id AS "Driver ID",
       r.driver_name AS "Driver Name", r.avg_rating AS "Average Rating",
       r.city_rank AS "City Rank"
FROM (
    SELECT d.driver_id, d.driver_name, d.city,
           ROUND(AVG(ra.rating), 2) AS avg_rating,
           DENSE_RANK() OVER (PARTITION BY d.city ORDER BY AVG(ra.rating) DESC) AS city_rank
    FROM drivers AS d
    JOIN ratings AS ra ON d.driver_id = ra.driver_id
    GROUP BY d.driver_id, d.driver_name, d.city
) AS r
WHERE r.city_rank <= 2
ORDER BY r.city, r.city_rank, r.driver_id;

-- Q177. Find the first trip ever booked by each customer.

SELECT f.customer_id AS "Customer ID", f.full_name AS "Customer Name",
       f.trip_id AS "Trip ID", f.booking_date AS "First Booking Date",
       f.fare AS "Fare", f.status AS "Status"
FROM (
    SELECT c.customer_id, c.full_name, t.trip_id, t.booking_date, t.fare, t.status,
           ROW_NUMBER() OVER (PARTITION BY t.customer_id ORDER BY t.booking_date ASC, t.trip_id ASC) AS trip_rn
    FROM trips AS t
    JOIN customers AS c ON t.customer_id = c.customer_id
) AS f
WHERE f.trip_rn = 1
ORDER BY f.customer_id;

-- Q178. Find the drivers ranked in the top five by number of
--       completed trips.

SELECT r.driver_rank AS "Driver Rank", r.driver_id AS "Driver ID",
       r.driver_name AS "Driver Name", r.completed_trips AS "Completed Trips"
FROM (
    SELECT d.driver_id, d.driver_name, COUNT(t.trip_id) AS completed_trips,
           DENSE_RANK() OVER (ORDER BY COUNT(t.trip_id) DESC) AS driver_rank
    FROM drivers AS d
    LEFT JOIN trips AS t ON d.driver_id = t.driver_id AND t.status = 'Completed'
    GROUP BY d.driver_id, d.driver_name
) AS r
WHERE r.driver_rank <= 5
ORDER BY r.driver_rank, r.driver_id;

-- Q179. Find the third-highest completed-trip fare for each
--       driver city.

SELECT c.city AS "Driver City", c.fare AS "Third Highest Completed Fare"
FROM (
    SELECT d.city, d.fare,
           DENSE_RANK() OVER (PARTITION BY d.city ORDER BY d.fare DESC) AS fare_rank
    FROM (
        SELECT DISTINCT dr.city, t.fare
        FROM trips AS t
        JOIN drivers AS dr ON t.driver_id = dr.driver_id
        WHERE t.status = 'Completed'
    ) AS d
) AS c
WHERE c.fare_rank = 3
ORDER BY c.city;

-- Q180. Find the customers whose latest trip was cancelled.

SELECT l.customer_id AS "Customer ID", l.full_name AS "Customer Name",
       l.trip_id AS "Latest Trip ID", l.booking_date AS "Booking Date",
       l.status AS "Status"
FROM (
    SELECT c.customer_id, c.full_name, t.trip_id, t.booking_date, t.status,
           ROW_NUMBER() OVER (PARTITION BY t.customer_id ORDER BY t.booking_date DESC, t.trip_id DESC) AS trip_rn
    FROM trips AS t
    JOIN customers AS c ON t.customer_id = c.customer_id
) AS l
WHERE l.trip_rn = 1 AND l.status = 'Cancelled'
ORDER BY l.customer_id;

-- Q181. Find the trip with the lowest fare for each vehicle
--       type.

SELECT r.vehicle_type AS "Vehicle Type", r.trip_id AS "Trip ID",
       r.fare AS "Lowest Fare", r.status AS "Status"
FROM (
    SELECT v.vehicle_type, t.trip_id, t.fare, t.status,
           RANK() OVER (PARTITION BY v.vehicle_type ORDER BY t.fare ASC) AS fare_rank
    FROM trips AS t
    JOIN vehicles AS v ON t.driver_id = v.driver_id
) AS r
WHERE r.fare_rank = 1
ORDER BY r.vehicle_type, r.trip_id;


-- ==========================================================
-- MODULE 12 (EXTENDED): CTE
-- ==========================================================

-- Q182. Use a CTE to calculate each driver's average rating
--       and list the drivers whose average is above 4.5.

WITH driver_ratings AS (
    SELECT d.driver_id, d.driver_name, ROUND(AVG(r.rating), 2) AS avg_rating
    FROM drivers AS d
    JOIN ratings AS r ON d.driver_id = r.driver_id
    GROUP BY d.driver_id, d.driver_name
)
SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name", d.avg_rating AS "Average Rating"
FROM driver_ratings AS d
WHERE d.avg_rating > 4.5
ORDER BY d.avg_rating DESC;

-- Q183. Use a CTE to find the total fare per customer and
--       display the customers above â‚¹5,000.

WITH customer_fares AS (
    SELECT c.customer_id, c.full_name, ROUND(SUM(t.fare), 2) AS total_fare
    FROM customers AS c
    JOIN trips AS t ON c.customer_id = t.customer_id
    GROUP BY c.customer_id, c.full_name
)
SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name", c.total_fare AS "Total Fare"
FROM customer_fares AS c
WHERE c.total_fare > 5000
ORDER BY c.total_fare DESC;

-- Q184. Use two CTEs, one for completed trips per driver and
--       one for cancelled trips per driver, and show each
--       driver's cancellation rate.

WITH completed_trips AS (
    SELECT t.driver_id, COUNT(*) AS completed_count
    FROM trips AS t
    WHERE t.status = 'Completed'
    GROUP BY t.driver_id
),
cancelled_trips AS (
    SELECT t.driver_id, COUNT(*) AS cancelled_count
    FROM trips AS t
    WHERE t.status = 'Cancelled'
    GROUP BY t.driver_id
)
SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       COALESCE(co.completed_count, 0) AS "Completed Trips",
       COALESCE(ca.cancelled_count, 0) AS "Cancelled Trips",
       ROUND(
           COALESCE(ca.cancelled_count, 0) * 100.0 /
           NULLIF((SELECT COUNT(*) FROM trips AS t WHERE t.driver_id = d.driver_id), 0),
       2) AS "Cancellation Rate (%)"
FROM drivers AS d
LEFT JOIN completed_trips AS co ON d.driver_id = co.driver_id
LEFT JOIN cancelled_trips AS ca ON d.driver_id = ca.driver_id
ORDER BY `Cancellation Rate (%)` DESC;

-- Q185. Use a CTE to find the month with the highest number
--       of completed trips.

WITH monthly_completed AS (
    SELECT DATE_FORMAT(t.booking_date, '%Y-%m') AS trip_month,
           COUNT(*) AS completed_trips
    FROM trips AS t
    WHERE t.status = 'Completed'
    GROUP BY DATE_FORMAT(t.booking_date, '%Y-%m')
)
SELECT m.trip_month AS "Month", m.completed_trips AS "Completed Trips"
FROM monthly_completed AS m
WHERE m.completed_trips = (SELECT MAX(mo.completed_trips) FROM monthly_completed AS mo);

-- Q186. Use a CTE with a window function to find the top
--       customer by total fare in each city.

WITH customer_city_totals AS (
    SELECT c.customer_id, c.full_name, c.city,
           ROUND(SUM(t.fare), 2) AS total_fare,
           RANK() OVER (PARTITION BY c.city ORDER BY SUM(t.fare) DESC) AS city_rank
    FROM customers AS c
    JOIN trips AS t ON c.customer_id = t.customer_id
    GROUP BY c.customer_id, c.full_name, c.city
)
SELECT c.city AS "City", c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       c.total_fare AS "Total Fare"
FROM customer_city_totals AS c
WHERE c.city_rank = 1
ORDER BY c.city;

-- Q187. Use a CTE to calculate the failed payment percentage
--       for each payment mode.

WITH payment_stats AS (
    SELECT p.payment_mode,
           COUNT(*) AS total_payments,
           SUM(CASE WHEN p.payment_status = 'Failed' THEN 1 ELSE 0 END) AS failed_payments
    FROM payments AS p
    GROUP BY p.payment_mode
)
SELECT p.payment_mode AS "Payment Mode",
       p.total_payments AS "Total Payments",
       p.failed_payments AS "Failed Payments",
       ROUND((p.failed_payments * 100.0) / p.total_payments, 2) AS "Failed Percentage (%)"
FROM payment_stats AS p
ORDER BY `Failed Percentage (%)` DESC;

-- Q188. Use a recursive CTE to generate the months 1 to 12 and
--       show the number of trips booked in each month,
--       including months with zero trips.

WITH RECURSIVE months AS (
    SELECT 1 AS month_num
    UNION ALL
    SELECT m.month_num + 1 AS month_num
    FROM months AS m
    WHERE m.month_num < 12
)
SELECT m.month_num AS "Month Number",
       COUNT(t.trip_id) AS "Trips Booked"
FROM months AS m
LEFT JOIN trips AS t ON MONTH(t.booking_date) = m.month_num
GROUP BY m.month_num
ORDER BY m.month_num;

-- Q189. Use a recursive CTE to generate the first seven days
--       of January 2026 and show the number of trips booked
--       on each day.

WITH RECURSIVE jan_days AS (
    SELECT DATE('2026-01-01') AS trip_date
    UNION ALL
    SELECT DATE_ADD(j.trip_date, INTERVAL 1 DAY) AS trip_date
    FROM jan_days AS j
    WHERE j.trip_date < DATE('2026-01-07')
)
SELECT j.trip_date AS "Date",
       COUNT(t.trip_id) AS "Trips Booked"
FROM jan_days AS j
LEFT JOIN trips AS t ON DATE(t.booking_date) = j.trip_date
GROUP BY j.trip_date
ORDER BY j.trip_date;

-- Q190. Use a CTE to calculate each driver's earnings and
--       their percentage contribution to their city's total
--       earnings.

WITH driver_earnings AS (
    SELECT d.driver_id, d.driver_name, d.city,
           ROUND(COALESCE(SUM(t.fare), 0), 2) AS total_earnings
    FROM drivers AS d
    LEFT JOIN trips AS t ON d.driver_id = t.driver_id AND t.status = 'Completed'
    GROUP BY d.driver_id, d.driver_name, d.city
)
SELECT d.city AS "City", d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       d.total_earnings AS "Driver Earnings",
       ROUND(
           d.total_earnings * 100.0 /
           NULLIF(SUM(d.total_earnings) OVER (PARTITION BY d.city), 0),
       2) AS "City Contribution (%)"
FROM driver_earnings AS d
ORDER BY d.city, `City Contribution (%)` DESC;

-- ==========================================================
-- MODULE 13: BUSINESS SCENARIOS (CAPSTONE)
-- ==========================================================

-- Q191. Driver performance report: driver name, city,
--       completed trips, total completed fare and average
--       rating.

WITH trips_summary AS (
    SELECT t.driver_id,
           COUNT(*) AS completed_trips,
           ROUND(SUM(t.fare), 2) AS total_completed_fare
    FROM trips AS t
    WHERE t.status = 'Completed'
    GROUP BY t.driver_id
),
ratings_summary AS (
    SELECT r.driver_id,
           ROUND(AVG(r.rating), 2) AS average_rating
    FROM ratings AS r
    GROUP BY r.driver_id
)
SELECT d.driver_name AS "Driver Name", d.city AS "City",
       COALESCE(t.completed_trips, 0) AS "Completed Trips",
       COALESCE(t.total_completed_fare, 0) AS "Total Completed Fare",
       r.average_rating AS "Average Rating"
FROM drivers AS d
LEFT JOIN trips_summary AS t ON d.driver_id = t.driver_id
LEFT JOIN ratings_summary AS r ON d.driver_id = r.driver_id
ORDER BY `Total Completed Fare` DESC, d.driver_id;

-- Q192. Customer loyalty report: customer name, number of
--       trips, total fare and a tier: above â‚¹5,000 is 'Gold',
--       â‚¹2,000 to â‚¹5,000 is 'Silver', below â‚¹2,000 is
--       'Bronze'.

SELECT c.full_name AS "Customer Name",
       COUNT(t.trip_id) AS "Number of Trips",
       ROUND(COALESCE(SUM(t.fare), 0), 2) AS "Total Fare",
       CASE
           WHEN COALESCE(SUM(t.fare), 0) > 5000 THEN 'Gold'
           WHEN COALESCE(SUM(t.fare), 0) BETWEEN 2000 AND 5000 THEN 'Silver'
           ELSE 'Bronze'
       END AS "Loyalty Tier"
FROM customers AS c
LEFT JOIN trips AS t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY `Total Fare` DESC, c.customer_id;

-- Q193. Find the drivers whose cancellation rate is above 20%.

SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name",
       COUNT(t.trip_id) AS "Total Trips",
       SUM(CASE WHEN t.status = 'Cancelled' THEN 1 ELSE 0 END) AS "Cancelled Trips",
       ROUND(SUM(CASE WHEN t.status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(t.trip_id), 2) AS "Cancellation Rate (%)"
FROM drivers AS d
JOIN trips AS t ON d.driver_id = t.driver_id
GROUP BY d.driver_id, d.driver_name
HAVING (SUM(CASE WHEN t.status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(t.trip_id)) > 20
ORDER BY `Cancellation Rate (%)` DESC;

-- Q194. For each pickup city, show the number of completed
--       trips, the total fare and the average rating of those
--       trips.

SELECT l.city AS "Pickup City",
       COUNT(t.trip_id) AS "Completed Trips",
       ROUND(SUM(t.fare), 2) AS "Total Fare",
       ROUND(AVG(r.rating), 2) AS "Average Rating"
FROM trips AS t
JOIN locations AS l ON t.pickup_location_id = l.location_id
LEFT JOIN ratings AS r ON t.trip_id = r.trip_id
WHERE t.status = 'Completed'
GROUP BY l.city
ORDER BY `Total Fare` DESC;

-- Q195. Find the drivers in the top earning quartile based on
--       completed-trip fare.

WITH driver_quartiles AS (
    SELECT d.driver_id, d.driver_name, d.city,
           ROUND(COALESCE(SUM(t.fare), 0), 2) AS total_completed_fare,
           NTILE(4) OVER (ORDER BY COALESCE(SUM(t.fare), 0) DESC) AS earning_quartile
    FROM drivers AS d
    LEFT JOIN trips AS t ON d.driver_id = t.driver_id AND t.status = 'Completed'
    GROUP BY d.driver_id, d.driver_name, d.city
)
SELECT d.driver_id AS "Driver ID", d.driver_name AS "Driver Name", d.city AS "City",
       d.total_completed_fare AS "Completed Trip Fare", d.earning_quartile AS "Quartile"
FROM driver_quartiles AS d
WHERE d.earning_quartile = 1
ORDER BY d.total_completed_fare DESC;

-- Q196. Find the customers who completed trips with at least
--       three different drivers.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       COUNT(DISTINCT t.driver_id) AS "Distinct Drivers"
FROM customers AS c
JOIN trips AS t ON c.customer_id = t.customer_id
WHERE t.status = 'Completed'
GROUP BY c.customer_id, c.full_name
HAVING COUNT(DISTINCT t.driver_id) >= 3
ORDER BY `Distinct Drivers` DESC, c.customer_id;

-- Q197. Revenue leakage: find the completed trips whose
--       payment is missing or not successful, and the total
--       fare at risk.

SELECT t.trip_id AS "Trip ID", t.customer_id AS "Customer ID", t.driver_id AS "Driver ID",
       t.fare AS "Trip Fare", COALESCE(p.payment_status, 'Missing') AS "Payment Status",
       ROUND(SUM(t.fare) OVER (), 2) AS "Total Fare At Risk"
FROM trips AS t
LEFT JOIN payments AS p ON t.trip_id = p.trip_id
WHERE t.status = 'Completed'
  AND (p.payment_id IS NULL OR p.payment_status != 'Successful')
ORDER BY t.trip_id;

-- Q198. Find the five busiest pickup areas by trip count with
--       the number of completed and cancelled trips for each.

SELECT l.city AS "City", l.area AS "Pickup Area",
       COUNT(t.trip_id) AS "Total Trips",
       SUM(CASE WHEN t.status = 'Completed' THEN 1 ELSE 0 END) AS "Completed Trips",
       SUM(CASE WHEN t.status = 'Cancelled' THEN 1 ELSE 0 END) AS "Cancelled Trips"
FROM locations AS l
JOIN trips AS t ON l.location_id = t.pickup_location_id
GROUP BY l.location_id, l.city, l.area
ORDER BY `Total Trips` DESC
LIMIT 5;

-- Q199. Find the vehicle type with the highest average rating
--       and the vehicle type with the highest average fare.

WITH vehicle_metrics AS (
    SELECT v.vehicle_type,
           ROUND(AVG(r.rating), 2) AS avg_rating,
           ROUND(AVG(t.fare), 2) AS avg_fare
    FROM vehicles AS v
    JOIN trips AS t ON v.driver_id = t.driver_id
    LEFT JOIN ratings AS r ON t.trip_id = r.trip_id
    GROUP BY v.vehicle_type
)
SELECT 'Highest Average Rating' AS "Metric", v.vehicle_type AS "Vehicle Type", v.avg_rating AS "Value"
FROM vehicle_metrics AS v
WHERE v.avg_rating = (SELECT MAX(ve.avg_rating) FROM vehicle_metrics AS ve)
UNION ALL
SELECT 'Highest Average Fare' AS "Metric", v.vehicle_type AS "Vehicle Type", v.avg_fare AS "Value"
FROM vehicle_metrics AS v
WHERE v.avg_fare = (SELECT MAX(ve.avg_fare) FROM vehicle_metrics AS ve);

-- Q200. Retention: find the customers whose first trip was in
--       2025 and who also booked trips in 2026.

SELECT c.customer_id AS "Customer ID", c.full_name AS "Customer Name",
       MIN(t.booking_date) AS "First Trip Date",
       SUM(CASE WHEN YEAR(t.booking_date) = 2026 THEN 1 ELSE 0 END) AS "Trips in 2026"
FROM customers AS c
JOIN trips AS t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.full_name
HAVING YEAR(MIN(t.booking_date)) = 2025
   AND SUM(CASE WHEN YEAR(t.booking_date) = 2026 THEN 1 ELSE 0 END) > 0
ORDER BY c.customer_id;
