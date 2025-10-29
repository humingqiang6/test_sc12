#!/usr/bin/env ruby

# Ruby script demonstrating using blocks to iterate through an array and print elements
# File name: 1qHBf5GvatGL.rb (randomly generated)

# Define an array of various elements
fruits = ['apple', 'banana', 'cherry', 'date', 'elderberry', 'fig', 'grape']

puts "=== Using each block to iterate through array and print elements ==="
fruits.each do |fruit|
  puts fruit
end

puts "\n=== Using block with conditional logic ==="
fruits.each do |fruit|
  if fruit.length > 5
    puts "#{fruit} (long name)"
  else
    puts "#{fruit} (short name)"
  end
end

puts "\n=== Using other enumerable methods with blocks ==="

# Using map to transform
uppercase_fruits = fruits.map { |fruit| fruit.upcase }
puts "Uppercase fruits:"
uppercase_fruits.each { |fruit| puts "  #{fruit}" }

# Using select to filter
fruits_with_a = fruits.select { |fruit| fruit.include?('a') }
puts "\nFruits containing 'a':"
fruits_with_a.each { |fruit| puts "  #{fruit}" }

# Using reduce to combine elements
all_fruits = fruits.reduce('') { |acc, fruit| acc + fruit + ', ' }
puts "\nAll fruits combined: #{all_fruits.chomp(', ')}"