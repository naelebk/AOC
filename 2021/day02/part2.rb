#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 2
  LEVEL = 2

  input = Utils.read_csv('day02-input.txt', ' ').map do |array|
    left,right = array
    [left,right.to_i]
  end
  position = 0
  depth = 0
  aim = 0
  input.each do |(command, value)|
    case command
    when "forward"
      position += value
      depth += aim * value
    when "down"
      aim += value
    when "up"
      aim -= value
    end
  end
  sum = position * depth
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.663813668 secondes