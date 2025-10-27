# Процедура для вывода таблицы умножения в Nim

proc printMultiplicationTable(size: int = 10) =
  ## Печатает таблицу умножения размером size x size
  # Печатаем заголовок
  stdout.write("    ")
  for j in 1..size:
    stdout.write(j, "\t")
  echo ""
  
  # Печатаем разделитель
  stdout.write("    ")
  for j in 1..size:
    stdout.write("---\t")
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write(i * j, "\t")
    echo ""

# Пример использования
printMultiplicationTable(10)