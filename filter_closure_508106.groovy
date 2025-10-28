#!/usr/bin/env groovy

// Классическое замыкание для фильтрации списка
def createFilter = { closure ->
    return { list ->
        list.findAll(closure)
    }
}

// Прямое замыкание для фильтрации
def filterClosure = { list, condition ->
    list.findAll(condition)
}

// Примеры использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Использование замыкания напрямую
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

// Создание специализированного фильтра через замыкание
def greaterThanFiveFilter = createFilter { it > 5 }
def filteredNumbers = greaterThanFiveFilter(numbers)
println "Числа больше 5: ${filteredNumbers}"

// Фильтрация строк
def words = ["Groovy", "Java", "Closure", "Filter", "Programming"]
def longWords = filterClosure(words) { it.length() > 6 }
println "Слова длиннее 6 символов: ${longWords}"

// Фильтрация по нескольким условиям
def startsWithG = filterClosure(words) { it.startsWith("G") }
println "Слова, начинающиеся на 'G': ${startsWithG}"

// Демонстрация каррирования замыкания
def curryFilter = filterClosure.curry(numbers)
def oddNumbers = curryFilter { it % 2 != 0 }
println "Нечетные числа: ${oddNumbers}"
