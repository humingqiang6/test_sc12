# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate the mean of the array
mean_result = sum(arr) / length(arr)  # Manual calculation
println("Mean of array elements (manual): ", mean_result)

# Using built-in mean function (requires Statistics package)
using Statistics
mean_builtin = mean(arr)
println("Mean of array elements (built-in): ", mean_builtin)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create a 2D array and perform operations
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\n2D Array (Matrix):")
println(matrix)
println("Sum of 2D array: ", sum(matrix))
println("Mean of 2D array: ", mean(matrix))

# Perform operations along specific dimensions
println("Sum along columns (dimension 1): ", sum(matrix, dims=1))
println("Sum along rows (dimension 2): ", sum(matrix, dims=2))