#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def dots_to_grid(dots)
  width = dots.map(&:first).max + 1
  height = dots.map(&:last).max + 1
  grid = Array.new(height) { Array.new(width, ' ') }
  dots.each { |x, y| grid[y][x] = '#' }
  grid
end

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
  LEVEL = 2

  dots, instructions = Utils.read_blocks("day13-input.txt")
  dots = Set.new(dots.map {|coord| coord.split(',').map(&:to_i) })
  instructions = instructions.map do |line|
    axis, val = line.split.last.split("=")
    [axis, val.to_i]
  end
  
  letters = instructions.reduce(dots) { |d, (axis, v)| fold(d, axis, v) }
  Utils.print_grid(dots_to_grid(letters))
  # In my terminal I can see "UEFZCUCJ"
  sum = "UEFZCUCJ"
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.002993013 secondes