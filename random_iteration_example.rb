#!/usr/bin/env ruby

# Ruby script demonstrating using blocks to iterate through an array and print elements
# This file has a random name as requested

# Create an array of sample elements
sample_array = ['red', 'green', 'blue', 'yellow', 'purple', 'orange']

puts "Iterating through the array using a block:"
sample_array.each do |item|
  puts item
end

puts "\nUsing a block with index:"
sample_array.each_with_index do |item, index|
  puts "#{index + 1}. #{item}"
end

puts "\nUsing different iteration methods with blocks:"

# Using map to transform
squares = (1..5).map { |num| num ** 2 }
puts "Squares: #{squares.join(', ')}"

# Using select to filter
even_numbers = (1..10).select { |num| num.even? }
puts "Even numbers: #{even_numbers.join(', ')}"

# Using reject to filter out
odd_numbers = (1..10).reject { |num| num.even? }
puts "Odd numbers: #{odd_numbers.join(', ')}"