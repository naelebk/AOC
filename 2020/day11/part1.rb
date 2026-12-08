#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def round(grid)
  dup = Utils.deep_clone(grid)
  height, width = Utils.get_size_of_grid(grid)
  grid.each_with_index do |row, j|
    row.each_with_index do |element, i|
      next if element == '.' # le sol ne change pas (consigne)
      neighbors = Utils.neighbors8(i,j)
      if element == 'L'
        cond = neighbors.all? {|di,dj|
          next true unless Utils.in_bounds?(di,dj,width,height)
          grid[dj][di] != '#'
        }
        dup[j][i] = '#' if cond
      elsif element == '#'
        cond = neighbors.count {|di,dj|
          next false unless Utils.in_bounds?(di,dj,width,height)
          grid[dj][di] == '#'
        } >= 4
        dup[j][i] = 'L' if cond
      end
    end
  end
  dup
end

def count_occupied_seats(grid) = grid.sum {|row| row.count { _1 == '#'}}

Utils.time {
  YEAR = 2020
  DAY = 11
  LEVEL = 1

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
# Execution: 2.320267302 secondes
# Pas ma version la plus opti...