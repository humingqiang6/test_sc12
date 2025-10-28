#!/usr/bin/env groovy

/**
 * Замыкание для фильтрации списка по заданному условию
 * @param list - список элементов для фильтрации
 * @param predicate - замыкание-условие для фильтрации
 * @return отфильтрованный список
 */
def listFilter = { list, predicate ->
    list.findAll { item -> 
        predicate(item) 
    }
}

// Демонстрация использования замыкания
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
def colors = ["red", "green", "blue", "yellow", "purple", "orange"]

// Фильтрация четных чисел
def evenNumbers = listFilter(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

// Фильтрация чисел, больших 7
def bigNumbers = listFilter(numbers) { it > 7 }
println "Числа больше 7: ${bigNumbers}"

// Фильтрация строк с длиной больше 4 символов
def longColorNames = listFilter(colors) { it.size() > 4 }
println "Цвета с именем длиннее 4 символов: ${longColorNames}"

// Фильтрация строк, начинающихся на 'r'
def rColors = listFilter(colors) { it.startsWith('r') }
println "Цвета, начинающиеся на 'r': ${rColors}"

return listFilter
