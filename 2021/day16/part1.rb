#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

CORRESPONDANCE = Utils.get_hexa_to_binary_hash.transform_keys(&:to_s)

def read_packet(bits, pos)
  version = bits[pos, 3].to_i(2)
  type_id = bits[pos + 3, 3].to_i(2)
  pos += 6
  total = version
  if type_id == 4
    loop do
      last = bits[pos] == '0'
      pos += 5
      break if last
    end
  else
    length_type = bits[pos]
    pos += 1
    if length_type == '0'
      length = bits[pos, 15].to_i(2)
      pos += 15
      limit = pos + length
      while pos < limit
        sub_sum, pos = read_packet(bits, pos)
        total += sub_sum
      end
    else
      count = bits[pos, 11].to_i(2)
      pos += 11
      count.times do
        sub_sum, pos = read_packet(bits, pos)
        total += sub_sum
      end
    end
  end
  [total, pos]
end

Utils.time {
  YEAR = 2021
  DAY = 16
  LEVEL = 1

  input = Utils.read_lines('day16-input.txt').first.split('')
  binary = input.map {|c| CORRESPONDANCE[c] }.join
  sum, _ = read_packet(binary, 0)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.001270768 secondes