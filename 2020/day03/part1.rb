#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 3
  LEVEL = 1

  grid = Utils.read_matrix('day03-input.txt')
  dy, dx = [0,0]
  height, width = Utils.get_size_of_grid(grid)
  current_height = nil
  sum = 0
  until current_height == 0
    dy = (dy + 1) % height
    dx = (dx + 3) % width
    sum += 1 if grid[dy][dx] == '#'
    current_height = dy
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000672201 secondes