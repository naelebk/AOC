#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def get_final_row(line)
  rows = 0
  current = 7
  through = (1 << current) - 1
  current -= 1
  line = line[...7].chars
  line.each do |char|
    if char == "F"
      through -= (1 << current)
      current -= 1
    elsif char == "B"
      rows += (1 << current)
      current -= 1
    end
  end
  [rows, through].min
end

def get_final_col(line)
  rows = 0
  current = 3
  through = (1 << current) - 1
  current -= 1
  line = line[-3..].chars
  line.each do |char|
    if char == "R"
      rows += (1 << current)
      current -= 1
    elsif char == "L"
      through -= (1 << current)
      current -= 1
    end
  end
  [rows, through].max
end

Utils.time {
  YEAR = 2020
  DAY = 5
  LEVEL = 2

  seats = Utils.read_lines('day05-input.txt')
        .map {|line| get_final_row(line) * 8 + get_final_col(line)}
        .sort
  min, max = seats.minmax
  sum = nil
  min.upto(max) {|i| break sum = i unless seats.include?(i)}        
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.003347425 secondes