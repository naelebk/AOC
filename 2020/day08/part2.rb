#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def finish?(program, seen = Set.new)
  index = 0
  acc = 0
  while index < program.size
    return nil unless seen.add?(index)
    op, value = program[index]
    case op
    when "acc"
      acc += value
      index += 1
    when "jmp"
      index += value
    else
      index += 1
    end
  end
  acc
end

Utils.time {
  YEAR = 2020
  DAY = 8
  LEVEL = 2

  input = Utils.read_csv("day08-input.txt", " ").map { |(left, right)| [left, right.to_i] }
  
  acc = input.each_index.lazy.filter_map {|i|
    op, value = input[i]
    next if op == "acc"
    program = input.dup
    program[i] = [op == "jmp" ? "nop" : "jmp", value]
    finish?(program)
  }.first

  puts acc
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, acc, cookie)
}
# Execution: 0.004084236 secondes