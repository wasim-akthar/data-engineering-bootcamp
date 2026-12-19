"""
=====================================================================
     PYTHON PROGRAMMING - OOP ASSIGNMENT / PRACTICE QUESTIONS
     Topics : Class & Object, Constructor, Inheritance,
              Polymorphism, Encapsulation, Abstraction,
              Method Overriding, Operator Overloading
     Total  : 70 Questions
=====================================================================

Name        : J. Wasim Akthar
Date        : 05/12/2026

Instructions:
  1. Write your code in the gap under each question.
  2. Run the code and paste the result in the Output section.
  3. Keep the answers inside this file so it can be submitted as is.
"""




######################################################################
#  1. CLASS AND OBJECT - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create a Student class with name, age and course. Create two
#     objects and display their details.
# ====================================================================

# ---- Write your answer below ----
class Student:
    def __init__(self, name, age, course):
        self.name = name
        self.age = age
        self.course = course

    def display(self):
        print(self.name, self.age, self.course)

student1 = Student("Aisha", 20, "Python")
student2 = Student("Rahul", 21, "Data Engineering")
student1.display()
student2.display()

# ---- Output ----
# Aisha 20 Python
# Rahul 21 Data Engineering



# ====================================================================
# Q2. Create an Employee class with employee ID, name and salary.
#     Display employee details.
# ====================================================================

# ---- Write your answer below ----
class Employee:
    def __init__(self, employee_id, name, salary):
        self.employee_id = employee_id
        self.name = name
        self.salary = salary

employee = Employee(101, "Wasim", 50000)
print(employee.employee_id, employee.name, employee.salary)

# ---- Output ----
# 101 Wasim 50000



# ====================================================================
# Q3. Create a Mobile class with brand, model and price. Create
#     three objects.
# ====================================================================

# ---- Write your answer below ----
class Mobile:
    def __init__(self, brand, model, price):
        self.brand = brand
        self.model = model
        self.price = price

mobile1 = Mobile("Samsung", "Galaxy S24", 65000)
mobile2 = Mobile("Apple", "iPhone 15", 80000)
mobile3 = Mobile("OnePlus", "Nord", 35000)
for mobile in (mobile1, mobile2, mobile3):
    print(mobile.brand, mobile.model, mobile.price)

# ---- Output ----
# Samsung Galaxy S24 65000
# Apple iPhone 15 80000
# OnePlus Nord 35000



# ====================================================================
# Q4. Create a Car class with brand, color and speed. Create an
#     object and display its properties.
# ====================================================================

# ---- Write your answer below ----
class Car:
    def __init__(self, brand, color, speed):
        self.brand = brand
        self.color = color
        self.speed = speed

car = Car("Toyota", "White", 180)
print(car.brand, car.color, car.speed)

# ---- Output ----
# Toyota White 180



# ====================================================================
# Q5. Create a BankAccount class with account holder name and
#     balance. Display account details.
# ====================================================================

# ---- Write your answer below ----
class BankAccount:
    def __init__(self, account_holder, balance):
        self.account_holder = account_holder
        self.balance = balance

account = BankAccount("Aisha", 25000)
print("Account Holder:", account.account_holder)
print("Balance:", account.balance)

# ---- Output ----
# Account Holder: Aisha
# Balance: 25000



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Create a Product class with product name, price and quantity.
#     Calculate the total price.
# ====================================================================

# ---- Write your answer below ----
class Product:
    def __init__(self, name, price, quantity):
        self.name = name
        self.price = price
        self.quantity = quantity

    def total_price(self):
        return self.price * self.quantity

product = Product("Laptop", 50000, 2)
print("Total price:", product.total_price())

# ---- Output ----
# Total price: 100000



# ====================================================================
# Q7. Create a Movie class with title, hero and rating. Create
#     multiple objects and display movie details.
# ====================================================================

# ---- Write your answer below ----
class Movie:
    def __init__(self, title, hero, rating):
        self.title = title
        self.hero = hero
        self.rating = rating

movies = [
    Movie("Leo", "Vijay", 8.2),
    Movie("Jawan", "Shah Rukh Khan", 8.5),
]
for movie in movies:
    print(movie.title, movie.hero, movie.rating)

