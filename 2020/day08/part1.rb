#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2020
  DAY = 8
  LEVEL = 1

  input = Utils.read_csv("day08-input.txt", " ").map {|(left, right)| [left, eval(right)]}
  size = input.size
  seen = Set.new
  acc = 0
  index = 0

  loop do
    op, value = input[index]
    break if seen.include?([index, op, value])
    seen.add([index, op, value])
    next index += 1 if op == "nop"
    if op == "jmp"
      index = (index + value) % size
      next
    end
    if op == "acc"
      acc += value
      index += 1
      next
    end
  end
  
  puts acc
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, acc, cookie)
}
# Execution: 0.001897157 secondes