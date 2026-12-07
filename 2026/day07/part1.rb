#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def find_position(input, target, memo = {})
  return memo[target] if memo.key?(target)
  kind, *args = input[target]
  memo[target] =
  case kind
  when :at
    args
  when :from
    ref, dx, dy = args
    x, y = find_position(input, ref, memo)
    [x + dx, y + dy]
  when :between
    x1, y1 = find_position(input, args[0], memo)
    x2, y2 = find_position(input, args[1], memo)
    [(x1 + x2) / 2, (y1 + y2) / 2]
  end
end

Utils.time {
  YEAR = 2026
  DAY = 7
  LEVEL = 1

  input = {}
  Utils.read_lines("day07-input.txt").each do |line|
    if (m = line.match(/\A([A-Z]+) is at (-?\d+),(-?\d+)\z/))
      input[m[1]] = [:at, m[2].to_i, m[3].to_i]
    elsif (m = line.match(/\A([A-Z]+) is ([+-]\d+),([+-]\d+) from ([A-Z]+)\z/))
      input[m[1]] = [:from, m[4], m[2].to_i, m[3].to_i]
    elsif (m = line.match(/\A([A-Z]+) is between ([A-Z]+) and ([A-Z]+)\z/))
      input[m[1]] = [:between, m[2], m[3]]
    end
  end
  res = find_position(input, "SHOVEL").join(',')
  puts res
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, res, cookie)
}
# Execution: 0.002069183 secondes