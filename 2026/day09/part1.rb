#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

TIME = {
  '|' => 2,
  '-' => 3,
  'F' => 5,
  '7' => 7,
  'L' => 11,
  'J' => 13
}

SHAPES = {
  '|' => [[0, -1], [0, 1]],
  '-' => [[-1, 0], [1, 0]],
  'F' => [[0, 1], [1, 0]],
  '7' => [[0, 1], [-1, 0]],
  'L' => [[0, -1], [1, 0]],
  'J' => [[0, -1], [-1, 0]]
}

DIRECTIONS = Utils.neighbors4(0,0)

def deduce_tile(grid, x, y, width, height)
  possible = []
  forced = []
  DIRECTIONS.each do |dx,dy|
    nx = x + dx
    ny = y + dy
    next unless Utils.in_bounds?(nx,ny,width,height)
    tile = grid[ny][nx]
    next if tile == '#' # ces tuiles-ci sont systématiquement ignorées
    next unless tile == '.' || SHAPES[tile].include?([-dx,-dy])
    possible << [dx,dy]
    forced << [dx,dy] unless tile == '.'
  end
  candidates = SHAPES.select do |_, dirs|
    (dirs-possible).empty? && (forced-dirs).empty?
  end.keys
  candidates.size == 1 ? candidates.first : '.'
end

def print_time(grid)
  total = 0
  grid.each_with_index do |row,y|
    row.each_with_index do |element,x|
      total += TIME[element] * (1 + y + 1000 * x) if TIME.key?(element)
    end
  end
  total
end

Utils.time {
  YEAR = 2026
  DAY = 9
  LEVEL = 1

  grid = Utils.read_matrix('day09-input.txt')
  height, width = Utils.get_size_of_grid(grid)
  loop do
    changed = false
    grid.each_with_index do |row,y|
      row.each_with_index do |element,x|
        next unless element == '.'
        shape = deduce_tile(grid,x,y,width,height)
        next if shape == '.'
        grid[y][x] = shape
        changed = true
      end
    end
    break unless changed
  end

  sum = print_time(grid)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.378723933 secondes
