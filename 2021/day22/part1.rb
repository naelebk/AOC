#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2021
  DAY = 22
  LEVEL = 1
  MIN = -50
  MAX = 50

  visited = Set.new
  Utils.read_lines("day22-input.txt").each do |line|
    flag = line.split.first
    x1, x2, y1, y2, z1, z2 = line.scan(/-?\d+/).map(&:to_i)
    xs = [x1, MIN].max..[x2, MAX].min
    ys = [y1, MIN].max..[y2, MAX].min
    zs = [z1, MIN].max..[z2, MAX].min
    xs.each do |x|
      ys.each do |y|
        zs.each do |z|
          flag == 'on' ? visited.add([x, y, z]) : visited.delete([x, y, z])
        end
      end
    end
  end
  sum = visited.size
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 1.284966853 secondes