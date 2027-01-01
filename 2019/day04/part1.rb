#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def count_increasing_and_adjacent(array)
  from, to = array
  count = 0
  (from..to).each do |pw|
    digits = pw.digits
    increasing = true
    adjacent = false
    digits.each_cons(2).each do |a, b|
      increasing = false if a < b
      adjacent = true if a == b
    end
    count += 1 if increasing && adjacent
  end
  count
end

Utils.time {
  YEAR = 2019
  DAY = 4
  LEVEL = 1

  sum = count_increasing_and_adjacent(Utils.read_numbers('day04-input.txt', '-').first)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.465526764 secondes
