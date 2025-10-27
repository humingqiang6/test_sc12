#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a different syntax:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing select block to filter numbers:"
numbers = array.select { |element| element.is_a?(Numeric) }
puts "Numbers in the array: #{numbers}"

puts "\nUsing map block to transform elements:"
transformed = array.map { |element| element.is_a?(String) ? element.upcase : element }
puts "Transformed array: #{transformed}"