# frozen_string_literal: true

def solve_part1(input)
  position = 50
  zero_count = 0

  input.each do |rotation_string|
    # Parse the rotation string using a regular expression
    match = rotation_string.match(/([LR])(\d+)/)
    direction = match[1]
    distance = match[2].to_i

    if direction == 'R'
      # Rotate right, handling the circular nature with modulo 100
      position = (position + distance) % 100
    elsif direction == 'L'
      # Rotate left, handling the circular nature with modulo 100
      position = (position - distance) % 100
    end

    # Check if the dial landed on 0 after this rotation
    zero_count += 1 if position == 0
  end

  zero_count
end

def solve_part2(input)
  position = 50
  zero_count = 0

  input.each do |rotation_string|
    match = rotation_string.match(/([LR])(\d+)/)
    direction = match[1]
    distance = match[2].to_i
    start_pos = position

    if direction == 'R'
      # Count how many times the 0/99 boundary is crossed in the positive direction
      crossings = (start_pos + distance).div(100) - start_pos.div(100)
      zero_count += crossings
      # Update position for the next rotation
      position = (start_pos + distance) % 100
    elsif direction == 'L'
      # Count how many times the 0/99 boundary is crossed in the negative direction
      # This formula correctly handles the ranges and boundaries
      crossings = (start_pos - 1).div(100) - (start_pos - distance - 1).div(100)
      zero_count += crossings
      # Update position for the next rotation
      position = (start_pos - distance) % 100
    end
  end

  zero_count
end

# Read input from a file named 'input.txt' in the same directory
def read_input(file_path = 'input.txt')
  File.readlines(file_path, chomp: true)
rescue Errno::ENOENT
  puts "Error: 'input.txt' not found. Please create it with your puzzle input."
  exit 1
end

if $PROGRAM_NAME == __FILE__
  input_data = read_input

  puts "Part 1 Solution: #{solve_part1(input_data)}"
  puts "Part 2 Solution: #{solve_part2(input_data)}"
end
