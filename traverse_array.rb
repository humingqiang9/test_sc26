#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组元素："
array.each do |element|
  puts element
end

# 使用each_with_index块遍历数组并打印每个元素及其索引
puts "\n遍历数组元素及其索引："
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end

# 使用块遍历数组并执行一些操作
puts "\n遍历数组并执行操作："
array.select { |element| element.is_a?(Numeric) }.each do |element|
  puts "数字元素: #{element}, 平方: #{element**2}"
end