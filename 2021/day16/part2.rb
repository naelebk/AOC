#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

CORRESPONDANCE = Utils.get_hexa_to_binary_hash.transform_keys(&:to_s)

def compute(type_id, values)
  case type_id
  when 0 then values.sum
  when 1 then values.reduce(1, :*)
  when 2 then values.min
  when 3 then values.max
  when 5 then values[0] > values[1] ? 1 : 0
  when 6 then values[0] < values[1] ? 1 : 0
  when 7 then values[0] == values[1] ? 1 : 0
  else 0
  end
end

def read_packet(bits, pos)
  type_id = bits[pos + 3, 3].to_i(2)
  pos += 6
  if type_id == 4
    number = +''
    loop do
      last = bits[pos] == '0'
      number << bits[pos + 1, 4]
      pos += 5
      break if last
    end
    return [number.to_i(2), pos]
  end
  values = []
  length_type = bits[pos]
  pos += 1
  if length_type == '0'
    length = bits[pos, 15].to_i(2)
    pos += 15
    limit = pos + length
    while pos < limit
      value, pos = read_packet(bits, pos)
      values << value
    end
  else
    count = bits[pos, 11].to_i(2)
    pos += 11
    count.times do
      value, pos = read_packet(bits, pos)
      values << value
    end
  end
  [compute(type_id, values), pos]
end

Utils.time {
  YEAR = 2021
  DAY = 16
  LEVEL = 2

  input = Utils.read_lines('day16-input.txt').first.split('')
  binary = input.map {|c| CORRESPONDANCE[c] }.join
  sum, _ = read_packet(binary, 0)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.002198723 secondes