#!/usr/bin/env ruby

# Ruby script to demonstrate using blocks to iterate through an array and print elements

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using each block to iterate through array:"
elements.each do |element|
  puts element
end

puts "\nUsing each block with a different approach:"
elements.each { |element| puts "Element: #{element}" }

# Using a range to demonstrate iteration
puts "\nIterating through a range:"
(1..5).each do |number|
  puts "Number: #{number}"
end

# Using map to transform elements
puts "\nUsing map to transform elements:"
capitalized = elements.map { |element| element.capitalize }
capitalized.each { |element| puts element }

# Using select to filter elements
puts "\nUsing select to filter elements with length > 5:"
long_elements = elements.select { |element| element.length > 5 }
long_elements.each { |element| puts element }