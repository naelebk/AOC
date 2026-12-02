#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 17
  LEVEL = 1

  input = Utils.read_lines('day17-input.txt').first.split(':')[1].split(',').map(&:strip)
  x, y = eval(input.join(', '))
  vy = y.to_a.min
  sum = (vy * (vy +1))/2
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.405108467 secondes