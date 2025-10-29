# Basic Array Operations in Julia

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate mean
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Other useful operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Using a different array for demonstration
arr2 = [2.5, 3.7, 1.2, 8.9, 5.4]
println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Function to calculate sum and mean for any array
function calculate_sum_and_mean(input_array)
    return sum(input_array), mean(input_array)
end

# Test the function
s, m = calculate_sum_and_mean([10, 20, 30])
println("\nFunction test - Array [10, 20, 30]:")
println("Sum: ", s)
println("Mean: ", m)