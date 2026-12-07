#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def count_yes_questions(group)
  return 0 if group.nil? || group.size.zero?
  return group.first.split('').uniq.size if group.size == 1
  group.join.split('').uniq.size
end

Utils.time {
  YEAR = 2020
  DAY = 6
  LEVEL = 1

  sum = Utils.read_blocks('day06-input.txt')
        .sum {|group| count_yes_questions(group) }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.003603241 secondes