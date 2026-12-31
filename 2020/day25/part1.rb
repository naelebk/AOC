#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

MODULO = 20_201_227

def transform(subject, loop_size)
  value = 1
  loop_size.times { value = value * subject % MODULO }
  value
end

def find_loop_size(public_key)
  value = 1
  loops = 0
  until value == public_key
    value = value * 7 % MODULO
    loops += 1
  end
  loops
end

Utils.time {
  YEAR = 2020
  DAY = 25
  LEVEL = 1

  card_public_key, door_public_key = Utils.read_numbers('day25-input.txt')
  sum = transform(card_public_key, find_loop_size(door_public_key))
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.755400721 secondes
