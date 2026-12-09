#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def spoken_number_at(numbers, max_index)
  last_seen = {}
  numbers[...-1].each_with_index {|number, i|last_seen[number] = i + 1}
  current = numbers.last
  (numbers.size + 1).upto(max_index) do |turn|
    previous = last_seen[current]
    last_seen[current] = turn-1
    current = previous ? (turn-1)-previous : 0
  end
  current
end
  
Utils.time {
  YEAR = 2020
  DAY = 15
  LEVEL = 2

  input = Utils.read_int_list('day15-input.txt')
  sum = spoken_number_at(input,30000000)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 5.522877749 secondes
