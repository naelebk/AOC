#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

NEIGHBORS = Utils.neighbors8(0,0)
DIRECTIONS = [
  [[-1, 0], [[-1, -1], [-1, 0], [-1, 1]]],
  [[1, 0], [[1, -1], [1, 0], [1, 1]]],
  [[0, -1], [[-1, -1], [0, -1], [1, -1]]],
  [[0, 1], [[-1, 1], [0, 1], [1, 1]]]
]

def play_round(elves, start)
  proposals = Hash.new { |h, k| h[k] = [] }
  elves.each do |y, x|
    next if NEIGHBORS.none? { |dy, dx| elves.include?([y + dy, x + dx]) }
    4.times do |k|
      (my, mx), checks = DIRECTIONS[(start + k) % 4]
      next unless checks.none? { |dy, dx| elves.include?([y + dy, x + dx]) }
      proposals[[y + my, x + mx]] << [y, x]
      break
    end
  end
  moved = false
  new_elves = elves.dup
  proposals.each do |target, from|
    next unless from.size == 1
    new_elves.delete(from.first)
    new_elves << target
    moved = true
  end
  [new_elves, moved]
end

def empty_tiles(elves)
  ys = elves.map(&:first)
  xs = elves.map(&:last)
  (ys.max - ys.min + 1) * (xs.max - xs.min + 1) - elves.size
end

Utils.time {
  YEAR = 2022
  DAY = 23
  LEVEL = 2

  grid = Utils.read_matrix('day23-input.txt')
  elves = Set.new
  grid.each_with_index { |row, y|
    row.each_with_index { |c, x|
      elves << [y, x] if c == '#'
    }
  }
  sum = 0
  loop do
    elves, moved = play_round(elves, sum % 4)
    sum += 1
    break unless moved
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 9.980546481 secondes
# Pas ma version la plus opti mais au moins ça fonctionne