# ---- Output ----
# Leo Vijay 8.2
# Jawan Shah Rukh Khan 8.5



# ====================================================================
# Q8. Create a ShoppingCart class with product name, price and
#     quantity. Calculate the final bill.
# ====================================================================

# ---- Write your answer below ----
class ShoppingCart:
    def __init__(self, product_name, price, quantity):
        self.product_name = product_name
        self.price = price
        self.quantity = quantity

    def final_bill(self):
        return self.price * self.quantity

cart = ShoppingCart("Mouse", 750, 3)
print("Final bill:", cart.final_bill())

# ---- Output ----
# Final bill: 2250



# ====================================================================
# Q9. Create a Library class with book name, author and
#     availability. Display available books.
# ====================================================================

# ---- Write your answer below ----
class Library:
    def __init__(self, book_name, author, availability):
        self.book_name = book_name
        self.author = author
        self.availability = availability

books = [
    Library("Python Basics", "John", True),
    Library("Data Science", "Smith", False),
]
for book in books:
    if book.availability:
        print(book.book_name, "-", book.author)

# ---- Output ----
# Python Basics - John



# ====================================================================
# Q10. Create a FitnessTracker class with steps, calories and
#     distance. Display daily activity.
# ====================================================================

# ---- Write your answer below ----
class FitnessTracker:
    def __init__(self, steps, calories, distance):
        self.steps = steps
        self.calories = calories
        self.distance = distance

    def display_activity(self):
        print("Steps:", self.steps)
        print("Calories:", self.calories)
        print("Distance:", self.distance, "km")

activity = FitnessTracker(8000, 350, 6)
activity.display_activity()

# ---- Output ----
# Steps: 8000
# Calories: 350
# Distance: 6 km




######################################################################
#  2. CONSTRUCTOR (__init__) - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create a Student class and initialize name and age using a
#     constructor.
# ====================================================================

# ---- Write your answer below ----
class Student:
    def __init__(self, name, age):
        self.name = name
        self.age = age

student = Student("Aisha", 20)
print(student.name, student.age)
# ---- Output ----
# Aisha 20



# ====================================================================
# Q2. Create an Employee class and initialize employee ID and
#     salary.
# ====================================================================

# ---- Write your answer below ----
class Employee:
    def __init__(self, employee_id, salary):
        self.employee_id = employee_id
        self.salary = salary

employee = Employee(101, 50000)
print(employee.employee_id, employee.salary)
# ---- Output ----
# 101 50000



# ====================================================================
# Q3. Create a Laptop class and initialize brand, RAM and price.
# ====================================================================

# ---- Write your answer below ----
class Laptop:
    def __init__(self, brand, ram, price):
        self.brand = brand
        self.ram = ram
        self.price = price

laptop = Laptop("Dell", "16 GB", 65000)
print(laptop.brand, laptop.ram, laptop.price)
# ---- Output ----
# Dell 16 GB 65000



# ====================================================================
# Q4. Create a BankAccount class and initialize account holder and
#     opening balance.
# ====================================================================

# ---- Write your answer below ----
class BankAccount:
    def __init__(self, account_holder, opening_balance):
        self.account_holder = account_holder
        self.opening_balance = opening_balance

account = BankAccount("Rahul", 10000)
print(account.account_holder, account.opening_balance)
# ---- Output ----
# Rahul 10000



# ====================================================================
# Q5. Create a Restaurant class and initialize restaurant name and
#     location.
# ====================================================================

# ---- Write your answer below ----
class Restaurant:
    def __init__(self, name, location):
        self.name = name
        self.location = location

restaurant = Restaurant("Spice Hub", "Chennai")
print(restaurant.name, restaurant.location)
# ---- Output ----
# Spice Hub Chennai



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Create a Product class and calculate the total price using
#     constructor values.
# ====================================================================

# ---- Write your answer below ----
class Product:
    def __init__(self, price, quantity):
        self.price = price
        self.quantity = quantity
        self.total_price = price * quantity

