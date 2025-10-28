// Замыкание для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования замыкания
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
def greaterThanFive = filterClosure(numbers) { it > 5 }

println "Original list: $numbers"
println "Even numbers: $evenNumbers"
println "Numbers greater than 5: $greaterThanFive"

// Ещё один пример замыкания для фильтрации строк
def stringFilter = { stringList, stringCondition ->
    return stringList.findAll(stringCondition)
}

def words = ["apple", "banana", "cherry", "date", "elderberry"]
def longWords = stringFilter(words) { it.length > 5 }

println "Original words: $words"
println "Words with length > 5: $longWords"
