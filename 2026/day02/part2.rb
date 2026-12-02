#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def distance(from, to)
  d = (to - from) % 6
  d == 0 ? 6 : d
end

Utils.time {
  YEAR = 2026
  DAY = 2
  LEVEL = 2
  COLORS = "roygbv"
  
  input = Utils.read_lines("day02-input.txt").first.split('')
  counts = input.tally
  current = 0
  sum = 0
  until counts.empty?
    color = counts.keys.max_by { |c| distance(current, COLORS.index(c)) }
    sum += distance(current, COLORS.index(color))
    current = COLORS.index(color)
    counts[color] -= 1
    counts.delete(color) if counts[color] == 0
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.00149489 secondes