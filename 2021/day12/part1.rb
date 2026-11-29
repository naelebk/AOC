#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 12
  LEVEL = 1

  input = Utils.read_graph('day12-input.txt')
  big = ->(cave) { cave == cave.upcase }
  rule = ->(cave, path) { big.call(cave) || !path.include?(cave) }
  sum = Utils.all_paths(input, 'start', 'end', rule: rule).size
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.019557751 secondes