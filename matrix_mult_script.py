import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def perform_matrix_multiplication():
    """Perform matrix multiplication using NumPy"""
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)
    matrix_b = np.random.rand(4, 2)
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of A * B (3x2):")
    print(result)
    
    return matrix_a, matrix_b, result

def save_script_with_random_name():
    """Save this script with a randomly generated name"""
    # Generate the content of the script that performs matrix multiplication
    script_content = '''import numpy as np

# Create two random matrices
matrix_a = np.random.rand(3, 4)
matrix_b = np.random.rand(4, 2)

print("Matrix A (3x4):")
print(matrix_a)
print("\\nMatrix B (4x2):")
print(matrix_b)

# Perform matrix multiplication
result = np.dot(matrix_a, matrix_b)

print("\\nResult of A * B (3x2):")
print(result)
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Matrix multiplication script saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Performing matrix multiplication...")
    perform_matrix_multiplication()
    
    print("\\nGenerating a new script with random name...")
    save_script_with_random_name()