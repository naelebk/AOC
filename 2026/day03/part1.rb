#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def count_squares(grid, char)
  height, width = Utils.get_size_of_grid(grid)
  count = 0
  height.times do |y|
    width.times do |x|
      next unless grid[y][x] == char
      (1...[height - y, width - x].min).each do |s|
        count += 1 if grid[y][x + s] == char && grid[y + s][x] == char && grid[y + s][x + s] == char
      end
    end
  end
  count
end

Utils.time {
  YEAR = 2026
  DAY = 3
  LEVEL = 1

  grid = Utils.read_matrix('day03-input.txt')
  sum = count_squares(grid, '#')
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.008289893 secondes