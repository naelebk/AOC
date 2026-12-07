#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def valid_sequence?(numbers)
  dup_numbers = Utils.deep_clone(numbers)
  needle = dup_numbers.pop
  dup_numbers.combination(2).any? {|(left,right)| left+right == needle }
end

Utils.time {
  YEAR = 2020
  DAY = 9
  LEVEL = 1

  input = Utils.read_numbers('day09-input.txt')
  first = input.each_cons(26).find { |numbers| !valid_sequence?(numbers)}.last
  puts first
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, first, cookie)
}
# Execution: 0.006391059 secondes