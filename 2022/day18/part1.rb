#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2022
  DAY = 18
  LEVEL = 1

  input = Utils.read_csv('day18-input.txt').map{|array|array.map(&:to_i)}
  cubes = input.to_set
  dirs = [[1, 0, 0], [-1, 0, 0], [0, 1, 0], [0, -1, 0], [0, 0, 1], [0, 0, -1]]
  sum = input.sum { |cube| dirs.count { |d| !cubes.include?(cube.zip(d).map(&:sum)) } }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.011667724 secondes