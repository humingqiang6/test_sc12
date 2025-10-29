# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)

# Perform transpose operation
transposed_matrix = transpose(matrix)
# Alternative syntax: transposed_matrix = matrix'

println("\nTransposed matrix:")
display(transposed_matrix)

# Another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]
println("\nSecond example - Original matrix:")
display(matrix2)

transposed_matrix2 = matrix2'
println("\nSecond example - Transposed matrix:")
display(transposed_matrix2)