product = Product(500, 4)
print("Total price:", product.total_price)
# ---- Output ----
# Total price: 2000



# ====================================================================
# Q7. Create a Ticket class and initialize passenger name,
#     destination and ticket price.
# ====================================================================

# ---- Write your answer below ----
class Ticket:
    def __init__(self, passenger_name, destination, ticket_price):
        self.passenger_name = passenger_name
        self.destination = destination
        self.ticket_price = ticket_price

ticket = Ticket("Wasim", "Mumbai", 3500)
print(ticket.passenger_name, ticket.destination, ticket.ticket_price)
# ---- Output ----
# Wasim Mumbai 3500



# ====================================================================
# Q8. Create a Car class with a constructor that initializes brand,
#     fuel type and mileage.
# ====================================================================

# ---- Write your answer below ----
class Car:
    def __init__(self, brand, fuel_type, mileage):
        self.brand = brand
        self.fuel_type = fuel_type
        self.mileage = mileage

car = Car("Toyota", "Petrol", 18)
print(car.brand, car.fuel_type, car.mileage)
# ---- Output ----
# Toyota Petrol 18



# ====================================================================
# Q9. Create a Student class that accepts five subject marks through
#     a constructor and calculates the average.
# ====================================================================

# ---- Write your answer below ----
class Student:
    def __init__(self, mark1, mark2, mark3, mark4, mark5):
        self.marks = (mark1, mark2, mark3, mark4, mark5)
        self.average = sum(self.marks) / len(self.marks)

student = Student(80, 85, 90, 75, 95)
print("Average:", student.average)
# ---- Output ----
# Average: 85.0



# ====================================================================
# Q10. Create an Employee class with a constructor and a method to
#     calculate annual salary.
# ====================================================================

# ---- Write your answer below ----
class Employee:
    def __init__(self, name, monthly_salary):
        self.name = name
        self.monthly_salary = monthly_salary

    def annual_salary(self):
        return self.monthly_salary * 12

employee = Employee("Aisha", 40000)
print("Annual salary:", employee.annual_salary())
# ---- Output ----
# Annual salary: 480000




######################################################################
#  3. INHERITANCE - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create a parent class Animal with a method eat(). Inherit it
#     into Dog.
# ====================================================================

# ---- Write your answer below ----
class Animal:
    def eat(self):
        print("Animal is eating")

class Dog(Animal):
    pass

dog = Dog()
dog.eat()
# ---- Output ----
# Animal is eating



# ====================================================================
# Q2. Create a parent class Vehicle with a method start(). Inherit
#     it into Car.
# ====================================================================

# ---- Write your answer below ----
class Vehicle:
    def start(self):
        print("Vehicle started")

class Car(Vehicle):
    pass

car = Car()
car.start()
# ---- Output ----
# Vehicle started



# ====================================================================
# Q3. Create a parent class Person with name and age. Inherit it
#     into Employee.
# ====================================================================

# ---- Write your answer below ----
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

class Employee(Person):
    def display(self):
        print(self.name, self.age)

employee = Employee("Rahul", 25)
employee.display()
# ---- Output ----
# Rahul 25



# ====================================================================
# Q4. Create a parent class Device with a method power_on(). Inherit
#     it into Laptop.
# ====================================================================

# ---- Write your answer below ----
class Device:
    def power_on(self):
        print("Power on")

class Laptop(Device):
    pass

laptop = Laptop()
laptop.power_on()
# ---- Output ----
# Power on



# ====================================================================
# Q5. Create a parent class Bank with a method bank_name(). Inherit
#     it into Customer.
# ====================================================================

# ---- Write your answer below ----
class Bank:
    def bank_name(self):
        print("State Bank")

class Customer(Bank):
    pass

customer = Customer()
customer.bank_name()
# ---- Output ----
# State Bank



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Create a multilevel inheritance example: Person -> Employee ->
#     Manager.
# ====================================================================

# ---- Write your answer below ----
class Person:
    def __init__(self, name):
        self.name = name

class Employee(Person):
    def __init__(self, name, employee_id):
        super().__init__(name)
        self.employee_id = employee_id

