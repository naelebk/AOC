#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 7
  LEVEL = 1

  input = Utils.read_int_list('day07-input.txt')
  min = Float::INFINITY
  input.each do |number|
    current = 0
    input.each do |num|
      current += (number - num).abs
    end
    min = current if current < min
  end
  puts min
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, min, cookie)
}
# Execution: 0.027878265 secondes