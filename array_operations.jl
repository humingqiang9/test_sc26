# Julia script for basic array operations
using Statistics

# Function to calculate sum of array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic operations
function calculate_min(arr)
    return minimum(arr)
end

function calculate_max(arr)
    return maximum(arr)
end

function calculate_std(arr)
    return std(arr)
end

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", sample_array)
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Min: ", calculate_min(sample_array))
println("Max: ", calculate_max(sample_array))
println("Standard Deviation: ", calculate_std(sample_array))

# Test with another array
another_array = [2.5, 4.7, 1.2, 8.9, 5.3]

println("\nAnother array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))
println("Min: ", calculate_min(another_array))
println("Max: ", calculate_max(another_array))
println("Standard Deviation: ", calculate_std(another_array))

# Create 2D array example
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\n2D Array (Matrix):")
display(matrix)
println("Sum of all elements: ", sum(matrix))
println("Mean of all elements: ", mean(matrix))