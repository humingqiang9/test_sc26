# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Выводим заголовок
  stdout.write("    ")
  for i in 1..size:
    stdout.write(i, "\t")
  echo ""
  
  # Разделитель
  stdout.write("    ")
  for i in 1..size:
    stdout.write("---\t")
  echo ""
  
  # Выводим строки таблицы
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write(i * j, "\t")
    echo ""

# Пример использования
printMultiplicationTable(10)