#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

ENERGY = {'A' => 1,'B' => 10,'C' => 100,'D' => 1000}
ROOM_X = (2..8).step(2).to_a
STOPS = [0, 1, 3, 5, 7, 9, 10]
HALL = 11

def moves(state, depth)
  result = []
  (0...HALL).each do |h|
    c = state[h]
    next if c == '.'
    r = c.ord - 'A'.ord
    room = state[HALL + r * depth, depth]
    next unless room.chars.all? { |ch| ch == '.' || ch == c }
    target = ROOM_X[r]
    range = h < target ? (h + 1)..target : target..(h - 1)
    next unless range.all? { |k| state[k] == '.' }
    d = room.rindex('.')
    next unless d
    new_state = state.dup
    new_state[h] = '.'
    new_state[HALL + r * depth + d] = c
    result << [new_state, ((h - target).abs + d + 1) * ENERGY[c]]
  end
  4.times do |r|
    letter = ('A'.ord + r).chr
    room = state[HALL + r * depth, depth]
    next if room.chars.all? { |ch| ch == '.' || ch == letter }
    d = room.chars.index { |ch| ch != '.' }
    c = room[d]
    STOPS.each do |s|
      range = Range.new(*[ROOM_X[r], s].minmax)
      next unless range.all? { |k| state[k] == '.' }
      new_state = state.dup
      new_state[HALL + r * depth + d] = '.'
      new_state[s] = c
      result << [new_state, ((s - ROOM_X[r]).abs + d + 1) * ENERGY[c]]
    end
  end
  result
end

def solve(state, depth, goal, memo)
  return 0 if state == goal
  return memo[state] if memo.key?(state)
  best = Float::INFINITY
  moves(state, depth).each do |new_state, cost|
    best = [best, cost + solve(new_state, depth, goal, memo)].min
  end
  memo[state] = best
end

Utils.time {
  YEAR = 2021
  DAY = 23
  LEVEL = 1

  grid = Utils.read_matrix('day23-input.txt')
  depth = grid.size - 3
  hall = grid[1][1..11].join
  rooms = (0...4).map { |r| (0...depth).map { |d| grid[2 + d][3 + 2 * r] }.join }
  state = hall + rooms.join
  goal = '.' * 11 + ENERGY.keys.map { |l| l * depth }.join
  sum = solve(state, depth, goal, {})
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 2.372761655 secondes