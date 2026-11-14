#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def most_common(line) = line.tally.max_by { |key,value| value }.first
def least_common(line) = line.tally.min_by { |key,value| value }.first

Utils.time {
  YEAR = 2021
  DAY = 3
  LEVEL = 1

  input = Utils.read_lines("day03-input.txt").map { |array| array.split('') }.transpose
  least = ""
  most = ""
  input.each do |element|
    least += least_common(element)
    most += most_common(element)
  end
  
  sum = Utils.binary_to_int(least) * Utils.binary_to_int(most)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.680862357 secondes