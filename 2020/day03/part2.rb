#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 3
  LEVEL = 2

  grid = Utils.read_matrix('day03-input.txt')
  height, width = Utils.get_size_of_grid(grid)
  sum = []
  [[1, 1], [3, 1], [5, 1], [7, 1], [1, 2]].each do |(right, down)|
    dy, dx = [0,0]
    current_sum = 0
    while dy + down < height
      dy += down
      dx = (dx + right) % width
      current_sum += 1 if grid[dy][dx] == '#'
    end
    sum << current_sum
  end
  sum = sum.reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000725769 secondes