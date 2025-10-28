#!/usr/bin/env python
"""
NumPy Matrix Multiplication Script

This script demonstrates matrix multiplication using NumPy.
It creates two random matrices and performs matrix multiplication using the @ operator and numpy.matmul() function.
"""

import numpy as np

def main():
    print("NumPy Matrix Multiplication Demo")
    print("=" * 35)
    
    # Create two random matrices
    # Matrix A: 3x4
    matrix_a = np.random.rand(3, 4)
    print("Matrix A (3x4):")
    print(matrix_a)
    print()
    
    # Matrix B: 4x2
    matrix_b = np.random.rand(4, 2)
    print("Matrix B (4x2):")
    print(matrix_b)
    print()
    
    # Perform matrix multiplication using @ operator
    result1 = matrix_a @ matrix_b
    print("Result of A @ B (3x2):")
    print(result1)
    print()
    
    # Perform matrix multiplication using np.matmul()
    result2 = np.matmul(matrix_a, matrix_b)
    print("Result of np.matmul(A, B) (3x2):")
    print(result2)
    print()
    
    # Verify both methods produce the same result
    print("Both methods produce the same result:", np.allclose(result1, result2))
    print()
    
    # Additional example with integer matrices
    print("Integer Matrix Example:")
    print("-" * 20)
    int_matrix_a = np.array([[1, 2, 3], 
                             [4, 5, 6]])
    int_matrix_b = np.array([[7, 8], 
                             [9, 10], 
                             [11, 12]])
    
    print("Integer Matrix A (2x3):")
    print(int_matrix_a)
    print()
    
    print("Integer Matrix B (3x2):")
    print(int_matrix_b)
    print()
    
    int_result = int_matrix_a @ int_matrix_b
    print("Result of integer matrix multiplication (2x2):")
    print(int_result)

if __name__ == "__main__":
    main()