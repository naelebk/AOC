#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def parse_input(line)
  line[1..].map(&:to_i)
end

def round(player1, player2)
  current_player1 = player1.shift
  current_player2 = player2.shift
  if current_player1 > current_player2
    player1.push(current_player1).push(current_player2)
  elsif current_player1 < current_player2
    player2.push(current_player2).push(current_player1)
  end
  [player1, player2]
end

def play(player1, player2)
  result1 = player1
  result2 = player2
  round = 1
  until result1.empty? || result2.empty?
    result1, result2 = round(result1, result2)
    round += 1
  end
  result1.empty? ? result2 : result1
end


Utils.time {
  YEAR = 2020
  DAY = 22
  LEVEL = 1

  player1, player2 = Utils.read_blocks('day22-input.txt').map { parse_input(_1) }
  result = play(player1, player2)
  sum = 0
  size = result.size
  result.each_with_index do |element, i|
    sum += element * (size - i)
  end

  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 9.597e-05 secondes
