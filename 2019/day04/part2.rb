#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def count_increasing_and_adjacent(array)
  from, to = array
  count = 0
  (from..to).each do |pw|
    digits = pw.digits
    increasing = true
    double = digits.tally.any? { |_, element| element == 2}
    digits.each_index do |i|
      next if i >= digits.size - 1
      a = digits[i]
      b = digits[i + 1]
      increasing = false if a < b
    end
    count += 1 if increasing && double
  end
  count
end

Utils.time {
  YEAR = 2019
  DAY = 4
  LEVEL = 2

  sum = count_increasing_and_adjacent(Utils.read_numbers('day04-input.txt', '-').first)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.490226764 secondes
