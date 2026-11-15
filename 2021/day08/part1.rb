#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 8
  LEVEL = 1

  input = Utils.read_csv('day08-sample-input.txt', '|').map { |(left,right)| [left.strip.split(' '), right.strip.split(' ')] }
  sum = 0

  #cookie = Utils.get_cookie
  #Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
