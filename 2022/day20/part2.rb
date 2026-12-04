#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def mix(input, rounds = 1)
  size = input.size
  order = input.each_with_index.map { |value, i| [i, value] }
  list = order.dup
  rounds.times {
    order.each do |pair|
      idx = list.index(pair)
      list.delete_at(idx)
      list.insert((idx + pair[1]) % (size - 1), pair)
    end
  }
  list
end

def grove(input, rounds = 1)
  list = mix(input, rounds)
  zero = list.index { |_, v| v == 0 }
  [1000, 2000, 3000].sum { |k| list[(zero + k) % list.size][1] }
end

Utils.time {
  YEAR = 2022
  DAY = 20
  LEVEL = 2
  DECRYPTION_KEY = 811589153

  sum = grove(Utils.read_numbers('day20-input.txt').map { _1 * DECRYPTION_KEY}, 10)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 9.763703188 secondes