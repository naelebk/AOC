#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 10
  LEVEL = 2

  points = {
    ')' => 1,
    ']' => 2,
    '}' => 3,
    '>' => 4
  }

  chars = {
    '(' => ')',
    '[' => ']',
    '{' => '}',
    '<' => '>'
  }

  input = Utils.read_matrix('day10-input.txt')
  incorrect = input.select do |array|
    stack = []
    array.any? do |c|
      if chars.key?(c)
        stack << c
        false
      elsif chars.key(c) == stack.last
        stack.pop
        false
      else
        true
      end
    end
  end
  incomplete = input - incorrect
  scores = []
  incomplete.each do |line|
    stack = []
    line.each do |c|
      if chars.key?(c)
        stack << c
      else
        stack.pop
      end
    end
    current = 0
    stack.reverse.each do |opening|
      current = current * 5 + points[chars[opening]]
    end
    scores << current
  end

  sum = scores.sort[scores.size / 2]
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.002910832 secondes