#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def volume(c)
  x1, x2, y1, y2, z1, z2 = c
  (x2 - x1 + 1) * (y2 - y1 + 1) * (z2 - z1 + 1)
end

def intersection(a, b)
  ax1, ax2, ay1, ay2, az1, az2 = a
  bx1, bx2, by1, by2, bz1, bz2 = b
  min_x = [ax1, bx1].max
  max_x = [ax2, bx2].min
  min_y = [ay1, by1].max
  max_y = [ay2, by2].min
  min_z = [az1, bz1].max
  max_z = [az2, bz2].min
  return nil if min_x > max_x || min_y > max_y || min_z > max_z
  [min_x, max_x, min_y, max_y, min_z, max_z]
end

Utils.time {
  YEAR = 2021
  DAY = 22
  LEVEL = 2

  cuboids = []
  Utils.read_lines("day22-input.txt").each do |line|
    flag = line.split.first
    cube = line.scan(/-?\d+/).map(&:to_i)
    added = []
    cuboids.each do |old, sign|
      inter = intersection(old, cube)
      added.push([inter, -sign]) if inter
    end
    added.push([cube, 1]) if flag == 'on'
    cuboids.concat(added)
  end
  sum = cuboids.sum { |c, sign| sign * volume(c) }
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 1.325951609 secondes