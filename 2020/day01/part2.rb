#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 1
  LEVEL = 2

  sum = Utils.read_numbers('day01-input.txt')
        .combination(3)
        .find {|a,b,c| a + b + c == 2020 }
        .reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.027763503 secondes
