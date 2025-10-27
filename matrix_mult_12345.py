import numpy as np

def perform_matrix_multiplication():
    """
    This script demonstrates matrix multiplication using NumPy.
    It creates two random matrices and multiplies them.
    """
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)  # or equivalently: result = matrix_a @ matrix_b
    
    print("\nResult of matrix multiplication (A * B), shape:", result.shape)
    print(result)
    
    return matrix_a, matrix_b, result

if __name__ == "__main__":
    print("Performing matrix multiplication using NumPy...")
    perform_matrix_multiplication()