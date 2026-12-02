#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def hits?(vx, vy, x_range, y_range)
  x = 0
  y = 0
  loop do
    x += vx
    y += vy
    vx -= 1 if vx > 0
    vx += 1 if vx < 0
    vy -= 1
    return true if x_range.cover?(x) && y_range.cover?(y)
    return false if x > x_range.max || y < y_range.min
  end
end

Utils.time {
  YEAR = 2021
  DAY = 17
  LEVEL = 2

  input = Utils.read_lines('day17-input.txt').first.split(':')[1].split(',').map(&:strip)
  x, y = eval(input.join(', '))
  x_range = x.min..x.max
  y_range = y.min..y.max
  vx_start = ((Math.sqrt(8 * x.min + 1) - 1) / 2).ceil
  sum = 0
  (vx_start..x.max).each do |vx|
    (y.min..(-y.min - 1)).each do |vy|
      sum += 1 if hits?(vx, vy, x_range, y_range)
    end
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.06096358 secondes