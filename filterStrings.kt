fun filterStringsByLength(inputList: List<String>, minLength: Int): List<String> {
    return inputList.filter { it.length >= minLength }
}

// Пример использования
fun main() {
    val strings = listOf("hello", "hi", "kotlin", "code", "a")
    val filtered = filterStringsByLength(strings, 3)
    println(filtered) // Выведет: [hello, kotlin, code]
}