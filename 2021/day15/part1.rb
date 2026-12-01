#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 15
  LEVEL = 1

  grid = Utils.read_int_matrix('day15-input.txt')
  graph = Utils.matrix_to_graph(grid, weight: ->(cell) { cell })
  height, width = Utils.get_size_of_grid(grid)
  sum = Utils.dijkstra(graph, [0, 0], [width - 1, height - 1])
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.13015873 secondes