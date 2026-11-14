#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2022
  DAY = 17
  LEVEL = 2
  WIDTH = 7

  input = Utils.read_lines('day17-sample-input.txt').first.split('')
  sum = 0

  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
