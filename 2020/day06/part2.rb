#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def count_everyone_questions(group)
  return group.nil? || group.empty? ? 0 : group.map{_1.chars}.reduce(:&).size
end

Utils.time {
  YEAR = 2020
  DAY = 6
  LEVEL = 2

  sum = Utils.read_blocks('day06-input.txt')
        .sum {|group| count_everyone_questions(group) }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.00450966 secondes