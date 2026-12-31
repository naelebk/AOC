#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2019
  DAY = 1
  LEVEL = 1

  sum = Utils.read_numbers('day01-input.txt')
              .map { (_1 / 3) - 2 }
              .sum
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 4.0671e-05 secondes
