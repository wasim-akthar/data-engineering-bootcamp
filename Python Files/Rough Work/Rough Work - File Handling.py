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
