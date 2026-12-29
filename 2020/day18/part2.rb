#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def eval_left_to_right(expression)
  if expression.include?('(')
    new_expression = expression.gsub(/\(([^()]+)\)/) do
      eval_left_to_right($1)
    end
    return eval_left_to_right(new_expression)
  end

  tokens = expression.scan(/\d+(?:\.\d+)?|\+|\-|\*|\//)
  while (idx = tokens.index('+'))
    sum = tokens[idx - 1].to_f + tokens[idx + 1].to_f
    tokens[idx - 1, 3] = sum.to_s
  end
  tokens.drop(1).each_slice(2).reduce(tokens.first.to_f) do |acc, (op, num)|
    acc.send(op, num.to_f)
  end
end

Utils.time {
  YEAR = 2020
  DAY = 18
  LEVEL = 2

  sum = Utils.read_lines('day18-input.txt').map { eval_left_to_right(_1) }.sum.to_i
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.014862802 secondes
