#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

DIRECTIONS = {
  'e' => [1, 0],
  'w' => [-1, 0],
  'ne' => [1, -1],
  'nw' => [0, -1],
  'se' => [0, 1],
  'sw' => [-1, 1]
}

def flip(line)
  chars = line.chars
  q = 0
  r = 0
  until chars.empty?
    step = chars.shift
    step += chars.shift if step == 'n' || step == 's'
    dq, dr = DIRECTIONS[step]
    q += dq
    r += dr
  end
  [q, r]
end

Utils.time {
  YEAR = 2020
  DAY = 24
  LEVEL = 1

  tiles = Utils.read_lines('day24-input.txt')
                .map { |line| flip(line) }
                .tally

  sum = tiles.count { |_, times| times.odd? }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.002902209 secondes
