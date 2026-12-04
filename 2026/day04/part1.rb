#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def min_instructions(line)
  chars = line.chars
  (1..chars.size).find do |period|
    seen = {}
    chars.each_with_index.all? do |c, i|
      next true if c == '?'
      r = i % period
      seen[r] ||= c
      seen[r] == c
    end
  end
end

Utils.time {
  YEAR = 2026
  DAY = 4
  LEVEL = 1

  sum = Utils.read_lines('day04-input.txt').sum { |line| min_instructions(line) }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.011429092 secondes