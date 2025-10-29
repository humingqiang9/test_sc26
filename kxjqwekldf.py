import numpy as np

def matrix_multiplication_demo():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("NumPy Matrix Multiplication Demo")
    print("="*35)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication using @ operator
    result = matrix_a @ matrix_b
    print("\nResult of A @ B:")
    print(result)
    
    # Alternative method using np.dot()
    result_dot = np.dot(matrix_a, matrix_b)
    print("\nResult using np.dot():")
    print(result_dot)
    
    # Verify both methods give the same result
    print(f"\nBoth methods give same result: {np.array_equal(result, result_dot)}")
    
    # Generate random matrices of specific sizes
    print("\n" + "="*35)
    print("Random Matrix Multiplication Example:")
    
    # Random 3x4 matrix
    random_a = np.random.rand(3, 4)
    # Random 4x2 matrix
    random_b = np.random.rand(4, 2)
    
    random_result = random_a @ random_b
    
    print(f"Matrix A shape: {random_a.shape}")
    print(f"Matrix B shape: {random_b.shape}")
    print(f"Result shape: {random_result.shape}")
    
    print("\nRandom Matrix A:")
    print(random_a)
    print("\nRandom Matrix B:")
    print(random_b)
    print("\nResult of multiplication:")
    print(random_result)

if __name__ == "__main__":
    matrix_multiplication_demo()