#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def fold(dots, axis, value)
  dots.map do |x, y|
    if axis == "x" && x > value
      [2 * value - x, y]
    elsif axis == "y" && y > value
      [x, 2 * value - y]
    else
      [x, y]
    end
  end.to_set
end

Utils.time {
  YEAR = 2021
  DAY = 13
  LEVEL = 1

  dots, instructions = Utils.read_blocks("day13-input.txt")
  dots = Set.new(dots.map {|coord| coord.split(',').map(&:to_i) })
  instructions = instructions.map do |line|
    axis, val = line.split.last.split("=")
    [axis, val.to_i]
  end
  axis, value = instructions.first
  sum = fold(dots, axis, value).size
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.00163976 secondes