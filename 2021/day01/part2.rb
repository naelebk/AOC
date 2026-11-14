#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 1
  LEVEL = 2

  input = Utils.read_numbers('day01-input.txt')
  current = nil
  last = input[0] + input[1] + input[2]
  sum = input.each_cons(3).count do |a,b,c|
    current = a + b + c
    cond = current > last
    last = current
    cond == true
  end

  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.739791718 secondes
