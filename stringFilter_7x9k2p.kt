/**
 * Filters a list of strings based on the provided predicate function.
 * @param strings The list of strings to filter
 * @param predicate A function that takes a string and returns true if it should be included in the result
 * @return A new list containing only the strings that match the predicate
 */
fun filterStringList(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    val result = mutableListOf<String>()
    for (str in strings) {
        if (predicate(str)) {
            result.add(str)
        }
    }
    return result
}

// Alternative implementation using the built-in filter function
fun filterStringsWithBuiltIn(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage
fun main() {
    val fruits = listOf("apple", "banana", "cherry", "date", "elderberry", "fig", "grape")
    
    // Filter strings with length greater than 4
    val longFruits = filterStringList(fruits) { it.length > 4 }
    println("Fruits with length > 4: $longFruits")
    
    // Filter strings starting with vowels
    val vowelFruits = filterStringList(fruits) { 
        val firstChar = it.lowercase()[0]
        firstChar == 'a' || firstChar == 'e' || firstChar == 'i' || firstChar == 'o' || firstChar == 'u'
    }
    println("Fruits starting with vowels: $vowelFruits")
    
    // Filter strings containing the letter 'a'
    val aFruits = filterStringList(fruits) { it.contains('a') }
    println("Fruits containing 'a': $aFruits")
}