#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate and print elements
puts "Using each block:"
array.each do |element|
  puts element
end

puts "\nUsing map block:"
# Using map block to transform and print elements
doubled = array.map do |element|
  if element.is_a?(Numeric)
    element * 2
  else
    element.upcase if element.is_a?(String)
  end
end

# Print the transformed array
puts doubled

puts "\nUsing select block:"
# Using select block to filter elements
numbers = array.select do |element|
  element.is_a?(Numeric)
end

puts "Numbers in the array: #{numbers}"

puts "\nUsing custom block with yield:"
# Using a custom method with a block
def process_array(arr)
  arr.each do |element|
    yield(element) if block_given?
  end
end

process_array(array) do |item|
  puts "Processing: #{item}"
end