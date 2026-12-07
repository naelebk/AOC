#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 10
  LEVEL = 1

  input = Utils.read_numbers('day10-input.txt').sort
  one_step = input.each_cons(2).count { |(left,right)| right - left == 1} + 1
  three_step = input.each_cons(2).count { |(left,right)| right - left == 3} + 1
  sum = one_step * three_step
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 7.0266e-05 secondes