class Manager(Employee):
    def display(self):
        print(self.name, self.employee_id)

manager = Manager("Aisha", 101)
manager.display()
# ---- Output ----
# Aisha 101



# ====================================================================
# Q7. Create a hierarchical inheritance example using Vehicle as the
#     parent and Car, Bike as child classes.
# ====================================================================

# ---- Write your answer below ----
class Vehicle:
    pass

class Car(Vehicle):
    def type_name(self):
        print("Car")

class Bike(Vehicle):
    def type_name(self):
        print("Bike")

Car().type_name()
Bike().type_name()
# ---- Output ----
# Car
# Bike



# ====================================================================
# Q8. Create multiple inheritance using Camera, MusicPlayer and
#     SmartPhone.
# ====================================================================

# ---- Write your answer below ----
class Camera:
    def take_photo(self):
        print("Taking photo")

class MusicPlayer:
    def play_music(self):
        print("Playing music")

class SmartPhone(Camera, MusicPlayer):
    pass

phone = SmartPhone()
phone.take_photo()
phone.play_music()
# ---- Output ----
# Taking photo
# Playing music



# ====================================================================
# Q9. Create a hybrid inheritance example using different employee
#     roles.
# ====================================================================

# ---- Write your answer below ----
class Employee:
    def work(self):
        print("Employee working")

class Developer(Employee):
    pass

class Tester(Employee):
    pass

class TeamLead(Developer, Tester):
    pass

TeamLead().work()
# ---- Output ----
# Employee working



# ====================================================================
# Q10. Create a Shape parent class and child classes Circle and
#     Rectangle to calculate area.
# ====================================================================

# ---- Write your answer below ----
class Shape:
    pass

class Circle(Shape):
    def __init__(self, radius):
        self.radius = radius

    def area(self):
        return 3.14 * self.radius * self.radius

class Rectangle(Shape):
    def __init__(self, length, width):
        self.length = length
        self.width = width

    def area(self):
        return self.length * self.width

print("Circle area:", Circle(7).area())
print("Rectangle area:", Rectangle(5, 4).area())
# ---- Output ----
# Circle area: 153.86
# Rectangle area: 20




######################################################################
#  4. POLYMORPHISM - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create two classes Dog and Cat with the same method sound(),
#     but different outputs.
# ====================================================================

# ---- Write your answer below ----
class Dog:
    def sound(self):
        print("Bark")

class Cat:
    def sound(self):
        print("Meow")

for animal in (Dog(), Cat()):
    animal.sound()
# ---- Output ----
# Bark
# Meow



# ====================================================================
# Q2. Create Bike and Car classes with the same method start().
# ====================================================================

# ---- Write your answer below ----
class Bike:
    def start(self):
        print("Bike started")

class Car:
    def start(self):
        print("Car started")

Bike().start()
Car().start()
# ---- Output ----
# Bike started
# Car started



# ====================================================================
# Q3. Create two classes CreditCard and UPI with a method payment().
# ====================================================================

# ---- Write your answer below ----
class CreditCard:
    def payment(self):
        print("Paid using credit card")

class UPI:
    def payment(self):
        print("Paid using UPI")

CreditCard().payment()
UPI().payment()
# ---- Output ----
# Paid using credit card
# Paid using UPI



# ====================================================================
# Q4. Create Instagram and YouTube classes with a method open_app().
# ====================================================================

# ---- Write your answer below ----
class Instagram:
    def open_app(self):
        print("Instagram opened")

class YouTube:
    def open_app(self):
        print("YouTube opened")

Instagram().open_app()
YouTube().open_app()
# ---- Output ----
# Instagram opened
# YouTube opened



# ====================================================================
# Q5. Create Teacher and Student classes with a method role().
# ====================================================================

# ---- Write your answer below ----
class Teacher:
    def role(self):
        print("Teacher")

class Student:
    def role(self):
        print("Student")

Teacher().role()
Student().role()
# ---- Output ----
# Teacher
# Student



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Create a Payment class hierarchy where different payment
#     methods implement their own pay() method.
# ====================================================================

