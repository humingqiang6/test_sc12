# Julia script for basic array operations
# This script demonstrates sum and mean operations on arrays

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate the mean of the array
mean_result = sum(arr) / length(arr)  # Manual calculation
println("Mean of array elements (manual): ", mean_result)

# Using built-in mean function
using Statistics
mean_builtin = mean(arr)
println("Mean of array elements (built-in): ", mean_builtin)

# Additional array operations
max_val = maximum(arr)
min_val = minimum(arr)
println("Maximum value: ", max_val)
println("Minimum value: ", min_val)

# Create a 2D array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("2D Array: ")
println(matrix)

# Sum of 2D array
matrix_sum = sum(matrix)
println("Sum of 2D array elements: ", matrix_sum)

# Mean of 2D array
matrix_mean = mean(matrix)
println("Mean of 2D array elements: ", matrix_mean)

# Element-wise operations
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Sum of squared elements
sum_squared = sum(squared_arr)
println("Sum of squared elements: ", sum_squared)