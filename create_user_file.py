import random
import string
from datetime import datetime

# Определяем структуру пользователя (аналог Rust структуры)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр пользователя
user = User("Алексей", 30)

# Генерируем случайное имя файла
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
filename = f"user_data_{timestamp}_{random_string}.txt"

# Сохраняем данные пользователя в файл
with open(filename, 'w', encoding='utf-8') as file:
    file.write(f"Имя: {user.name}\n")
    file.write(f"Возраст: {user.age}\n")

print(f"Данные пользователя сохранены в файл: {filename}")
print(f"Структура: имя={user.name}, возраст={user.age}")