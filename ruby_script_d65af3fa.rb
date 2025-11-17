#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组:"
array.each do |element|
  puts element
end

puts "\n使用块的另一种方式遍历数组:"
# 也可以使用花括号形式的块
array.each { |item| puts "元素: #{item}" }