# ---- Write your answer below ----
class Payment:
    def pay(self):
        pass

class Cash(Payment):
    def pay(self, amount):
        print("Cash payment:", amount)

class Card(Payment):
    def pay(self, amount):
        print("Card payment:", amount)

Cash().pay(500)
Card().pay(1000)
# ---- Output ----
# Cash payment: 500
# Card payment: 1000



# ====================================================================
# Q7. Create a Notification system with Email, SMS and WhatsApp
#     notification classes.
# ====================================================================

# ---- Write your answer below ----
class Email:
    def send(self):
        print("Email sent")

class SMS:
    def send(self):
        print("SMS sent")

class WhatsApp:
    def send(self):
        print("WhatsApp sent")

for notification in (Email(), SMS(), WhatsApp()):
    notification.send()
# ---- Output ----
# Email sent
# SMS sent
# WhatsApp sent



# ====================================================================
# Q8. Demonstrate method overriding using a parent class Employee
#     and child class Manager.
# ====================================================================

# ---- Write your answer below ----
class Employee:
    def work(self):
        print("Employee working")

class Manager(Employee):
    def work(self):
        print("Manager managing")

employee = Employee()
manager = Manager()
employee.work()
manager.work()
# ---- Output ----
# Employee working
# Manager managing



# ====================================================================
# Q9. Create a function that accepts different objects and calls
#     their calculate() method.
# ====================================================================

# ---- Write your answer below ----
class Square:
    def calculate(self):
        return 25

class Circle:
    def calculate(self):
        return 154

def print_result(obj):
    print(obj.calculate())

print_result(Square())
print_result(Circle())
# ---- Output ----
# 25
# 154



# ====================================================================
# Q10. Create a delivery system with different delivery types
#     implementing the same delivery_charge() method.
# ====================================================================

# ---- Write your answer below ----
class StandardDelivery:
    def delivery_charge(self):
        return 50

class ExpressDelivery:
    def delivery_charge(self):
        return 100

print(StandardDelivery().delivery_charge())
print(ExpressDelivery().delivery_charge())
# ---- Output ----
# 50
# 100




######################################################################
#  5. ENCAPSULATION - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create a BankAccount class with a private balance variable.
# ====================================================================

# ---- Write your answer below ----
class BankAccount:
    def __init__(self, balance):
        self.__balance = balance

    def get_balance(self):
        return self.__balance

account = BankAccount(10000)
print(account.get_balance())
# ---- Output ----
# 10000



# ====================================================================
# Q2. Create a Student class with a private mark variable and getter
#     method.
# ====================================================================

# ---- Write your answer below ----
class Student:
    def __init__(self, mark):
        self.__mark = mark

    def get_mark(self):
        return self.__mark

student = Student(85)
print(student.get_mark())
# ---- Output ----
# 85



# ====================================================================
# Q3. Create an Employee class with a private salary variable.
# ====================================================================

# ---- Write your answer below ----
class Employee:
    def __init__(self, salary):
        self.__salary = salary

employee = Employee(50000)
print(employee._Employee__salary)
# ---- Output ----
# 50000



# ====================================================================
# Q4. Create a Mobile class with a private password variable.
# ====================================================================

# ---- Write your answer below ----
class Mobile:
    def __init__(self, password):
        self.__password = password

    def check_password(self, password):
        return password == self.__password

mobile = Mobile("1234")
print(mobile.check_password("1234"))
# ---- Output ----
# True



# ====================================================================
# Q5. Create a Product class with a private price variable and
#     getter method.
# ====================================================================

# ---- Write your answer below ----
class Product:
    def __init__(self, price):
        self.__price = price

    def get_price(self):
        return self.__price

product = Product(750)
print(product.get_price())
# ---- Output ----
# 750



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Create a bank account with deposit and withdrawal methods. Do
#     not allow withdrawal beyond the available balance.
# ====================================================================

# ---- Write your answer below ----
class BankAccount:
    def __init__(self, balance):
        self.__balance = balance

    def deposit(self, amount):
        self.__balance += amount

    def withdraw(self, amount):
        if amount <= self.__balance:
            self.__balance -= amount
            print("Withdrawal successful")
        else:
            print("Insufficient balance")

