#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

CUPS = 1_000_000
MOVES = 10_000_000

def play(cups, moves)
  min = cups.min
  max = cups.max
  next_cup = Array.new(max + 1)
  cups.each_with_index { |cup, i| next_cup[cup] = cups[(i + 1) % cups.size] }
  current = cups.first
  moves.times do
    a = next_cup[current]
    b = next_cup[a]
    c = next_cup[b]
    next_cup[current] = next_cup[c]
    destination = current - 1
    destination = max if destination < min
    while destination == a || destination == b || destination == c
      destination -= 1
      destination = max if destination < min
    end
    next_cup[c] = next_cup[destination]
    next_cup[destination] = a
    current = next_cup[current]
  end
  next_cup
end

def two_after_one(labels)
  cups = labels + ((labels.max + 1)..CUPS).to_a
  next_cup = play(cups, MOVES)
  first = next_cup[1]
  [first, next_cup[first]]
end


Utils.time {
  YEAR = 2020
  DAY = 23
  LEVEL = 2

  cup = Utils.read_numbers('day23-input.txt').first
  first, second = two_after_one(cup.to_s.chars.map(&:to_i))
  sum = first * second
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 1.272336095 secondes
