#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def follow(line)
  y = 0
  x = 0
  result = Set.new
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
      result.add([y, x])
    end
  end
  result
end

Utils.time {
  YEAR = 2019
  DAY = 3
  LEVEL = 1

  set1,set2 = Utils.read_lines('day03-input.txt')
                    .map { follow(_1.split(',')) }

  # un ET logique permet de trouver les éléments identiques dans un set
  crossings = set1 & set2
  crossings.delete([0, 0])
  sum = crossings.map { |y, x| y.abs + x.abs }.min
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.126110048 secondes
