#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

ROLLS = [1, 2, 3].repeated_permutation(3).map(&:sum).tally
CACHE = {}

def wins(pos_me, score_me, pos_other, score_other)
  key = [pos_me, score_me, pos_other, score_other]
  return CACHE[key] if CACHE.key?(key)
  me = 0
  other = 0
  ROLLS.each do |total, weight|
    new_pos = (pos_me + total - 1) % 10 + 1
    new_score = score_me + new_pos
    if new_score >= 21
      me += weight
    else
      o, m = wins(pos_other, score_other, new_pos, new_score)
      me += weight * m
      other += weight * o
    end
  end
  CACHE[key] = [me, other]
end

Utils.time {
  YEAR = 2021
  DAY = 21
  LEVEL = 2

  input = Utils.read_lines('day21-input.txt').map {|line|
    if (m = line.match(/Player (\d+) starting position: (\d+)/))
      [m[1].to_i, m[2].to_i]
    end
  }
  _, pos1, _, pos2 = input.flatten
  sum = wins(pos1, 0, pos2, 0).max
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.092141295 secondes