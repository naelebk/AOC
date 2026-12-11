#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 17
  LEVEL = 1

  grid = Utils.read_matrix('day17-sample-input.txt')
  height,width = Utils.get_size_of_grid(grid)
  
  sum = 0

  #cookie = Utils.get_cookie
  #Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
