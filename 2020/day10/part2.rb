#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 10
  LEVEL = 2

  input = Utils.read_numbers('day10-input.txt').sort
  ways = Hash.new(0)
  ways[0] = 1
  input.each { |jolt| ways[jolt] = ways[jolt - 1] + ways[jolt - 2] + ways[jolt - 3] }
  sum = ways[input.last]
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 6.6335e-05 secondes