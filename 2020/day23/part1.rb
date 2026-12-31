#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

MOVES = 100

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

def order(cups, moves = MOVES)
  next_cup = play(cups, moves)
  result = []
  cup = next_cup[1]
  until cup == 1
    result << cup
    cup = next_cup[cup]
  end
  result.join
end


Utils.time {
  YEAR = 2020
  DAY = 23
  LEVEL = 1

  cup = Utils.read_numbers('day23-input.txt').first
  sum = order(cup.to_s.chars.map(&:to_i))
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 5.6207e-05 secondes
