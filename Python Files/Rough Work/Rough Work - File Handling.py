import os

# File Write

write_file = open("students.txt", "w")
write_file.write("Name: Wasim Akthar")
write_file.write("\nAge: 26")
write_file.write("\nProfession: Data Engineer")
print("Data Written")
write_file.close()

# File Read

read_file = open("C:\Data Engineering Course\data-engineering-bootcamp\Python Files\Rough Work\Rough Work - File Handling.py", 'r')
read_file_data = read_file.read()
print(read_file_data)

with open("de.txt", "w") as file:
  file.write("This is a DE file")
with open("de.txt", "r") as file:
  print(file.read())


with open("csv_file.csv", "w+") as csv_file:
  csv_file.write("name,age,profession")
  csv_file.write("\nwasim,15,doctor")
  csv_file.write("\nakthar,35,lawyer")
  csv_file.write("\njuno,29,hiker")
  print(csv_file.seek(10))
  print(csv_file.read())
  print(csv_file.tell())
os.remove("csv_file.csv")


from Modules.calculator import Calculator
calc = Calculator()
print(calc.add(10, 5))
print(calc.subtract(10, 5))
print(calc.multiply(10, 5))
print(calc.divide(10, 5))
print(calc.mod(10, 5))
print(calc.power(10, 5))