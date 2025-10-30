#!/usr/bin/env julia

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function basic_stats(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
    println("Length: ", length(arr))
    println("Minimum: ", minimum(arr))
    println("Maximum: ", maximum(arr))
    println("Standard deviation: ", std(arr))
    println()
end

# Import Statistics package for mean and std functions
using Statistics

# Example arrays to demonstrate operations
arr1 = [1, 2, 3, 4, 5]
arr2 = [10.5, 20.3, 15.7, 8.9, 12.1]
arr3 = [-5, -2, 0, 3, 7]

println("Basic Array Operations in Julia")
println("="^30)

basic_stats(arr1)
basic_stats(arr2)
basic_stats(arr3)

# Demonstrating operations on user-defined array
println("Enter your own array (comma-separated values): ")
# For demonstration purposes, we'll use a hardcoded example
# In a real scenario, you could uncomment the next lines to read from stdin:
# user_input = readline()
# user_array = parse.(Float64, split(user_input, ","))

user_array = [2.5, 7.8, 1.2, 9.0, 4.3]
println("\nYour array: ", user_array)
println("Sum: ", calculate_sum(user_array))
println("Mean: ", calculate_mean(user_array))