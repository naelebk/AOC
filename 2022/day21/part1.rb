#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def digit?(char) = char.match?(/-?\d+/)

def do_op(op, monkeys)
  return false unless (m = op.match(/([a-z]{4})\s([*-\/+])\s([a-z]{4})/))
  left, operand, right = m[1..]
  return false if monkeys[left].nil? || monkeys[right].nil?
  return false if monkeys[right].zero? && operand == '/'
  monkeys[left].send(operand, monkeys[right])
end

Utils.time {
  YEAR = 2022
  DAY = 21
  LEVEL = 1

  input = Utils.read_csv('day21-input.txt', ':').map { |array|
    array.map(&:strip) 
  }.map {
    [_1, digit?(_2) ? _2.to_i : _2]
  }
  monkeys = input.map { |(monkey, op)| [monkey, op.is_a?(Integer) ? op : nil] }.to_h
  while monkeys["root"].nil?
    input.reverse_each do |(monkey, op)|
      next if op.is_a?(Integer)
      current = do_op(op, monkeys)
      next if current == false
      monkeys[monkey] = current
    end
  end
  sum = monkeys["root"]
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.068014829 secondes