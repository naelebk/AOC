#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def valid?(min,max,letter,password)
  letters = password.chars
  # ^ => XOR (exactement 1 est vérifiée, ni 0 ni 2)
  (letters[min-1] == letter) ^ (letters[max-1] == letter)
end

Utils.time {
  YEAR = 2020
  DAY = 2
  LEVEL = 2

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
# Execution: 0.002607622 secondes