account = BankAccount(5000)
account.withdraw(6000)
account.deposit(2000)
account.withdraw(3000)
# ---- Output ----
# Insufficient balance
# Withdrawal successful



# ====================================================================
# Q7. Create an ATM class with a private PIN. Allow access only when
#     the correct PIN is entered.
# ====================================================================

# ---- Write your answer below ----
class ATM:
    def __init__(self, pin):
        self.__pin = pin

    def access(self, entered_pin):
        if entered_pin == self.__pin:
            print("Access granted")
        else:
            print("Access denied")

atm = ATM(1234)
atm.access(1234)
atm.access(1111)
# ---- Output ----
# Access granted
# Access denied



# ====================================================================
# Q8. Create an employee salary system with getter and setter
#     methods. Do not allow negative salary.
# ====================================================================

# ---- Write your answer below ----
class Employee:
    def __init__(self, salary):
        self.__salary = salary

    def get_salary(self):
        return self.__salary

    def set_salary(self, salary):
        if salary >= 0:
            self.__salary = salary
            print("Salary updated")
        else:
            print("Negative salary not allowed")

employee = Employee(50000)
employee.set_salary(-1000)
employee.set_salary(55000)
print(employee.get_salary())
# ---- Output ----
# Negative salary not allowed
# Salary updated
# 55000



# ====================================================================
# Q9. Create a product inventory system with private stock quantity.
#     Prevent negative stock updates.
# ====================================================================

# ---- Write your answer below ----
class ProductInventory:
    def __init__(self, stock):
        self.__stock = stock

    def update_stock(self, quantity):
        if self.__stock + quantity >= 0:
            self.__stock += quantity
            print("Stock updated:", self.__stock)
        else:
            print("Negative stock not allowed")

inventory = ProductInventory(20)
inventory.update_stock(-25)
inventory.update_stock(10)
# ---- Output ----
# Negative stock not allowed
# Stock updated: 30



# ====================================================================
# Q10. Create a student result system with private marks and
#     validate marks between 0 and 100.
# ====================================================================

# ---- Write your answer below ----
class StudentResult:
    def __init__(self, marks):
        self.set_marks(marks)

    def set_marks(self, marks):
        if 0 <= marks <= 100:
            self.__marks = marks
        else:
            print("Marks must be between 0 and 100")

    def get_marks(self):
        return self.__marks

student = StudentResult(85)
student.set_marks(120)
print(student.get_marks())
# ---- Output ----
# Marks must be between 0 and 100
# 85




######################################################################
#  6. ABSTRACTION - PRACTICE QUESTIONS
######################################################################


# ---------------- Simple - 5 Questions ----------------


# ====================================================================
# Q1. Create an abstract class Vehicle with an abstract method
#     start(). Implement it in Car.
# ====================================================================

# ---- Write your answer below ----
from abc import ABC, abstractmethod

class Vehicle(ABC):
    @abstractmethod
    def start(self):
        pass

class Car(Vehicle):
    def start(self):
        print("Car started")

Car().start()
# ---- Output ----
# Car started



# ====================================================================
# Q2. Create an abstract class Animal with an abstract method
#     sound(). Implement it in Dog.
# ====================================================================

# ---- Write your answer below ----
class Animal(ABC):
    @abstractmethod
    def sound(self):
        pass

class Dog(Animal):
    def sound(self):
        print("Bark")

Dog().sound()
# ---- Output ----
# Bark



# ====================================================================
# Q3. Create an abstract class Payment with an abstract method
#     pay(). Implement it in UPI.
# ====================================================================

# ---- Write your answer below ----
class Payment(ABC):
    @abstractmethod
    def pay(self):
        pass

class UPI(Payment):
    def pay(self):
        print("Payment done using UPI")

UPI().pay()
# ---- Output ----
# Payment done using UPI



# ====================================================================
# Q4. Create an abstract class Shape with an abstract method area().
#     Implement it in Circle.
# ====================================================================

# ---- Write your answer below ----
class Shape(ABC):
    @abstractmethod
    def area(self):
        pass

