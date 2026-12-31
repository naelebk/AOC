#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

# chaque grille fait 10x10 (donc on peut le mettre dans une constante)
HEIGHT = 10
WIDTH = 10

def parse_input(input)
  tile_id = input.shift.split(' ').last.split(':').first.to_i
  grid = Array.new(input.size)
  input.each_with_index do |line, j|
    chars = line.chars
    grid[j] = Array.new(chars.size)
    chars.each_with_index do |element, i|
      grid[j][i] = element
    end
  end
  [tile_id, grid]
end

def get_edges(grid) = [grid[0].join, grid[HEIGHT - 1].join, grid.map { _1[0] }.join, grid.map { _1[WIDTH - 1] }.join]
def normalize(edge) = [edge, edge.reverse].min

Utils.time {
  YEAR = 2020
  DAY = 20
  LEVEL = 1

  input = Utils.read_blocks("day20-input.txt").to_h {|line| parse_input(line)}
  edges = input.transform_values { |grid| get_edges(grid).map { |edge| normalize(edge) } }
  counts = edges.values.flatten.tally
  sum = edges
        .select { |_, tile_edges| tile_edges.count { |edge| counts[edge] == 1 } == 2 }
        .keys
        .reduce(:*)

  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.005484319 secondes
