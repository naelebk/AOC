#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def decode_patterns(patterns)
  sorted = patterns.map { |pattern| pattern.chars.sort }
  one = sorted.find { |pattern| pattern.size == 2 }
  four = sorted.find { |pattern| pattern.size == 4 }
  mapping = {}
  sorted.each do |pattern|
    digit = 
    case pattern.size
    when 2 then 1
    when 3 then 7
    when 4 then 4
    when 7 then 8
    when 5
      if (one - pattern).empty? then 3
      elsif (four & pattern).size == 3 then 5
      else 2
      end
    when 6
      if (four - pattern).empty? then 9
      elsif (one - pattern).empty? then 0
      else 6
      end
    end
    mapping[pattern.join] = digit
  end
  mapping
end

Utils.time {
  YEAR = 2021
  DAY = 8
  LEVEL = 2

  input = Utils.read_csv('day08-input.txt', '|').map { |(left,right)| [left.strip.split(' '), right.strip.split(' ')] }
  sum = input.sum { |(patterns, outputs)|
    mapping = decode_patterns(patterns)
    outputs.map { |output| mapping[output.chars.sort.join] }.join.to_i
  }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.008298288 secondes
