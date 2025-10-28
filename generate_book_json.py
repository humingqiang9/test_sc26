#!/usr/bin/env python3
import json
import random
import string

# Данные о книге
book_data = {
    'title': 'The Art of Programming',
    'author': 'John Doe',
    'year': 2023,
    'genre': 'Computer Science',
    'isbn': '978-3-16-148410-0'
}

# Генерация случайного имени файла
filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'

# Сохранение данных в JSON-файл
with open(filename, 'w') as f:
    json.dump(book_data, f, indent=2)

print(f"JSON-файл с данными о книге создан: {filename}")