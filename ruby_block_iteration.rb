# Ruby script to iterate through an array using blocks and print elements

# Define an array of elements
array = [1, 2, 3, 4, 5, "hello", "world", 10.5]

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nIterating through array using block with index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num ** 2 }
puts "Squared numbers: #{squared_numbers}"

puts "\nUsing select block to filter elements:"
string_elements = array.select { |item| item.is_a?(String) }
puts "String elements: #{string_elements}"