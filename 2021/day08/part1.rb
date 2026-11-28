#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 8
  LEVEL = 1
  UNIQUE_LENGTHS = [2, 3, 4, 7]

  input = Utils.read_csv('day08-input.txt', '|').map { |(left,right)| [left.strip.split(' '), right.strip.split(' ')] }
  sum = input.sum { |(_, outputs)|
    outputs.count { |pattern|
      UNIQUE_LENGTHS.include?(pattern.size)
    }
  }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.001650795 secondes