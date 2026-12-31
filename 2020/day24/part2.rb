#!/usr/bin/env ruby
# part2.rb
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

def next_day(black)
  counts = Hash.new(0)
  black.each do |q, r|
    DIRECTIONS.each_value do |dq, dr|
      counts[[q + dq, r + dr]] += 1
    end
  end
  counts.select { |tile, n| n == 2 || (n == 1 && black.include?(tile)) }.keys.to_set
end

def black_tiles(input, days: 100)
  black = input.map { |line| flip(line) }.tally.select { |_, times| times.odd? }.keys.to_set
  days.times { black = next_day(black) }
  black
end

Utils.time {
  YEAR = 2020
  DAY = 24
  LEVEL = 2

  sum = black_tiles(Utils.read_lines('day24-input.txt')).size
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.598347893 secondes
