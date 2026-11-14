#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def most_common(line) = line.count("1") >= line.count("0") ? "1" : "0"
def least_common(line) = line.count("0") <= line.count("1") ? "0" : "1"
def get_oxygen_generator(input) = filter_rating(input, method(:most_common))
def get_co2_generator(input) = filter_rating(input, method(:least_common))

def filter_rating(numbers, criteria)
  position = 0
  until numbers.size == 1
    column = numbers.map { |number| number[position] }
    bit = criteria.call(column)
    numbers = numbers.select { |number| number[position] == bit }
    position += 1
  end
  Utils.binary_to_int(numbers.first.join)
end

Utils.time {
  YEAR = 2021
  DAY = 3
  LEVEL = 2

  input = Utils.read_lines("day03-input.txt").map { |array| array.split('') }
  sum = get_oxygen_generator(input) * get_co2_generator(input)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.458247245 secondes