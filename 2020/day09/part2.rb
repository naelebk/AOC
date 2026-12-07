#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def contiguous_sum(numbers, needle)
  left = 0
  total = 0
  numbers.each_with_index do |number, right|
    total += number
    while total > needle
      total -= numbers[left]
      left += 1
    end
    return numbers[left..right].minmax.sum if total == needle && right > left
  end
  nil
end

Utils.time {
  YEAR = 2020
  DAY = 9
  LEVEL = 2

  invalid = 1124361034 # base on my input
  input = Utils.read_numbers('day09-input.txt')
  index = input.index(invalid)
  numbers = input[0...index]
  sum = contiguous_sum(numbers, invalid)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000215414 secondes