#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 5
  LEVEL = 1

  input = Utils.read_csv('day05-input.txt', '->').map { |array|
    array.map(&:strip)
  }.map {|array|
    array.map{|element| element.split(',').map(&:to_i)}.flatten
  }

  counts = Hash.new(0)
  input.each do |(x1, y1, x2, y2)|
    if x1 == x2
      ([y1, y2].min..[y1, y2].max).each { |y| counts[[x1, y]] += 1 }
    elsif y1 == y2
      ([x1, x2].min..[x1, x2].max).each { |x| counts[[x, y1]] += 1 }
    end
  end
  sum = counts.count { |_, n| n >= 2 }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.057489023 secondes
