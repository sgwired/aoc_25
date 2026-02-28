# frozen_string_literal: true

require 'set'

# Parses a comma-separated string of ranges (e.g., "1-10,20-30")
# into an array of Ruby Range objects.
#
# @param input_string [String] The input string.
# @return [Array<Range>] An array of ranges.
def parse_ranges(input_string)
  input_string.strip.split(',').map do |range_str|
    start_str, end_str = range_str.split('-')
    start_str.to_i..end_str.to_i
  end
end

# Solves the Gift Shop problem by generating invalid IDs and checking
# if they fall within the given ranges. This is much more efficient
# than checking every number in every range.
#
# @param input_string [String] The string containing the ID ranges.
# @return [Integer] The sum of all unique invalid IDs found.
def solve(input_string)
  ranges = parse_ranges(input_string)
  return 0 if ranges.empty?

  # Find the maximum possible value across all ranges to set a boundary
  # for our number generation. We don't need to generate invalid IDs
  # larger than this.
  max_endpoint = ranges.map(&:last).max
  return 0 if max_endpoint.nil?

  found_invalid_ids = Set.new

  # Determine the upper limit for the number 'i' that we use to generate
  # the invalid IDs. An invalid ID is formed by repeating i.to_s.
  # If the largest number in our ranges has L digits, the generating
  # string 's' can have at most L/2 digits. So, 'i' can be at most 10^(L/2).
  max_len = max_endpoint.to_s.length
  # We use 'L/2 + 1' as a safe upper bound for the generator's length to handle all cases.
  max_generator_len = (max_len / 2) + 1
  max_generator = 10**max_generator_len

  # Start generating potential invalid numbers
  (1..max_generator).each do |i|
    s_i = i.to_s
    invalid_num = (s_i + s_i).to_i

    # Optimization: If we generate a number that is larger than our
    # max_endpoint, any subsequent number we generate will also be larger.
    # So we can stop early.
    break if invalid_num > max_endpoint

    # Now, check if this generated invalid number falls into any of our ranges.
    # A simple loop is sufficient here, as the number of ranges is small.
    ranges.each do |range|
      if range.cover?(invalid_num)
        found_invalid_ids.add(invalid_num)
        # Once found in one range, we can stop checking other ranges for this number.
        break
      end
    end
  end

  # Return the sum of the unique invalid IDs we found.
  found_invalid_ids.sum
end

# This block runs only when the script is executed directly
if $PROGRAM_NAME == __FILE__
  # Default to sample input, but allow for a command-line argument.
  file_path = ARGV.empty? ? 'sample_input.txt' : ARGV[0]
  
  unless File.exist?(file_path)
    puts "Error: File '#{file_path}' not found."
    exit 1
  end

  input_data = File.read(file_path)
  solution = solve(input_data)

  puts "The sum of all invalid product IDs is: #{solution}"
end
