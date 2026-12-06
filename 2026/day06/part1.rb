#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2026
  DAY = 6
  LEVEL = 1

  input = Utils.read_csv("day06-input.txt", '-').map {|(left,right)|
    [left.to_i, right.split(',').map(&:to_i)]
  }
  graph = Utils.empty_graph
  input.each do |node, neighbours|
    neighbours.each do |n|
      graph[node] << n
      graph[n] << node
    end
  end
  center = graph.keys.to_h {|node|
    [node, Utils.bfs_distances(graph, node).values.max]
  }.min_by {|_, e| e}.first
  puts center
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, center, cookie)
}
# Execution: 1.199551162 secondes