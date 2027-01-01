#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def follow(line)
  y = 0
  x = 0
  steps = 0
  result = {}
  line.each do |instruction|
    dir = instruction[0]
    nb = instruction[1..].to_i
    nb.times do
      case dir
      when 'R'
        x += 1
      when 'L'
        x -= 1
      when 'U'
        y += 1
      when 'D'
        y -= 1
      end
      steps += 1
      result[[y, x]] ||= steps
    end
  end
  result
end

Utils.time {
  YEAR = 2019
  DAY = 3
  LEVEL = 2

  wire1, wire2 = Utils.read_lines('day03-input.txt')
                      .map { follow(_1.split(',')) }

  # un ET logique fonctionne aussi avec des tableaux (les clés en l'occurrence...)
  crossings = wire1.keys & wire2.keys
  crossings.delete([0, 0])
  sum = crossings.map { wire1[_1] + wire2[_1] }.min
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.186013622 secondes
