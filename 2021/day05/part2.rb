#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 5
  LEVEL = 2

  input = Utils.read_csv('day05-input.txt', '->').map { |array|
    array.map(&:strip)
  }.map {|array|
    array.map{|element| element.split(',').map(&:to_i)}.flatten
  }

  counts = Hash.new(0)
  input.each do |(x1, y1, x2, y2)|
    if x1 == x2
      ([y1, y2].min..[y1, y2].max).each { |y| counts[[x1, y]] += 1 }
    elsif y1 == y2
      ([x1, x2].min..[x1, x2].max).each { |x| counts[[x, y1]] += 1 }
    else
      if x1 > x2
        x_tab = (x2..x1).to_a.reverse
      else
        x_tab = (x1..x2).to_a
      end
      if y1 > y2
        y_tab = (y2..y1).to_a.reverse
      else
        y_tab = (y1..y2).to_a
      end
      tab = x_tab + y_tab
      tab = tab[0...(x2-x1).abs+1].zip(tab[(y2-y1).abs+1..])
      tab.each { |(x,y)| counts[[x, y]] += 1}
    end
  end
  sum = counts.count { |_, n| n >= 2 }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.111985335 secondes