#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 13
  LEVEL = 2

  depart, ids = Utils.read_lines('day13-input.txt')
  buses = ids.split(',')
          .each_with_index
          .reject { |el, _| el == 'x' }
          .map { |el, i| [el.to_i, i] }
  sum = 0
  step = 1
  buses.each do |bus, offset|
    sum+=step until (sum + offset)%bus==0
    step*=bus
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 7.8366e-05 secondes