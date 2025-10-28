// Замыкание Groovy для фильтрации списка
// Это замыкание принимает список и условие (Closure), и возвращает отфильтрованный список
filterClosure = { list, condition -> 
    list.findAll(condition) 
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

def words = ["apple", "banana", "cherry", "date", "elderberry"]
def longWords = filterClosure(words) { it.length() > 5 }
println "Слова длинее 5 символов: ${longWords}"

def greaterThanFive = filterClosure(numbers) { it > 5 }
println "Числа больше 5: ${greaterThanFive}"

// Показываем, что замыкание может использоваться как функция высшего порядка
def filterGreaterThan = { threshold -> 
    { list -> filterClosure(list) { it > threshold } } 
}

def numbersGreaterThanSeven = filterGreaterThan(7)(numbers)
println "Числа больше 7: ${numbersGreaterThanSeven}"
