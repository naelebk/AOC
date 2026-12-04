#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def mix(input)
  size = input.size
  list = input.each_with_index.map { |value, i| [i, value] }
  list.dup.each do |pair|
    idx = list.index(pair)
    list.delete_at(idx)
    list.insert((idx + pair[1]) % (size - 1), pair)
  end
  list
end

def grove(input)
  list = mix(input)
  zero = list.index { |_, v| v == 0 }
  [1000, 2000, 3000].sum { |k| list[(zero + k) % list.size][1] }
end

Utils.time {
  YEAR = 2022
  DAY = 20
  LEVEL = 1

  sum = grove(Utils.read_numbers('day20-input.txt'))
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.605526185 secondes