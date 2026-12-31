#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def parse_input(line)
  line[1..].map(&:to_i)
end

def play(player1, player2)
  seen = Set.new
  until player1.empty? || player2.empty?
    state = "#{player1.join(',')}|#{player2.join(',')}"
    return [1, player1] if seen.include?(state)
    seen << state
    card1 = player1.shift
    card2 = player2.shift
    if player1.size >= card1 && player2.size >= card2
      winner, = play(player1.first(card1), player2.first(card2))
    else
      winner = card1 > card2 ? 1 : 2
    end

    if winner == 1
      player1.push(card1, card2)
    else
      player2.push(card2, card1)
    end
  end
  player1.empty? ? [2, player2] : [1, player1]
end


Utils.time {
  YEAR = 2020
  DAY = 22
  LEVEL = 2

  player1, player2 = Utils.read_blocks('day22-input.txt').map { parse_input(_1) }
  _, result = play(player1, player2)
  sum = 0
  size = result.size
  result.each_with_index do |element, i|
    sum += element * (size - i)
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 9.686304796 secondes
# Pas ma version la plus opti... mais ça fonctionne
