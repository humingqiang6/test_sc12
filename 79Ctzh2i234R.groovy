// Groovy closure to manipulate collections
def collectionManipulator = { collection ->
    [
        // Filter even numbers
        filterEvens: { collection.findAll { it % 2 == 0 } },
        
        // Filter odd numbers
        filterOdds: { collection.findAll { it % 2 != 0 } },
        
        // Square each element
        squareAll: { collection.collect { it * it } },
        
        // Double each element
        doubleAll: { collection.collect { it * 2 } },
        
        // Sum all elements
        sum: { collection.sum() },
        
        // Get maximum value
        max: { collection.max() },
        
        // Get minimum value
        min: { collection.min() },
        
        // Transform to string representation
        toString: { collection.toString() }
    ]
}

// Example usage
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def manipulator = collectionManipulator(numbers)

println "Original collection: ${manipulator.toString()}"
println "Evens: ${manipulator.filterEvens()}"
println "Odds: ${manipulator.filterOdds()}"
println "Squared: ${manipulator.squareAll()}"
println "Doubled: ${manipulator.doubleAll()}"
println "Sum: ${manipulator.sum()}"
println "Max: ${manipulator.max()}"
println "Min: ${manipulator.min()}"

// Another example with strings
def words = ["hello", "world", "groovy", "closure", "collections"]
def stringManipulator = collectionManipulator(words.collect { it.size() }) // Convert to lengths

println "\nWord lengths: ${stringManipulator.toString()}"
println "Even lengths: ${stringManipulator.filterEvens()}"
println "Squared lengths: ${stringManipulator.squareAll()}"