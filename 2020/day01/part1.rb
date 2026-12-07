#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 1
  LEVEL = 1

  sum = Utils.read_numbers('day01-input.txt')
        .combination(2)
        .find {|a,b| a + b == 2020 }
        .reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.001967835 secondes
