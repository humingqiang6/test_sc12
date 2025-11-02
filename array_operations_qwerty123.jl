# Julia script for basic array operations
using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value in array: ", array_max)

array_min = minimum(arr)
println("Minimum value in array: ", array_min)

# Calculate standard deviation
array_std = std(arr)
println("Standard deviation of array: ", array_std)

# Create another array and demonstrate element-wise operations
arr2 = [2, 4, 6, 8, 10]
println("\nSecond array: ", arr2)

# Element-wise addition
added = arr[1:length(arr2)] .+ arr2
println("Element-wise addition (first 5 elements): ", added)

# Element-wise multiplication
multiplied = arr[1:length(arr2)] .* arr2
println("Element-wise multiplication (first 5 elements): ", multiplied)

# Calculate mean without using built-in function
function calculate_mean(array)
    return sum(array) / length(array)
end

manual_mean = calculate_mean(arr)
println("\nMean calculated manually: ", manual_mean)