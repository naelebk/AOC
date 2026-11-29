#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 12
  LEVEL = 2

  input = Utils.read_graph('day12-input.txt')
  big = ->(cave) { cave == cave.upcase }
  rule = lambda do |cave, path|
    return true if big.call(cave)
    return false if cave == 'start'
    return true unless path.include?(cave)
    path.reject { |c| big.call(c) }.tally.values.max < 2
  end
  sum = Utils.all_paths(input, 'start', 'end', rule: rule).size
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 3.593447959 secondes