class Circle(Shape):
    def __init__(self, radius):
        self.radius = radius

    def area(self):
        return 3.14 * self.radius * self.radius

print(Circle(5).area())
# ---- Output ----
# 78.5



# ====================================================================
# Q5. Create an abstract class Employee with an abstract method
#     calculate_salary().
# ====================================================================

# ---- Write your answer below ----
class Employee(ABC):
    @abstractmethod
    def calculate_salary(self):
        pass

class PermanentEmployee(Employee):
    def calculate_salary(self):
        return 50000

print(PermanentEmployee().calculate_salary())
# ---- Output ----
# 50000



# ---------------- Intermediate - 5 Questions ----------------


# ====================================================================
# Q6. Create an abstract class BankAccount with abstract methods
#     deposit() and withdraw(). Implement them in SavingsAccount.
# ====================================================================

# ---- Write your answer below ----
class BankAccount(ABC):
    @abstractmethod
    def deposit(self, amount):
        pass

    @abstractmethod
    def withdraw(self, amount):
        pass

class SavingsAccount(BankAccount):
    def __init__(self, balance):
        self.balance = balance

    def deposit(self, amount):
        self.balance += amount

    def withdraw(self, amount):
        self.balance -= amount

account = SavingsAccount(1000)
account.deposit(500)
account.withdraw(200)
print(account.balance)
# ---- Output ----
# 1300



# ====================================================================
# Q7. Create an abstract class Notification with an abstract method
#     send(). Implement it in Email and SMS classes.
# ====================================================================

# ---- Write your answer below ----
class Notification(ABC):
    @abstractmethod
    def send(self):
        pass

class Email(Notification):
    def send(self):
        print("Email sent")

class SMS(Notification):
    def send(self):
        print("SMS sent")

Email().send()
SMS().send()
# ---- Output ----
# Email sent
# SMS sent



# ====================================================================
# Q8. Create an abstract class DataPipeline with methods extract(),
#     transform() and load(). Implement them in a child class.
# ====================================================================

# ---- Write your answer below ----
class DataPipeline(ABC):
    @abstractmethod
    def extract(self):
        pass

    @abstractmethod
    def transform(self):
        pass

    @abstractmethod
    def load(self):
        pass

class ETLPipeline(DataPipeline):
    def extract(self):
        print("Data extracted")

    def transform(self):
        print("Data transformed")

    def load(self):
        print("Data loaded")

pipeline = ETLPipeline()
pipeline.extract()
pipeline.transform()
pipeline.load()
# ---- Output ----
# Data extracted
# Data transformed
# Data loaded



# ====================================================================
# Q9. Create an abstract class Report with an abstract method
#     generate_report(). Implement it in PDF and Excel report
#     classes.
# ====================================================================

# ---- Write your answer below ----
class Report(ABC):
    @abstractmethod
    def generate_report(self):
        pass

class PDFReport(Report):
    def generate_report(self):
        print("PDF report generated")

class ExcelReport(Report):
    def generate_report(self):
        print("Excel report generated")

PDFReport().generate_report()
ExcelReport().generate_report()
# ---- Output ----
# PDF report generated
# Excel report generated



# ====================================================================
# Q10. Create an abstract class Delivery with an abstract method
#     calculate_delivery_cost(). Implement it for different delivery
#     types.
# ====================================================================

# ---- Write your answer below ----
class Delivery(ABC):
    @abstractmethod
    def calculate_delivery_cost(self):
        pass

class StandardDelivery(Delivery):
    def calculate_delivery_cost(self):
        return 50

class ExpressDelivery(Delivery):
    def calculate_delivery_cost(self):
        return 100

print(StandardDelivery().calculate_delivery_cost())
print(ExpressDelivery().calculate_delivery_cost())
# ---- Output ----
# 50
# 100




######################################################################
#  7. METHOD OVERRIDING - PRACTICE QUESTIONS
######################################################################


# ====================================================================
# Q1. Create a parent class Animal with sound(). Override it in Dog.
# ====================================================================

# ---- Write your answer below ----
class Animal:
    def sound(self):
        print("Animal sound")

