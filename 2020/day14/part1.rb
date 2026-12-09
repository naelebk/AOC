#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 14
  LEVEL = 1

  mask = nil
  values = Hash.new
  Utils.read_lines('day14-input.txt')
  .map {_1.split('=').map(&:strip)}
  .each do |(left,right)|
    if left == 'mask'
      mask = right
      next
    end
    address = left.match(/mem\[(\d+)\]/)[1].to_i
    value = right.to_i
    ones = mask.tr('X', '0').to_i(2)
    zeros = mask.tr('X', '1').to_i(2)
    values[address] = (value|ones)&zeros
  end

  sum = values.values.sum
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000978099 secondes