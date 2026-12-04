#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

DIRS = [[0, 1], [1, 0], [0, -1], [-1, 0]]

def get_next_direction(current_direction, symbol)
  return (current_direction - 1) % 4 if symbol == 'L'
  return (current_direction + 1) % 4 if symbol == 'R'
  current_direction
end

def inside?(grid, y, x, height, width)
  y.between?(0, height - 1) && x.between?(0, width - 1) && grid[y][x] != ' '
end

def get_next_tile(grid, y, x, direction, height, width)
  dy, dx = DIRS[direction]
  return [y + dy, x + dx] if inside?(grid, y + dy, x + dx, height, width)
  while inside?(grid, y - dy, x - dx, height, width)
    y -= dy
    x -= dx
  end
  [y, x]
end

Utils.time {
  YEAR = 2022
  DAY = 22
  LEVEL = 1

  map_lines, path = Utils.read_blocks('day22-input.txt')
  width = map_lines.map(&:size).max
  grid = map_lines.map { |line| line.ljust(width).chars }
  instructions = path.first.scan(/\d+|[LR]/).map { |token| token.match?(/\d/) ? token.to_i : token }
  height, width = Utils.get_size_of_grid(grid)
  y, x = Utils.find_in_grid('.', grid)
  current_dir = 0
  instructions.each do |instruction|
    if instruction.is_a?(Integer)
      instruction.times do
        ny, nx = get_next_tile(grid, y, x, current_dir, height, width)
        break if grid[ny][nx] == '#'
        y = ny
        x = nx
      end
    else
      current_dir = get_next_direction(current_dir, instruction)
    end
  end
  sum = 1000 * (y + 1) + 4 * (x + 1) + current_dir
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.02678195 secondes