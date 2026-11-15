#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 7
  LEVEL = 2

  input = Utils.read_int_list('day07-input.txt')
  min = Float::INFINITY
  (input.min..input.max).each do |position|
    current = input.sum do |crab|
      distance = (position - crab).abs
      distance * (distance + 1) / 2
    end
    min = current if current < min
  end
  puts min
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, min, cookie)
}
# Execution: 0.065209325 secondes