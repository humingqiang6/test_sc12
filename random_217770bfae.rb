#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

puts "Original array: #{array}"

puts "\nUsing .each block to iterate through elements:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .each_with_index block:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing block with .map to transform elements:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num ** 2 }
puts "Squared numbers from the array: #{squared_numbers}"

puts "\nUsing block with .select to filter elements:"
numbers = array.select { |item| item.is_a?(Numeric) }
puts "Only numbers from the array: #{numbers}"

puts "\nUsing block with .any? to check condition:"
has_string = array.any? { |item| item.is_a?(String) }
puts "Does the array contain any strings? #{has_string}"