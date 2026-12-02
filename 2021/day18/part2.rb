#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def integer?(str)
  Integer(str, 10)
  true
rescue ArgumentError, TypeError
  false
end

def sum(pair)
  left, right = pair
  return left if right.nil?
  3 * left + 2 * right
end

def build_array(input)
  input.map do |line|
    depth = 0
    list = []
    line.each_char do |c|
      if c == '['
        depth += 1
      elsif c == ']'
        depth -= 1
      elsif integer?(c)
        list << [c.to_i, depth]
      end
    end
    list
  end
end

def explode!(list)
  i = list.index { |_, depth| depth > 4 }
  return false if i.nil?
  left_value = list[i][0]
  right_value = list[i + 1][0]
  list[i - 1][0] += left_value if i > 0
  list[i + 2][0] += right_value if i + 2 < list.size
  list[i, 2] = [[0, list[i][1] - 1]]
  true
end

def split!(list)
  i = list.index { |value, _| value >= 10 }
  return false if i.nil?
  value, depth = list[i]
  list[i, 1] = [[value / 2, depth + 1], [(value + 1) / 2, depth + 1]]
  true
end

def reduce_number(list)
  loop do
    next if explode!(list)
    next if split!(list)
    break
  end
  list
end

def add(left, right) = reduce_number((left + right).map { |value, depth| [value, depth + 1] })

def magnitude(list)
  list = list.map(&:dup)
  while list.size > 1
    max_depth = list.map(&:last).max
    i = list.index { |_, depth| depth == max_depth }
    list[i, 2] = [[sum([list[i][0], list[i + 1][0]]), max_depth - 1]]
  end
  list[0][0]
end

Utils.time {
  YEAR = 2021
  DAY = 18
  LEVEL = 2

  sums = []
  numbers = build_array(Utils.read_lines('day18-input.txt'))
  numbers.each_with_index do |a, i|
    numbers.each_with_index do |b,j|
      next if i == j
      sums.push(magnitude(add(a, b)))
    end
  end
  sum = sums.max
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.367501793 secondes