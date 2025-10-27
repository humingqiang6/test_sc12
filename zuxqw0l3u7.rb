#!/usr/bin/env ruby

# Ruby script to demonstrate using blocks to iterate through an array and print elements

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using each block:"
# Using each block to iterate and print elements
elements.each do |element|
  puts element
end

puts "\nUsing block with index:"
# Using each_with_index block to iterate and print elements with their index
elements.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing select block to filter elements:"
# Using select block to filter elements based on a condition
long_elements = elements.select { |element| element.length > 5 }
puts "Elements with length greater than 5:"
long_elements.each { |element| puts element }

puts "\nUsing map block to transform elements:"
# Using map block to transform elements
capitalized_elements = elements.map { |element| element.capitalize }
puts "Capitalized elements:"
capitalized_elements.each { |element| puts element }