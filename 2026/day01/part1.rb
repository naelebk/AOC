#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2026
  DAY = 1
  LEVEL = 1

  input = Utils.read_numbers('day01-input.txt')
  sum = input.tally.max_by(3) { |_, count| count }.map(&:first).reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000485377 secondes
