# Generate an array, sort it, and save it to a file with a random name

require "random"

# Create an array with random integers
array = Array(Int32).new
10.times { array << Random.rand(1..100) }

puts "Original array: #{array}"

# Sort the array
sorted_array = array.sort
puts "Sorted array: #{sorted_array}"

# Generate a random filename
random_filename = "sorted_array_#{Random.rand(UInt32)}.txt"

# Write the sorted array to the file
File.write(random_filename, sorted_array.join(", "))

puts "Sorted array saved to: #{random_filename}"