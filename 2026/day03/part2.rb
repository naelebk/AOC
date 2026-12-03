#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def count_squares(grid, char)
  height, width = Utils.get_size_of_grid(grid)
  count = 0
  height.times do |y|
    width.times do |x|
      next unless grid[y][x] == char
      (1..[width - 1 - x, height - 1 - y].min).each do |dx|
        (0..[x, height - 1 - y - dx].min).each do |dy|
          if grid[y + dy][x + dx] == char && grid[y + dy + dx][x + dx - dy] == char && grid[y + dx][x - dy] == char
            count += 1
          end
        end
      end
    end
  end
  count
end

Utils.time {
  YEAR = 2026
  DAY = 3
  LEVEL = 2

  grid = Utils.read_matrix('day03-input.txt')
  sum = count_squares(grid, '#')
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.154322398 secondes