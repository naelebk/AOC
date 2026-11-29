#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 10
  LEVEL = 1
  
  points = {
    ')' => 3,
    ']' => 57,
    '}' => 1197,
    '>' => 25137
  }

  chars = {
    '(' => ')',
    '[' => ']',
    '{' => '}',
    '<' => '>'
  }

  input = Utils.read_matrix('day10-input.txt')
  stack = []
  sum = 0
  input.each do |array|
    array.each do |c|
      if chars.keys.include?(c)
        stack << c 
      else
        last = stack.last
        if chars.key(c) == last
          stack.pop 
        else
          sum += points[c]
          break
        end
      end
    end
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.00301025 secondes