#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def valid?(min,max,letter,password)
  count = password.split('').select { _1 == letter }.size
  min <= count && count <= max
end

Utils.time {
  YEAR = 2020
  DAY = 2
  LEVEL = 1

  sum = Utils.read_lines('day02-input.txt').map {|line|
    if (m = line.match(/\A(\d+)-(\d+) ([a-z])\: ([a-z]+)/))
      [m[1].to_i, m[2].to_i, m[3], m[4]]
    end
  }.count {|min,max,letter,password|
    valid?(min,max,letter,password)
  }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.003310242 secondes