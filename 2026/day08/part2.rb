#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

class Array
  def second = self[1]
end

def letter_at(seed, index)
  return seed[index] if index < seed.size
  m = index - seed.size + 1
  n = (Integer.sqrt(8*m + 1) - 1) / 2
  n += 1 while n * (n+1) / 2 < m
  k = index - (seed.size + n*(n-1) / 2)
  letter_at(seed, 2*n-2-k)
end

Utils.time {
  YEAR = 2026
  DAY = 8
  LEVEL = 2

  seed, start, length = Utils.read_csv('day08-input.txt', ':')
          .map {|array| array.second.strip }
  
  start = start.to_i + 100000000000000
  length = length.to_i
  sum = (start - 1...start - 1 + length).map {|index| letter_at(seed, index)}.join
  
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 6.0199e-05 secondes