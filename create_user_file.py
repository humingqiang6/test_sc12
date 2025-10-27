import json
import random
import string

# Определение структуры, аналогичной Rust-структуре User
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра структуры
user = User("John Doe", 30)

# Генерация случайного имени файла
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"/workspace/{random_string}.json"

# Сохранение данных в файл в формате JSON
with open(filename, 'w') as file:
    json.dump({"name": user.name, "age": user.age}, file)

print(f"User data saved to file: {filename}")
print(f"User: name='{user.name}', age={user.age}")