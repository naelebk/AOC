#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def expand_grid(grid, times)
  height, width = Utils.get_size_of_grid(grid)
  Array.new(height * times) do |i|
    Array.new(width * times) do |j|
      shift = i / height + j / width
      (grid[i % height][j % width] + shift - 1) % 9 + 1
    end
  end
end

Utils.time {
  YEAR = 2021
  DAY = 15
  LEVEL = 2

  grid = Utils.read_int_matrix('day15-input.txt')
  big = expand_grid(grid, 5)
  graph = Utils.matrix_to_graph(big, weight: ->(cell) { cell })
  height, width = Utils.get_size_of_grid(big)
  sum = Utils.dijkstra(graph, [0, 0], [width - 1, height - 1])
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 3.888972816 secondes
# Pas ma version la plus opti...