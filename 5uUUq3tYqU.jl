# 创建一个矩阵并进行转置操作

# 定义一个3x3的矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix'

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建另一个示例矩阵 (2x4)
matrix2 = [10 20 30 40;
           50 60 70 80]

println("\n第二个矩阵:")
display(matrix2)

println("\n第二个矩阵的转置:")
display(transpose(matrix2))

# 使用 ' 操作符进行转置
println("\n使用 ' 操作符进行转置:")
display(matrix2')