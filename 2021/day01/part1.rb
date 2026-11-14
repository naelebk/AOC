#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 1
  LEVEL = 1

  input = Utils.read_numbers('day01-input.txt')
  sum = input.each_cons(2).count do |a,b| a < b end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 1.025573854 secondes