#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 13
  LEVEL = 1

  depart, ids = Utils.read_lines('day13-input.txt')
  depart = depart.to_i
  min = ids.split(',')
        .select {|el| Utils.is_digit?(el)}
        .map(&:to_i)
        .to_h {|el| [el, (el-depart%el)%el]}
        .min_by {|_,value| value}
  sum = min.to_a.flatten.reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.002083344 secondes