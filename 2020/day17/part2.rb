#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def offsets(dimensions)
  [-1, 0, 1]
  .repeated_permutation(dimensions)
  .reject { |offset| offset.all?(&:zero?) }
end

def cycle(active, offsets)
  counts = Hash.new(0)
  active.each do |cell|
    offsets.each do |offset|
      counts[cell.zip(offset).map(&:sum)] += 1
    end
  end
  counts
  .select{|cell, n| n == 3 || (n == 2 && active.include?(cell))}
  .keys
  .to_set
end

def simulate(grid, dimensions, cycles)
  active = Set.new
  grid.each_with_index do |row, y|
    row.each_with_index do |element, x|
      active << ([x, y] + [0] * (dimensions - 2)) if element == '#'
    end
  end
  moves = offsets(dimensions)
  cycles.times { active = cycle(active, moves) }
  active.size
end

Utils.time {
  YEAR = 2020
  DAY = 17
  LEVEL = 2

  grid = Utils.read_matrix('day17-input.txt')
  sum = simulate(grid, 4, 6)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.365760764 secondes