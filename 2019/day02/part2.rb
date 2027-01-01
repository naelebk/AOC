#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

TARGET = 19690720

def run(program, noun, verb)
  memory = program.dup
  memory[1] = noun
  memory[2] = verb
  current = 0
  loop do
    opcode, val1, val2, output_index = memory[current, 4]
    case opcode
    when 1
      memory[output_index] = memory[val1] + memory[val2]
    when 2
      memory[output_index] = memory[val1] * memory[val2]
    when 99
      break
    else
      raise "opcode inconnu #{opcode} en position #{current}"
    end
    current += 4
  end
  memory[0]
end

def find_noun_verb(program, target)
  (0..99).each do |noun|
    (0..99).each do |verb|
      return [noun, verb] if run(program, noun, verb) == target
    end
  end
  nil
end

Utils.time {
  YEAR = 2019
  DAY = 2
  LEVEL = 2

  input = Utils.read_int_list('day02-input.txt')
  noun, verb = find_noun_verb(input, TARGET)
  sum = 100 * noun + verb
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.072780277 secondes
