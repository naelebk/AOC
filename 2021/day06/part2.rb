#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 6
  LEVEL = 2
  DAYS = 256

  input = Utils.read_int_list('day06-input.txt')
  counts = Array.new(9, 0)
  input.each { |timer| counts[timer] += 1 }
  DAYS.times do
    spawning = counts.shift
    counts[6] += spawning
    counts.push(spawning)
  end
  sum = counts.sum
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 8.0106e-05 secondes