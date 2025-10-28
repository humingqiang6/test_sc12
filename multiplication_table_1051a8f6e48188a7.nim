import math

# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  echo "Таблица умножения:"
  echo ""
  
  # Выводим заголовки столбцов
  stdout.write "   |"
  for i in 1..10:
    let numStr = $i
    let padded = (numStr & "   ")
    stdout.write(padded[0..min(3, padded.len-1)])
  echo ""
  
  # Разделитель
  stdout.write "---|"
  for i in 1..10:
    stdout.write "----"
  echo ""
  
  # Выводим строки таблицы
  for i in 1..10:
    let rowStr = $i
    let paddedRow = (rowStr & "  ")
    stdout.write(paddedRow[0..min(2, paddedRow.len-1)] & "|")
    for j in 1..10:
      let result = $((i * j))
      let paddedResult = (result & "   ")
      stdout.write(paddedResult[0..min(3, paddedResult.len-1)])
    echo ""

# Вызов процедуры
printMultiplicationTable()