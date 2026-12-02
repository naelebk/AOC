#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 20
  LEVEL = 2

  algo, grid = Utils.read_blocks("day20-input.txt")
  algo = algo.first.split('')
  visited = Set.new
  grid.each_with_index do |line, i|
    line.each_char.with_index do
      |c, j| visited.add([i, j]) if c == '#'
    end
  end
  lo = 0
  hi = grid.size - 1
  background = false
  50.times do
    old_lo = lo
    old_hi = hi
    lo -= 1
    hi += 1
    new_visited = Set.new
    (lo..hi).each do |i|
      (lo..hi).each do |j|
        index = 0
        (-1..1).each do |di|
          (-1..1).each do |dj|
            ni = i + di
            nj = j + dj
            inside = ni.between?(old_lo, old_hi) && nj.between?(old_lo, old_hi)
            on = inside ? visited.include?([ni, nj]) : background
            index = index * 2 + (on ? 1 : 0)
          end
        end
        new_visited.add([i, j]) if algo[index] == '#'
      end
    end
    visited = new_visited
    background = background ? algo[511] == '#' : algo[0] == '#'
  end
  sum = visited.size
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 5.85434519 secondes