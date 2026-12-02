#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2026
  DAY = 2
  LEVEL = 1
  COLORS = "roygbv"
  
  input = Utils.read_lines("day02-input.txt").first.split('')
  current = 0
  sum = 0
  input.each do |color|
    target = COLORS.index(color)
    distance = (target - current) % 6
    distance = 6 if distance == 0
    sum += distance
    current = target
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000151825 secondes