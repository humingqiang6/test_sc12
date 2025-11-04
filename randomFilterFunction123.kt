fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.length > 3 } // фильтр: строки длиной больше 3 символов
}

fun main() {
    val strings = listOf("hi", "hello", "ok", "kotlin", "a", "code")
    val filtered = filterStrings(strings)
    println("Отфильтрованный список: $filtered")
}