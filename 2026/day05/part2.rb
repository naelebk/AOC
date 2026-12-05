#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

MAX_DIGITS = 4

def apply_button(value, op)
  if (m = op.match(/\A(-?\d+)->(-?\d+)\z/))
    return value.to_s.gsub(m[1], m[2]).to_i
  end
  return value.to_s(8).to_i if op == 'oct'
  return value.to_s[0...-1].to_i if op == 'bksp'
  return (value.to_s + op).to_i if op.match?(/\A\d+\z/)
  operator = op[0]
  operand = op[1..].to_i
  value.send(operator, operand)
end

def make_operation(value, op)
  result = apply_button(value, op)
  result.to_s.size > MAX_DIGITS ? value : result
end

Utils.time {
  YEAR = 2026
  DAY = 5
  LEVEL = 2

  input = Utils.read_lines("day05-input.txt").first.split(' ').map {|element|
    element.gsub('[','').gsub(']','')
  }
  reached = Set.new([0])
  frontier = Set.new([0])
  until frontier.empty?
    frontier = frontier.flat_map { |value| input.map { |op| make_operation(value, op) } }.to_set - reached
    reached |= frontier
  end
  sum = reached.sum
  
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.086864271 secondes