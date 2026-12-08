#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

DIRECTIONS = [-1, 0, 1].product([-1, 0, 1]) - [[0, 0]]

def first_seat(grid, i, j, di, dj, width, height)
  x = i + di
  y = j + dj
  while Utils.in_bounds?(x, y, width, height)
    return grid[y][x] unless grid[y][x] == '.'
    x += di
    y += dj
  end
  nil
end

def round(grid)
  dup = Utils.deep_clone(grid)
  height, width = Utils.get_size_of_grid(grid)
  grid.each_with_index do |row, j|
    row.each_with_index do |element, i|
      next if element == '.' # le sol ne change pas (consigne)
      seats = DIRECTIONS.filter_map { |di, dj| first_seat(grid, i, j, di, dj, width, height) }
      if element == 'L'
        dup[j][i] = '#' if seats.none? { _1 == '#' }
      elsif seats.count('#') >= 5
        dup[j][i] = 'L'
      end
    end
  end
  dup
end

def count_occupied_seats(grid) = grid.sum {|row| row.count { _1 == '#'}}

Utils.time {
  YEAR = 2020
  DAY = 11
  LEVEL = 2

  grid = Utils.read_matrix('day11-input.txt')
  dup = Utils.deep_clone(grid)
  loop do
    current = round(dup)
    break if current == dup
    dup = Utils.deep_clone(current)
  end
  sum = count_occupied_seats(dup)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 2.589036372 secondes
# Pas ma version la plus opti non plus...