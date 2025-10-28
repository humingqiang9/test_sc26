proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n
  # Выводим заголовок таблицы
  stdout.write("    ")
  for j in 1..n:
    stdout.write(j, " ")
  echo ""
  
  # Выводим разделитель
  stdout.write("    ")
  for j in 1..n:
    stdout.write("--")
  echo ""
  
  # Выводим строки таблицы
  for i in 1..n:
    stdout.write(i, " | ")
    for j in 1..n:
      stdout.write((i * j).align(2), " ")
    echo ""

# Пример использования
printMultiplicationTable(10)