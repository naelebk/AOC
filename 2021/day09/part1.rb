#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 9
  LEVEL = 1

  input = Utils.read_matrix('day09-input.txt').map { |array| array.map(&:to_i) }
  low = input.each_with_index.flat_map do |row, i|
    row.each_with_index.select do |h, j|
      Utils.each_neighbor(input, i, j).all? { |_, _, n| h < n }
    end.map(&:first)
  end
  sum = low.sum + low.size
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.014514184 secondes