class Dog(Animal):
    def sound(self):
        print("Bark")

Dog().sound()
# ---- Output ----
# Bark



# ====================================================================
# Q2. Create a parent class Vehicle with speed(). Override it in
#     Bike.
# ====================================================================

# ---- Write your answer below ----
class Vehicle:
    def speed(self):
        print("Vehicle speed")

class Bike(Vehicle):
    def speed(self):
        print("Bike speed: 80 km/h")

Bike().speed()
# ---- Output ----
# Bike speed: 80 km/h



# ====================================================================
# Q3. Create a parent class Employee with work(). Override it in
#     Manager.
# ====================================================================

# ---- Write your answer below ----
class Employee:
    def work(self):
        print("Employee working")

class Manager(Employee):
    def work(self):
        print("Manager managing the team")

Manager().work()
# ---- Output ----
# Manager managing the team



# ====================================================================
# Q4. Create a parent class Payment with process_payment(). Override
#     it in UPI and Card.
# ====================================================================

# ---- Write your answer below ----
class Payment:
    def process_payment(self):
        print("Processing payment")

class UPI(Payment):
    def process_payment(self):
        print("UPI payment processed")

class Card(Payment):
    def process_payment(self):
        print("Card payment processed")

UPI().process_payment()
Card().process_payment()
# ---- Output ----
# UPI payment processed
# Card payment processed



# ====================================================================
# Q5. Create a parent class Notification with send(). Override it in
#     Email and SMS classes.
# ====================================================================

# ---- Write your answer below ----
class Notification:
    def send(self):
        print("Notification sent")

class Email(Notification):
    def send(self):
        print("Email sent")

class SMS(Notification):
    def send(self):
        print("SMS sent")

Email().send()
SMS().send()
# ---- Output ----
# Email sent
# SMS sent




######################################################################
#  8. OPERATOR OVERLOADING - PRACTICE QUESTIONS
######################################################################


# ====================================================================
# Q1. Create a Book class and overload the + operator to combine two
#     book prices.
# ====================================================================

# ---- Write your answer below ----
class Book:
    def __init__(self, price):
        self.price = price

    def __add__(self, other):
        return self.price + other.price

book1 = Book(300)
book2 = Book(450)
print("Combined price:", book1 + book2)
# ---- Output ----
# Combined price: 750



# ====================================================================
# Q2. Create a Product class and overload the + operator to add
#     product quantities.
# ====================================================================

# ---- Write your answer below ----
class Product:
    def __init__(self, quantity):
        self.quantity = quantity

    def __add__(self, other):
        return self.quantity + other.quantity

product1 = Product(10)
product2 = Product(15)
print("Total quantity:", product1 + product2)
# ---- Output ----
# Total quantity: 25



# ====================================================================
# Q3. Create a Distance class and overload the + operator to add two
#     distances.
# ====================================================================

# ---- Write your answer below ----
class Distance:
    def __init__(self, kilometers):
        self.kilometers = kilometers

    def __add__(self, other):
        return Distance(self.kilometers + other.kilometers)

distance1 = Distance(10)
distance2 = Distance(20)
distance3 = distance1 + distance2
print("Total distance:", distance3.kilometers)
# ---- Output ----
# Total distance: 30



# ====================================================================
# Q4. Create a Salary class and overload the > operator to compare
#     two employee salaries.
# ====================================================================

# ---- Write your answer below ----
class Salary:
    def __init__(self, amount):
        self.amount = amount

    def __gt__(self, other):
        return self.amount > other.amount

salary1 = Salary(50000)
salary2 = Salary(45000)
print(salary1 > salary2)
# ---- Output ----
# True



# ====================================================================
# Q5. Create a Student class and overload the == operator to compare
#     two students based on marks.
# ====================================================================

# ---- Write your answer below ----
class Student:
    def __init__(self, name, marks):
        self.name = name
        self.marks = marks

    def __eq__(self, other):
        return self.marks == other.marks

student1 = Student("Aisha", 85)
student2 = Student("Rahul", 85)
print(student1 == student2)
# ---- Output ----
# True

