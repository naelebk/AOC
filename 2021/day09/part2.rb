#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 9
  LEVEL = 2

  input = Utils.read_matrix('day09-input.txt').map { |array| array.map(&:to_i) }
  bassin = []
  input.each_with_index do |row, i|
    row.each_with_index do |h, j|
      next unless Utils.each_neighbor(input, i, j).all? { |_, _, n| h < n }
      bassin << Utils.flood_fill(input, [j,i], passable: ->(cell) { cell != 9}).size
    end
  end
  sum = bassin.max(3).reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.033162604 secondes