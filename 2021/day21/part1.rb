#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 21
  LEVEL = 1

  input = Utils.read_lines('day21-input.txt').map {|line|
    if (m = line.match(/Player (\d+) starting position: (\d+)/))
      [m[1].to_i, m[2].to_i]
    end
  }
  _, pos1, _, pos2 = input.flatten
  current = [1,2,3]
  roulement = 0
  score1 = 0
  score2 = 0
  while score1 < 1000 && score2 < 1000
    pos1 = (pos1 + current.reduce(:+)) % 10
    score1 += pos1 == 0 ? 10 : pos1
    current = current.map{|el|
      next_val = el+3
      next_val > 100 ? next_val - 100 : next_val
    }
    roulement += 3
    break if score1 >= 1000
    pos2 = (pos2 + current.reduce(:+)) % 10
    score2 += pos2 == 0 ? 10 : pos2
    current = current.map{|el|
      next_val = el+3
      next_val > 100 ? next_val - 100 : next_val
    }
    roulement += 3
  end
  sum = [score1,score2].min * roulement
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000196776 secondes