#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2019
  DAY = 2
  LEVEL = 1

  input = Utils.read_int_list('day02-input.txt')
  # on doit remplacer les 2 1ères positions
  input[1] = 12
  input[2] = 2
  current = 0
  loop do
    opcode, val1, val2, output_index = input[current, 4]
    case opcode
    when 1
      input[output_index] = input[val1] + input[val2]
    when 2
      input[output_index] = input[val1] * input[val2]
    when 99
      break
    else
      raise "opcode inconnu #{opcode} en position #{current}"
    end
    current += 4
  end
  sum = input[0]
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 5.4831e-05 secondes
